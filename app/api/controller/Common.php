<?php
namespace app\api\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class Common extends BaseController
{
    public function getXz()
    {
        $type = input('type');
        $model = Db::name('info')->field('id,cont')->whereNull('delete_time')->where('status',1);
        if($type){
            $model = $model->where('type',$type);
        }
        $data = $model->select();

        return successJson('操作成功',$data);
    }

}
