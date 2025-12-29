<?php
/**
 * Created by Jamy
 * Date: 2022/08/22
 * Time: 14:11:01
 */

namespace app\admin\model;

use think\model\concern\SoftDelete;

class FlowStep extends BaseModel
{
    protected $name = 'flow_step';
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
        if ($data['auditor_type']==3){
            $data['auditor_list_names']=implode(',',Admin::where('id','in',explode(',',(string)$data['auditor_list']))->column('nickname'));
        }
        $data['apply_scope_names']=implode(',',Admin::where('id','in',explode(',',(string)$data['apply_scope']))->column('nickname'));

        $data['audit_act_list_arr']=array_filter(explode(',',(string)$data['audit_act_list']));
        return $data;
    }


    /************************************************** 其它方法 **************************************************/


}