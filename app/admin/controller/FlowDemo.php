<?php
/**
 * Created by Jamy
 * Date: 2022/08/24
 * Time: 11:10:42
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\FlowDemo as FlowDemoM;
use app\admin\service\FlowDemo as FlowDemoS;

/**
 * 流程demo
 * Class FlowDemo
 * @package app\admin\controller
 */
class FlowDemo extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new FlowDemoM();
        $this->M = &$this->model;
        $this->service = new FlowDemoS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 流程demo *****************************/

    /**
     * 获取流程demo信息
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
     * 获取流程demo列表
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
     * 新增流程demo信息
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
     * 更新流程demo信息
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
     * 删除流程demo信息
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
