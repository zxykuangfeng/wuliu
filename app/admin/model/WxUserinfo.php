<?php
namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class WxUserinfo extends Model
{
    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }


    public function getUser($uid)
    {
        $User=new User();
        $info=$User->where(['id'=>$uid])->find();
        return $info;
    }





}