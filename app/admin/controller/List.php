<?php
/**
 * Created by Jamy
 * Date: 2025/11/21
 * Time: 08:51:41
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;


/**
 * 预约记录
 * Class List
 * @package app\admin\controller
 */
class List extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new ListM();
        $this->M = &$this->model;
        $this->service = new ListS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 预约记录 *****************************/

    /**
     * 获取预约记录信息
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
     * 获取预约记录列表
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
     * 新增预约记录信息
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
     * 更新预约记录信息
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
     * 删除预约记录信息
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
