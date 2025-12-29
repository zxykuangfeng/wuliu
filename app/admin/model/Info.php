<?php
/**
 * Created by Jamy
 * Date: 2025/11/10
 * Time: 14:23:26
 */

namespace app\admin\model;

use think\facade\Db;
use think\model\concern\SoftDelete;

class Info extends BaseModel
{
    protected $name = 'info';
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
        $pid = Db::name('dict')->where('code','prompt_text_type')->value('id');
        $data['type_name'] = Db::name('dict')->where(['pid' => $pid,'value' => $data['type']])->value('name');
        return $data;
    }


    /************************************************** 其它方法 **************************************************/


}
