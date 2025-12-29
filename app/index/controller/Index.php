<?php
namespace app\index\controller;

use app\BaseController;
use think\facade\Request;

class Index extends BaseController
{
    public function index()
    {
        $this->checkInstall();
        // echo "TP6+elementui+vue后台管理系统";
        header("Location: /admin/");
    }

    public function hello($name = 'ThinkPHP6')
    {
        return 'hello,' . $name;
    }

    public function checkInstall()
    {
        $lockedFlag='../install.lock';
        if (!file_exists($lockedFlag)){
            $configJs='./static/adminStatic/js/common/config.js';
            if (!file_exists($configJs)){
                copy($configJs.'.tpl',$configJs);
            }
            $sysm=file_get_contents('../使用说明.txt');
            view('install',['sysm'=>$sysm])->send();
            die;
        }
    }

}
