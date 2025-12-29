<?php
namespace app\admin\service;

use app\common\util\jamyWorkflow\JWF;
use app\common\util\jamyWorkflow\model\FlowAudit;
use app\common\util\jamyWorkflow\model\FlowBill;
use app\common\util\jamyWorkflow\model\FlowList;
use think\App;
use think\Service;
use app\admin\model\Dict;

class BaseService extends Service
{

    public $model;
    public $flow=false; // false or flowInfo

    public $jwf; // 工作流组件

    public function __construct(App $app)
    {
        parent::__construct($app);
        $this->initialize();
    }

    protected function initialize()
    {
        $this->jwf=new JWF();
    }


    /******************** 对外开放接口，Controller里无需定义自动调用 ********************/

    /**
     * 供Controller的__call自动调用，需要对外开放的接口必须加上 @openApi 注解，否则不调用，这里是个demo。
     * @openApi
     * @return \think\response\Json
     */
    public function testOpenApi(){
        return successJson();
    }

    /************************************************** 增删改查 **************************************************/

    /************************************ 查 单条 ************************************/

    /**
     * 获取单条记录
     * @param string $whereOrId
     * @return \think\response\Json
     */
    public function getInfo($whereOrId='')
    {
        if ($whereOrId===''){
            $whereOrId=input('id/d',0);
        }
        if (!is_array($whereOrId) && !is_numeric($whereOrId)){
            return errorJson('参数错误');
        }

        try{
            try{
                $whereOrId=$this->getInfo_queryBefore($whereOrId);
                $data=$this->model->getInfo($whereOrId);
            }catch (\Exception|\Error $e){
                // throw $e; // 模型中返回的错误信息
                throw new \Exception('查询失败');
            }
            $data=$this->getInfo_queryAfter($data);

            // 更新流程单据中的待审核人员（防止流程步骤发生变化，就是类似重新匹配流程）
            if ($this->flow!==[]){

            }

            return successJson($data);
        }catch (\CommonException $e){
            return returnJson($e->getCode(),['msg'=>$e->getMessage(),'data'=>$e->getData()]);
        }catch (\Exception $e){
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }
    }

    protected function getInfo_queryBefore($whereOrId){
        return $whereOrId;
    }

    protected function getInfo_queryAfter($data)
    {
        // throwCommonException('queryAfter error'); // 如需打断，抛出错误即可，throwCommonException可携带data
        return $data;
    }


    /************************************ 查 列表 ************************************/

    /**
     * 获取列表
     * @param array $params
     * @return \think\response\Json
     * @throws \Exception
     */
    public function getList($params=[])
    {
        $alias=$this->model->getAlias();
        $paramsDefault=[
            'search'=>[],
            'pagination'=>[],
            'returnTree'=>false,
            'lazyLoadTree'=>false,
            'order'=>"{$alias}.id desc",
            'fields'=>"",
            'withJoin'=>[[],''],
            'with'=>[],
        ];

        if ($params===[]){
            // 接口可以传递的参数都在这里进行初始化
            $treeConf=input('treeConfig/a',['tree'=>0,'lazy'=>0]);
            $params=[
                'search'=>input('search/a',[]),
                'pagination'=>input('pagination/a',[]),
                'returnTree'=>(isset($treeConf['tree'])&&$treeConf['tree'])?true:false,
                'lazyLoadTree'=>(isset($treeConf['lazy'])&&$treeConf['lazy'])?true:false,
            ];
        }
        $params=array_merge($paramsDefault,$params);

        try{
            // 默认搜索条件
            $search=$params['search'];
            $where=[];
            if (is_array($search) && count($search)>0){
                $where=$this->getList_makeWhere($search);
                if (isset($search['create_time']) && $search['create_time']!==''){
                    $where[]=["{$alias}.create_time",'between',[strtotime($search['create_time'][0]),strtotime($search['create_time'][1])+86400]];
                }
                if (isset($search['status']) && $search['status']!==''){
                    $where[]=["{$alias}.status",'=',$search['status']];
                }
                if ($this->flow){
                    if (!isset($search['flow_watch_type']) || !$search['flow_watch_type']){
                        $search['flow_watch_type']=0;
                    }
                    $bill_data_ids=$this->jwf->flow_watch_type_getBillIds($this->flow,$search['flow_watch_type'],$GLOBALS['base']['user'],true);
                    $where[]=["{$alias}.id",'in',$bill_data_ids];
                }
            }
            $params['where']=$where;
            $params=$this->getList_queryBefore($params);
            try{
                $data=$this->model->getList($params);
            }catch (\Exception|\Error $e){
                // throw $e; // 模型中返回的错误信息
                throw new \Exception('查询失败',$e->getCode());
            }
            $data=$this->getList_queryAfter($data);

            $data=$this->getList_flow_addFlowInfo($data);

            return successJson($data);
        }catch (\CommonException $e){
            return returnJson($e->getCode(),['msg'=>$e->getMessage(),'data'=>$e->getData()]);
        }catch (\Exception $e){
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }


    }

    /**
     * 获取列表_组装搜索条件，可被覆写
     * @param array $search
     * @return array
     */
    protected function getList_makeWhere($search)
    {
        $alias=$this->model->getAlias();
        $where=[];
        // 树形表格需要用到pid
        if (isset($search['pid']) && $search['pid']!==''){
            $where[]=["{$alias}.pid",'=',$search['pid']];
        }
        if (isset($search['keyword']) && $search['keyword']!==''){
            $where[]=["{$alias}.name",'like','%'.$search['keyword'].'%'];
        }
        return $where;
    }

    protected function getList_queryBefore($queryParams){
        // $queryParams['withJoin'][0]=['siteInfo'];
        // $queryParams['withJoin'][1]='LEFT';
        // $queryParams['with']=['siteInfo'];
        // throwCommonException('queryBefore error'); // 如需打断，抛出错误即可。
        return $queryParams;
    }

    protected function getList_queryAfter($data){
        // throwCommonException('queryAfter error'); // 如需打断，抛出错误即可。
        return $data;
    }

    protected function getList_flow_addFlowInfo($data){
        // 流程信息
        if (!$this->flow){return $data;}

        $data['flowInfo']=$this->flow;
        foreach ($data['rows'] as &$row) {
            $row['billInfo']=FlowBill::getBillByDataId($this->flow['id'],$row[$this->model->pk]);
            $row['billInfo']['needMeAudit']=($row['billInfo'] && $row['billInfo']['flow_status']==0 && in_array($GLOBALS['base']['user']['id'],explode(',',$row['billInfo']['now_auditor_id'])))?1:0;
        }
        $bill_ids=$this->jwf->flow_watch_type_getBillIds($this->flow,2,$GLOBALS['base']['user']);
        $data['noticeInfo']=[
            'flow_watch_type_2'=>count($bill_ids),
        ];

        return $data;
    }


    /************************************ 增 ************************************/

    /**
     * 添加记录
     * @param array $data
     * @return \think\response\Json
     * @throws \Exception
     */
    public function addInfo($data=[])
    {
        if ($data===[]){
            $data=input();
        }
        if (!is_array($data)){
            return errorJson('参数错误');
        }

        $this->model->startTrans();
        try{
            $main_data=$this->addInfo_saveBefore($data);
            // 处理系统字段
            $main_data['site_id']=$GLOBALS['base']['user']['site_id'];
            $main_data['uid']=$GLOBALS['base']['user']['id'];
            // $main_data['flow_status']=0;

            // 执行保存
            $model_ret=$this->model->addInfo($main_data);
            if ($model_ret['code']){
                $main_data[$model_ret['primaryKey']]=$model_ret['pk']; // 获取插入的主键
                $ret=$this->addInfo_saveAfter($data,$main_data);

                // 创建流程单据
                $this->addInfo_flow_createBill($main_data);

                $this->model->commit();
                return successJson('保存成功',$ret?$ret:[]);
            }else{
                // var_dump($add_ret['msg']); // 模型中返回的错误信息
                throw new \Exception('保存失败');
            }
        }catch (\CommonException $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }catch (\Exception $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }


    }

    /**
     * 新增之前动作
     * @param $data , 如有子表数据，要在这里去除掉只保留主表数据
     * @return mixed
     */
    protected function addInfo_saveBefore($data)
    {
        // throwCommonException('saveBefore error'); // 如需打断，抛出错误即可。
        return $data;
    }

    /**
     * 新增完成之后动作
     * @param $data , 可能是携带子表数据的原始表单数据
     * @param $main_data , 主表保存的数据
     * @return array
     */
    protected function addInfo_saveAfter($data,$main_data)
    {
        $ret=[];
        // throwCommonException('saveAfter error'); // 如需打断，抛出错误即可。
        return $ret;
    }


    /**
     * 创建流程单据
     * @param $main_data
     * @throws \Exception
     */
    protected function addInfo_flow_createBill($main_data)
    {
        if ($this->flow){
            $main_data['flow_status']=0;
            $this->jwf->flow_init_create_bill([
                'flow_num'=>$this->flow['id'], // 流程编号或流程id
                'lineData'=>$main_data, // 业务数据
                // 还有一些其它的参数没有写进来
            ]);
        }
    }



    /************************************ 改 ************************************/

    /**
     * 更新记录
     * @param array $data
     * @return \think\response\Json
     * @throws \Exception
     */
    public function updateInfo($data=[])
    {
        if ($data===[]){
            $data=input();
        }
        if (!is_array($data)){
            return errorJson('参数错误');
        }

        $data_origin=$this->model::where($this->model->pk,$data[$this->model->pk])->find();
        $this->updateInfo_check($data,$data_origin);

        $this->model->startTrans();
        try{
            $main_data=$this->updateInfo_saveBefore($data,$data_origin);

            // 判断流程状态，审批中不可以修改
            $this->updateInfo_flow_checkFlowStatus($main_data);

            $readonlyFields=$this->updateInfo_getReadonlyFields();
            $model_ret=$this->model->updateInfo($main_data,$readonlyFields);
            if ($model_ret['code']){
                // 退回重新编辑，提交后要进入下一步
                $this->updateInfo_flow_reEditDone($main_data);

                $ret=$this->updateInfo_saveAfter($data,$main_data);
                $this->model->commit();
                return successJson('保存成功',$ret?$ret:[]);
            }else{
                // var_dump($model_ret['msg']); // 模型中返回的错误信息
                throw new \Exception('保存失败');
            }
        }catch (\CommonException $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage(),'data'=>$e->getData()]);
        }catch (\Exception $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }
    }

    /**
     * 保存时不用更新的字段
     * @return array
     */
    protected function updateInfo_getReadonlyFields(){
        return [];
    }

    protected function updateInfo_check($data,$data_origin)
    {
        if (!$data_origin){
            errorJson('数据不存在')->send();
            exit();
        }
        if (isset($data_origin['uid']) && $GLOBALS['base']['user']['id']!=$data_origin['uid']){
            errorJson('无法编辑他人数据')->send();
            exit();
        }
    }

    protected function updateInfo_saveBefore($data,$data_origin)
    {
        // throwCommonException('saveBefore error'); // 如需打断，抛出错误即可。
        return $data;
    }

    protected function updateInfo_saveAfter($data,$main_data)
    {
        $ret=[];
        // $id=getIdValueFromWhereArr($whereOrId);
        // throwCommonException('saveAfter error'); // 如需打断，抛出错误即可。
        return $ret;
    }

    protected function updateInfo_flow_checkFlowStatus($main_data)
    {
        if ($this->flow){
            $bill=FlowBill::getBillByDataId($this->flow['id'],$main_data[$this->model->pk]);
            $audit=FlowAudit::where('bill_id',$bill['id'])->order('id desc')->find();

            if ($audit['step_id']!=0 && $audit['auditor_id']!=$bill['uid']){
                throwCommonException('当前流程状态无法编辑');
            }

            // if ( $bill['step_count']!=0 && $bill['now_step_id']!=0 && $audit['step_id']!=0){
            //     throwCommonException('当前流程状态无法编辑');
            // }


        }
        // return $ret;
    }

    /**
     * 申请人重新编辑完成
     * @param $main_data
     * @throws \CommonException
     */
    protected function updateInfo_flow_reEditDone($main_data)
    {
        if ($this->flow){
            $bill=FlowBill::getBillByDataId($this->flow['id'],$main_data[$this->model->pk]);
            if ($bill['now_step_id']==0){
                // 被退回的状态
                $this->jwf->flow_reedit_done([
                    'bill'=>$bill,
                    'lineData'=>$main_data,
                    // 还有一些其它的参数没有写进来
                ]);
            }
        }
    }


    /************************************ 删 ************************************/

    /**
     * 删除记录
     * @param array $whereOrId
     * @return \think\response\Json
     * @throws \Exception
     */
    public function deleteInfo($whereOrId=[])
    {
        if ($whereOrId===[]){
            $whereOrId=input('id/d');
        }
        if (!is_array($whereOrId) && !is_numeric($whereOrId)){
            return errorJson('参数错误');
        }

        if (is_numeric($whereOrId)){
            $where[]=[$this->model->pk,'=',$whereOrId];
        }else{
            $where=$whereOrId;
        }
        $data_origin=$this->model::where($where)->find();
        $this->deleteInfo_check($whereOrId,$data_origin);

        $this->model->startTrans();
        try{
            $whereOrId=$this->deleteInfo_deleteBefore($whereOrId,$data_origin);
            $model_ret=$this->model->deleteInfo($whereOrId);
            if ($model_ret){
                $this->deleteInfo_flow_deleteBill($data_origin[$this->model->pk]);
                $ret=$this->deleteInfo_deleteAfter($whereOrId);
                $this->model->commit();
                return successJson('删除成功',$ret?$ret:[]);
            }else{
                throw new \Exception('删除失败');
            }
        }catch (\CommonException $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage(),'data'=>$e->getData()]);
        }catch (\Exception $e){
            $this->model->rollback();
            return returnJson($e->getCode(),['msg'=>$e->getMessage()]);
        }
    }


    protected function deleteInfo_check($whereOrId,$data_origin)
    {
        if (!$data_origin){
            errorJson('数据不存在')->send();
            exit();
        }
        if (isset($data_origin['uid']) && $GLOBALS['base']['user']['id']!=$data_origin['uid']){
            errorJson('无法删除他人数据')->send();
            exit();
        }
    }


    protected function deleteInfo_deleteBefore($whereOrId,$data_origin)
    {
        // throwCommonException('deleteBefore error'); // 如需打断，抛出错误即可。
        return $whereOrId;
    }

    protected function deleteInfo_deleteAfter($whereOrId)
    {
        $ret=[];
        // throwCommonException('deleteAfter error'); // 如需打断，抛出错误即可。
        return $ret;
    }

    protected function deleteInfo_flow_deleteBill($data_id){
        if ($this->flow){
            FlowBill::deleteBill($this->flow['id'],$data_id);
        }
    }



    /************************************ 批量 ************************************/

    /**
     * 批量删除
     */
    public function batchDelete($whereOrIds=[])
    {
        if ($whereOrIds===[] || !is_array($whereOrIds)){
            $ids=input('ids/a');
        }elseif (is_numeric($whereOrIds[0])){
            $ids=input('ids/a');
        }else{
            $ids=$this->model->where($whereOrIds)->column('id');
        }
        if (!is_array($ids)){
            return errorJson('参数错误');
        }

        $r=$this->model->batchDelete($ids);
        if ($r){
            return successJson();
        }else{
            return errorJson();
        }
    }



    /************************************************** 流程 **************************************************/





    /************************************************** 其它 **************************************************/






}