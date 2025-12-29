<?php
namespace app\api\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use think\facade\Db;
use think\facade\Request;

class ApiBase extends BaseController
{
    public $limit = 10;

    protected function initialize()
    {
        $verifyToken=JwtAuth::doVerifyToken();
        if ($verifyToken['code']!=1){
            json(['code'=>-1,'msg'=>'请重新登录','reason'=>$verifyToken['msg']])->send();
            die;
        }else{
            gv('api_user','base',$verifyToken['data']);
        }
    }




}
