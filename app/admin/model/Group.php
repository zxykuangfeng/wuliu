<?php
/**
 * Created by Jamy
 * Date: 2022/07/08
 * Time: 10:10:57
 */

namespace app\admin\model;

use think\model\concern\SoftDelete;

class Group extends BaseModel
{
    protected $name = 'group';
    public $pk = 'id';

    // 定义全局的查询范围
    // protected $globalScope = ['SiteId'];
    // use SoftDelete;
    // protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        parent::init();
    }

    /******************** 全局查询范围 ********************/




    /******************** 模型关联 ********************/




    /******************** 方法 ********************/

    /**
     * 处理单条数据
     * @param $data
     * @return mixed
     */
    /*
    public function dealList_dealOne($data)
    {
        // 示例，覆写方法
        // $data->siteInfo;
        return $data;
    }
    */

    /************************************************** 其它方法 **************************************************/



}