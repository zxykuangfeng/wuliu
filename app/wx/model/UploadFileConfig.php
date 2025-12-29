<?php
namespace app\wx\model;

use think\Model;
use think\model\concern\SoftDelete;

class UploadFileConfig extends Model
{
    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }



}