<?php
namespace app\wx\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\Weixin;
use think\facade\Db;
use think\facade\Request;

class Auth extends WxBase
{

    protected function initialize_pre()
    {
        $this->initialize_pre_data=[
            'jump'=>[
                'controllerJump'=>['checkToken']
            ]
        ];
    }

    public function getwxuser(){
        $siteInfo=$site=$this->base['site'];
        $Weixin = new Weixin(['site_id'=>$siteInfo['id']]);
//        dump($Weixin->config);die;
        $result = $Weixin->get_oauth_accesstoken();

        if($result['access_token']){
            $user=$Weixin->get_user_info($result['access_token'],$result['openid']);
            if (!$user){
                return errorJson('获取用户信息失败');
            }
            $existUserInfo=$this->checkExistUserInfo($site['id'],$user);
            if ($existUserInfo['code']==0){
                return errorJson($existUserInfo['msg']);
            }
            $token['siteid']=$siteInfo['id'];
            $token['openid']=$user['openid'];
            $token['wxUserInfo']=array_get_members($existUserInfo['wxUserInfo'],['id','uid','site_id','openid','nickname']);
            $token['user']=array_get_members($existUserInfo['user'],['id','site_id','openid']);
            $user['uid']=$existUserInfo['user']['id'];
        }else{
            return errorJson('获取授权过程失败');
        }
        $token=JwtAuth::getToken($token, self::$key,['exp'=>time()+3600*24*30]);
        session('wxuser',$user);// 如果跨域，不要用session
        return successJson('ok',$user,200,$token);
    }


    public function checkExistUserInfo($siteId,$userinfo)
    {
        $exist=Db::name('wx_userinfo')->where(['site_id'=>$siteId,'openid'=>$userinfo['openid']])->find();
        if ($exist){
            $user=Db::name('user')->where(['site_id'=>$siteId,'openid'=>$userinfo['openid']])->find();
            return ['code'=>1,'msg'=>'ok','wxUserInfo'=>$exist,'user'=>$user];
        }else{
            $Weixin = new Weixin(['site_id'=>$siteId]);
            $info=$Weixin->get_user($userinfo['openid']);
            if(!isset($info['subscribe'])){
                return ['code'=>0,'msg'=>'获取用户信息失败,请重试'];
            }
            if($info['subscribe']==0){
                return ['code'=>0,'msg'=>'请先关注本公众号'];
            }
        }


        $user['site_id']=$siteId;
        $user['subscribe']=$info['subscribe'];
        $user['openid']=$info['openid'];
        $user['nickname']=str_filter_emoji($userinfo['nickname']);
        $user['sex']=$info['sex'];
        $user['language']=$info['language'];
        $user['city']=$info['city'];
        $user['province']=$info['province'];
        $user['country']=$info['country'];
        $user['headimgurl']=$userinfo['headimgurl'];
        $user['subscribe_time']=$info['subscribe_time'];
        $user['remark']=$info['remark'];
        $user['groupid']=$info['groupid'];
        $user['subscribe_scene'] = $info['subscribe_scene'];
        $user['status']=1;
        $wxUserInfo=$user;

        Db::name('wx_userinfo')->insert($user);

        $user=['site_id'=>$siteId,'openid'=>$info['openid']];
        $exist=Db::name('user')->where($user)->find();
        if (!$exist){
            $user['name']=$wxUserInfo['nickname'];
            $user['create_time']=time();
            $id=Db::name('user')->insertGetId($user);
            Db::name('wx_userinfo')->where(['site_id'=>$siteId,'openid'=>$info['openid']])->update(['uid'=>$id]);
            $user['id']=$id;
        }

        return ['code'=>1,'msg'=>'ok','wxUserInfo'=>$wxUserInfo,'user'=>$user];

    }


}
