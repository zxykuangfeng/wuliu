<?php
namespace addons\TestPlugin\app\admin\controller;

class Index extends AdminBaseController
{

    // http://jamyadmin.t.t/addon/TestPlugin/admin/Index/test
    public function test()
    {
        // throw new \Exception('error');
        // echo 'ok';
        return successJson();
    }


}
