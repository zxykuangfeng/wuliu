<?php
namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class Rule extends BaseModel
{
    protected $name = 'rule';
    public $pk = 'id';

    // 模型初始化
    protected static function init()
    {
        parent::init();
    }



    // 处理单条数据，子类可覆写
    public function dealList_dealOne($data)
    {

        return $data;
    }



}