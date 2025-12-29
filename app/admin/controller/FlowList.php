<?php
/**
 * Created by Jamy
 * Date: 2022/08/22
 * Time: 11:37:43
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\FlowList as FlowListM;
use app\admin\service\FlowList as FlowListS;

/**
 * 流程列表
 * Class FlowList
 * @package app\admin\controller
 */
class FlowList extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new FlowListM();
        $this->M = &$this->model;
        $this->service = new FlowListS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 流程列表 *****************************/

    /**
     * 获取流程列表信息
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
     * 获取流程列表列表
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
     * 新增流程列表信息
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
     * 更新流程列表信息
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
     * 删除流程列表信息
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
