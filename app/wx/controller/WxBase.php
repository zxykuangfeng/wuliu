<?php
namespace app\wx\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use think\facade\Db;

/**
 * 这个文件目前只供参考，使用需要进行命名空间等修改
 * Class WapBase
 * @package app\controller
 */
class WxBase extends BaseController
{

    public $initialize_pre_data=[
        'jump'=>[
            'controllerJump'=>[], // 控制器全局跳过某些检测
            'actionsJump'=>[] // 某个方法跳过某些检测
        ]
    ];

    public $openid;
    public $base=['site'=>[],'user'=>[],'token'=>[]];
    public static $key='suogh3q4=9ty01fh3ihg.973gv03jt1@tgf83-y0j20v18h4tgj';

    protected function initialize()
    {
        parent::initialize();
        $this->initialize_pre();
        $this->checkSite();
        $this->checkToken();

        $GLOBALS['base']=$this->base;
    }

    /**
     * 给子类继承做一些前置初始化
     * 有些子类需要跳过一些检查，可以在这里面进行设置
     */
    protected function initialize_pre()
    {}


    // 是否需要检测
    public function isNeedCheck($name)
    {
        if (isset($this->initialize_pre_data['jump'])){
            $conf=$this->initialize_pre_data['jump'];
        }else{
            return true;
        }
        if (isset($conf['controllerJump'])){
            if (in_array($name,$conf['controllerJump'])){
                return false;
            }
        }
        $action=request()->action();
        if (isset($conf['actionsJump'][$action])){
            if (in_array($name,$conf['actionsJump'][$action])){
                return false;
            }
        }
        return true;
    }


    public function checkSite()
    {

        if ($this->isNeedCheck('checkSite')==false){
            return;
        }

        $where=[];
        if (isset($_SERVER['HTTP_SITEID']) && isset($_SERVER['HTTP_SITESECRET'])){
            $where['id']=$_SERVER['HTTP_SITEID'];
            $where['siteSecret']=$_SERVER['HTTP_SITESECRET'];
        }

        $siteInfo=Db::name('site')->where($where)->find();
        if (!$siteInfo){
            errorJson('站点信息不存在或已关闭')->send();
            exit;
        }
        $this->base['site']=$siteInfo;

    }

    public function checkToken(){
        if ($this->isNeedCheck('checkToken')==false){
            return;
        }
        $verifyToken=JwtAuth::doVerifyToken(self::$key);
        if ($verifyToken['code']!=1){
//            if (isset($_SERVER['HTTP_REFERER'])){
//                $referer=$_SERVER['HTTP_REFERER'];
//            }else{
//                $referer='/wx/';
//            }
            $referer=isset($_SERVER['HTTP_REFERER'])?$_SERVER['HTTP_REFERER']:'/wx/';
            errorJson('登录信息失效',['reason'=>$verifyToken['msg'],'referer'=>$referer],500)->send();
            exit;
        }else{
            $this->base['token']=$verifyToken;
            $this->openid=$this->base['token']['data']['openid'];
            $user=Db::name('user')
                ->where('site_id',$this->base['site']['id'])
                ->where('openid',$this->openid)
                ->find();
            if (!$user){
                $referer=isset($_SERVER['HTTP_REFERER'])?$_SERVER['HTTP_REFERER']:'/wx/';
                errorJson('用户信息不存在',['referer'=>$referer],500)->send();
                exit;
            }else{
                if ($user['status']==0){
                    errorJson('用户已被停用')->send();
                    exit;
                }
            }
            $this->base['user']=$user;

        }
    }


}
