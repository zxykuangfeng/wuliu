<?php
namespace app\wx\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\Weixin;
use think\facade\Db;
use think\facade\Request;

class Wx extends WxBase
{
    protected function initialize_pre()
    {
        $this->siteId=1;
        $_SERVER['HTTP_SITEID']=1;
        $_SERVER['HTTP_SITESECRET']='c2q5m1y7g4y3s8d0s6s';

        $this->initialize_pre_data=[
            'jump'=>[
                'controllerJump'=>['checkToken']
            ]
        ];
    }

    // 服务器地址，连接上带上siteId，如：http://a.b.com/wx/wx/reciveMsg/siteId/1
    public function reciveMsg()
    {
        $this->verifyServer();
        $this->dealMsg();
    }


    public function verifyServer()
    {
        $Weixin = new Weixin(['site_id'=>$this->siteId]);
        $Weixin->verifyServer();
    }


    public function dealMsg()
    {
        $weixin=new Weixin(['site_id'=>$this->siteId]);
        $postStr = file_get_contents('php://input');
        // $postStr = $GLOBALS['HTTP_RAW_POST_DATA'];
        $postObj = simplexml_load_string($postStr, 'SimpleXMLElement', LIBXML_NOCDATA);

        if (!is_object($postObj)){
            return;
        }
        if (!isset($postObj->Event)){
            return;
        }

        $openid=input('openid');
        if (!trim($openid)) {
            $openid=$postObj->FromUserName;
        }

        switch ($postObj->Event) {
            case 'subscribe':
                $user=Db::name('wx_userinfo')->where('openid',$openid)->where('site_id',$this->siteId)->find();
                if (!$user) {
                    $info=$weixin->get_user($openid);
                    if (!is_array($info) || !isset($info['subscribe'])){
                        // 重试
                        $info=$weixin->get_user($openid);
                    }

                    if (!is_array($info) || !isset($info['subscribe'])){
                        trace('关注时未能成功获取到用户信息，需要重新关注。openid:'.$openid,'log');
                        $weixin->send_text_msg($openid,"您好，由于微信服务器繁忙，请重新关注此公众号，否则无法正常使用此公众号部分功能。");
                        return;
                    }
                    $user['site_id']=$this->siteId;
                    $user['subscribe']=$info['subscribe'];
                    $user['openid']=$info['openid'];
                    $user['nickname']=str_filter_emoji($info['nickname']);
                    $user['sex']=$info['sex'];
                    $user['language']=$info['language'];
                    $user['city']=$info['city'];
                    $user['province']=$info['province'];
                    $user['country']=$info['country'];
                    $user['headimgurl']=$info['headimgurl'];
                    $user['subscribe_time']=$info['subscribe_time'];
                    $user['remark']=$info['remark'];
                    $user['groupid']=$info['groupid'];
                    $user['subscribe_scene'] = $info['subscribe_scene'];
                    $user['status']=1;

                    if ($user['openid']=='') {
                        $user['openid']=$openid;
                        $user['subscribe']=1;
                    }

                    $wxUserInfo=$user;
                    Db::name('wx_userinfo')->insert($user);

                    $user=['site_id'=>$this->siteId,'openid'=>$openid];
                    $exist=Db::name('user')->where($user)->find();
                    if (!$exist){
                        $user['name']=$wxUserInfo['nickname'];
                        $user['create_time']=time();
                        $id=Db::name('user')->insertGetId($user);
                        Db::name('wx_userinfo')->where(['site_id'=>$this->siteId,'openid'=>$openid])->update(['uid'=>$id]);
                    }

                }else{
                    $info=$weixin->get_user($openid);
                    $user['subscribe']=1;
                    $user['nickname']=str_filter_emoji($info['nickname']);
                    $user['sex']=$info['sex'];
                    $user['language']=$info['language'];
                    $user['city']=$info['city'];
                    $user['province']=$info['province'];
                    $user['country']=$info['country'];
                    $user['headimgurl']=$info['headimgurl'];
                    $user['subscribe_time']=$info['subscribe_time'];
                    $user['remark']=$info['remark'];
                    $user['groupid']=$info['groupid'];
                    $user['subscribe_scene'] = $info['subscribe_scene'];

                    Db::name('wx_userinfo')->where('id',$user['id'])->update($user);
                }

                break;

            case 'unsubscribe':
                $user=Db::name('wx_userinfo')->where('openid',$openid)->where('site_id',$this->siteId)->find();
                if ($user){
                    $user['subscribe']=0;
                    Db::name('wx_userinfo')->where('id',$user['id'])->update($user);
                }
                break;

            default:
                echo '';
                break;
        }


    }

}
