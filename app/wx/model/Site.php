<?php
namespace app\wx\model;

use think\Model;
use think\model\concern\SoftDelete;

class Site extends Model
{
    // 定义全局的查询范围
    protected $globalScope = ['SiteId'];
    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    public function scopeSiteId($query)
    {
        $query->where('id',$GLOBALS['base']['site']['id']);
    }
}