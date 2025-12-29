<?php
/**
 * Created by Jamy
 * Date: 2022/08/22
 * Time: 14:11:01
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\FlowStep as FlowStepM;
use app\admin\service\FlowStep as FlowStepS;

/**
 * 流程设计
 * Class FlowStep
 * @package app\admin\controller
 */
class FlowStep extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new FlowStepM();
        $this->M = &$this->model;
        $this->service = new FlowStepS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 流程设计 *****************************/

    /**
     * 获取流程设计信息
     * @return \think\response\Json
     */
    /*
    public function getInfo()
    {
        $result=$this->S->getInfo();
        return $result;
    }
    */


    /**
     * 获取流程设计列表
     * @return \think\response\Json
     */
    /*
    public function getList()
    {
        $params=[
            'search'=>input('search/a',[]),
            'pagination'=>input('pagination/a',[]),
            'returnTree'=>false
        ];
        $result=$this->M->getList($params);
        return $result;
    }
    */

    /**
     * 新增流程设计信息
     * @return \think\response\Json
     */
    /*
    public function addInfo()
    {
        $result=$this->M->addInfo();
        return $result;
    }
    */

    /**
     * 更新流程设计信息
     * @return \think\response\Json
     */
    /*
    public function updateInfo()
    {
        $result=$this->M->updateInfo();
        return $result;
    }
    */

    /**
     * 删除流程设计信息
     * @return \think\response\Json
     */
    /*
    public function deleteInfo()
    {
        $result=$this->M->deleteInfo();
        return $result;
    }
    */





}
