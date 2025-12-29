<?php
namespace app\test\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use think\facade\Db;
use think\facade\Request;

class TestBase extends BaseController
{
    protected function initialize()
    {
//        $verifyToken=JwtAuth::doVerifyToken();;
//        if ($verifyToken['code']!=1){
//            return ['code'=>-1,'msg'=>'token无效','reason'=>$verifyToken['msg']];
//        }
    }

    protected function testA()
    {
        echo 123;
    }




}
