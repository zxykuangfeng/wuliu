<?php
/**
 * Created by Jamy
 * Date: 2022/08/24
 * Time: 11:10:42
 */

namespace app\admin\controller;

use app\common\util\jamyWorkflow\JWF;
use app\common\util\jamyWorkflow\model\FlowBill;
use app\common\util\jamyWorkflow\model\FlowList;
use think\facade\Db;
use think\facade\Request;
use app\admin\model\FlowDemo as FlowDemoM;
use app\admin\service\FlowDemo as FlowDemoS;

/**
 * 流程接口
 * Class FlowDemo
 * @package app\admin\controller
 */
class WorkFlow extends AdminBaseController
{

    public $M; // model
    public $S; // service
    private $flow=[];
    /**
     * @var array|\think\Model|null
     */


    protected function initialize()
    {
        parent::initialize();
        $flow_num=input('flow_num/s','');
        if ($flow_num && $GLOBALS['flow']['helper']==0){
            $this->flow = FlowList::getFlow($flow_num);
        }
    }


    public function name($flow_num)
    {
        if (!isset($this->flow['num']) || $this->flow['num']!=$flow_num){
            $this->flow = FlowList::getFlow($flow_num);
        }
        return $this;
    }


    /***************************** 流程 *****************************/

    /**
     * 获取流程信息
     * @param string $flow_num
     * @return \think\response\Json
     */
    public function getFlowInfo($flow_num='')
    {
        if ($this->flow==[] || !isset($this->flow['num']) || $this->flow['num']!=$flow_num){
            if ($flow_num==''){$flow_num=input('flow_num/s');}
            $flowInfo=FlowList::getFlow($flow_num);
        }else{
            $flowInfo=$this->flow;
        }
        return successJson($flowInfo);
    }


    /**
     * 获取业务流程现在状态
     * @param $id 函数传参调用 或 请求携带id
     * @return \think\response\Json
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public function getFlowStatus($id=0)
    {
        if (!$id){$id=input('id/d');}
        $bill=FlowBill::getBillByDataId($this->flow['id'],$id);
        $info=(new JWF())->flow_watch_getNowStatus($bill);
        return successJson($info);
    }


    /**
     * 执行流程动作
     * @param int $id
     * @param array $option ['act'=>999,'audit_form'=>[]] act必填
     * @return \think\response\Json
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public function doFlowAct($id=0,$option=[])
    {
        if (!$id){$id=input('id/d');}
        if ($option==[]){$option=input('option/a');}
        $bill=FlowBill::getBillByDataId($this->flow['id'],$id);
        $operatorInfo=['id'=>gv('user.id'),'name'=>gv('user.nickname')];
        $optionDefault=[
            'act'=>999,
            'operatorInfo'=>$operatorInfo,
            'audit_form'=>[],
            'auditorIds'=>'', // 勾选的下一步审核人员
            'nextStepId'=>0, // 指定下一步骤，自由流程会用到，顺序流程不需要指定
            'auditId'=>0, // 撤回到指定步骤，默认0为上一步
        ];
        $option=array_merge($optionDefault,$option);
        $ret=(new JWF())->flow_act_do($bill,$option);
        if ($ret['code']==1){
            $msg=$ret['msg']?$ret['msg']:'操作成功';
            return successJson($msg,$ret['data']);
        }else{
            $msg=$ret['msg']?$ret['msg']:'操作失败';
            return errorJson($msg,$ret['data']);
        }
    }


}
