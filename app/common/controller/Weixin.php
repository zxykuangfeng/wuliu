<?php
namespace app\common\controller;

use think\Exception;
use WeChat;
use WeMini;

use app\BaseController;
use think\facade\Db;

/**
 * 微信相关接口
 * Class Weixin
 * @package app\common\controller
 */
class Weixin
{
    public $config;
    public $applet_config;

    public function __construct($config=[])
    {
        if ($config==[]){
            $config['site_id']=1;
        }

        if(isset($config['site_id'])){
            $site  = Db::name('site')->where('id',$config['site_id'])->find();
            if (!$site){
                throw new \Exception('无此站点');
            }
            $this->config  = [
                'appid'          => $site['wx_appid'],
                'appsecret'      => $site['wx_appSecret'],
                'token'          => "",
                'encodingaeskey' => $site['wx_appSecret'],
                // 配置商户支付参数（可选，在使用支付功能时需要）
                'mch_id'         => $site['wx_pay_id'],
                'mch_key'        => $site['wx_pay_key'],
                // 配置商户支付双向证书目录（可选，在使用退款|打款|红包时需要）
                'ssl_key'        => $site['wx_pay_key_path'],
                'ssl_cer'        => $site['wx_pay_cert_path'],
                // 缓存目录配置（可选，需拥有读写权限）
                'cache_path'     => $site['wx_cache_path'],
            ];

            // 小程序配置
            $this->applet_config  = [
                'appid'     => $site['wxapp_appid'],
                'appsecret' => $site['wxapp_appSecret'],
                // 缓存目录配置（可选，需拥有读写权限）
                'cache_path'     => $site['wxapp_cache_path'],
            ];
        }

        if(isset($config['config'])){
            $this->config=$config['config'];
        }

        if(isset($config['applet_config'])){
            $this->config=$config['applet_config'];
        }

        //判断创建缓存目录
        if (!is_dir($site['wx_cache_path'])){
            mkdir($site['wx_cache_path'],0777,true);
        }
        if (!is_dir($site['wxapp_cache_path'])){
            mkdir($site['wxapp_cache_path'],0777,true);
        }


    }


    // 验证服务器
    public function verifyServer()
    {
        $data = $_GET;

        if (!isset($data['signature']) || !isset($data['timestamp']) || !isset($data['nonce']) || !isset($data['echostr'])){
            return;
        }

        $signature = $data['signature'];
        $timestamp = $data['timestamp'];
        $nonce = $data['nonce'];
        $echostr = $data['echostr'];

        /**
         * 计算微信签名
         */
        $token = '123456';
        //将参数组成一维数组
        $signeSeed = [$token, $timestamp, $nonce];
        //对参数字典序排序
        sort($signeSeed, SORT_STRING);

        //拼接成字符串
        $signeStr = implode($signeSeed);
        //加密字符串成签名
        $signeHash = sha1($signeStr);

        if ($signeHash == $signature) {
            echo $echostr;
            die;
        }else{
            return ;
        }
    }


    /**
     * 获取Token
     */
    public function getToken()
    {
        try {
            $wechat = new WeChat\User($this->config);
            $result = $wechat->getAccessToken();
        } catch (Exception $e) {
            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;
        }
        return $result;
    }


    /**
     * Oauth授权跳转接口
     */
    public function get_oauth_redirect($redirect_url, $state = '', $scope = 'snsapi_userinfo'){
        try {
            // 实例对应的接口对象
            $wechat = new WeChat\Oauth($this->config);

            // 执行操作
            $result = $wechat->getOauthRedirect($redirect_url, $state, $scope);

            // 处理返回的结果
            //var_export($result);

        } catch (Exception $e) {

            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;

        }

        return $result;
    }

    /**
     * 通过code获取AccessToken和openid
     */
    public function get_oauth_accesstoken(){
        try {
            // 实例对应的接口对象
            $wechat = new WeChat\Oauth($this->config);

            // 执行操作
            $result = $wechat->getOauthAccessToken();

            // 处理返回的结果
            //var_export($result);

        } catch (Exception $e) {

            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;

        }

        return $result;
    }


    /**
     * AccessToken和openid拉取用户信息
     */
    public function get_user_info($access_token, $openid, $lang = 'zh_CN'){
        try {
            // 实例对应的接口对象
            $wechat = new WeChat\Oauth($this->config);

            // 执行操作
            $result = $wechat->getUserInfo($access_token,$openid, $lang);

            // 处理返回的结果
            //var_export($result);

        } catch (Exception $e) {

            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;

        }

        return $result;
    }

    /**
     * 获取JSSDK网址签名配置
     */
    public function jssdk($url){
        try {
            // 实例对应的接口对象
            $wechat = new WeChat\Script($this->config);

            // 4. 获取JSSDK网址签名配置
            $result = $wechat->getJsSign($url);

            // 处理返回的结果
            //var_export($result);

        } catch (Exception $e) {

            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;

        }

        return $result;
    }

    /**
     * 获取临时素材
     */
    public function temporary_material($media_id){
        try {
            // 实例对应的接口对象
            $wechat = new WeChat\Media($this->config);

            // 执行操作
            $result = $wechat->get($media_id);

            // 处理返回的结果
            //var_export($result);

        } catch (Exception $e) {

            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;

        }

        return $result;
    }

    /**
     * 获取用户基本信息
     */
    public function get_user($openid, $lang = 'zh_CN'){
        try {

            // 实例接口
            $wechat = new WeChat\User($this->config);

            // 执行操作
            $result = $wechat->getUserInfo($openid, $lang);

        } catch (Exception $e){
            // 异常处理
            echo  $e->getMessage();
        }
        return $result;
    }

    /**
     * 发送模板消息
     */
    public function send_template_messages($data){
        try {
            // 实例接口
            $wechat = new WeChat\Template($this->config);

            // 执行操作
            $result = $wechat->send($data);

        } catch (Exception $e){

            // 异常处理
            echo  $e->getMessage();
        }

        return $result;
    }


    public function send_text_msg($openid, $content)
    {
        try {
            $wechat = new WeChat\Custom($this->config);
            $msg=[
                "touser"=>$openid,
                "msgtype"=>"text",
                "text"=>[
                    "content"=>$content
                ]
            ];
            $wechat->send($msg);
        } catch (Exception $e) {
            // 出错啦，处理下吧
            echo $e->getMessage() . PHP_EOL;
        }
    }



    /************************************ 小程序 ************************************/

    /**
     * 微信小程序传递到SDK进行解码
     */
    public function applet_sdk_decode($code="",$iv="",$encryptedData=""){
        // 实例SDK
        $mini = new WeMini\Crypt($this->applet_config);

        // 数据解码
        try {
            $result = $mini->userInfo($code, $iv, $encryptedData);

        } catch (Exception $e) {
            // 异常处理
            echo  $e->getMessage();
        }

        return $result;
    }


    // 获取openid 、 session_key
    public function wxapp_getSession($code='')
    {
        try {
            if ($code==''){
                $code=input('code','');
            }
            $wxapp=new \WeMini\Crypt($this->applet_config);
            $info=$wxapp->session($code);
            return $info;
        } catch (Exception $e) {
            echo  $e->getMessage();
            return false;
        }
    }


    public function wxapp_sendTemplateMsg($toOpenid,$template_id,$tplData,$page='')
    {
        try {
            $mini = new WeMini\Newtmpl($this->applet_config);
            $data=[
                'touser'=>$toOpenid,
                'template_id'=>$template_id,
                'page'=>$page,
                'form_id'=>str_rand(),
                'data'=>$tplData
            ];
            $res = $mini->send($data);
            if ($res['errmsg']=='ok'){
                return true;
            }else{
                return false;
            }
        } catch (Exception $e) {
            echo  $e->getMessage();
            return false;
        }
    }


    // 获取手机号
    public function wxapp_getPhoneNumber($code='')
    {
        try {
            if ($code==''){
                $code=input('code','');
            }
            $wxapp=new \WeMini\Crypt($this->applet_config);
            $ACCESS_TOKEN=$wxapp->getAccessToken();
            $url='https://api.weixin.qq.com/wxa/business/getuserphonenumber?access_token='.$ACCESS_TOKEN;
            $info=curlPost($url,['code'=>$code]);
            $info=json_decode($info,true);
            if ($info['errmsg']=='ok'){
                return $info['phone_info'];
            }else{
                throw new Exception($info['msg']);
            }
        } catch (Exception $e) {
            echo  $e->getMessage();
            return false;
        }
    }



}