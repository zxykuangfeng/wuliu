<?php
/**
 * Created by Jamy
 * Date: 2025/11/03
 * Time: 09:37:21
 */

namespace app\admin\model;

use think\facade\Db;
use think\model\concern\SoftDelete;

class Device extends BaseModel
{
    protected $name = 'device';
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
    public function dealList_dealOne($data)
    {
        // 示例，覆写方法
        // $data->siteInfo;
        $data['rname'] = Db::name('region')->where('id',$data['rid'])->value('name');
        return $data;
    }


    /************************************************** 其它方法 **************************************************/


}
