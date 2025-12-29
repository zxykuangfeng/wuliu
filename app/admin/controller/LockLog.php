<?php
/**
 * Created by Jamy
 * Date: 2025/12/02
 * Time: 19:21:15
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\LockLog as LockLogM;
use app\admin\service\LockLog as LockLogS;

/**
 * 记录列表
 * Class LockLog
 * @package app\admin\controller
 */
class LockLog extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new LockLogM();
        $this->M = &$this->model;
        $this->service = new LockLogS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 记录列表 *****************************/

    /**
     * 获取记录列表信息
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
     * 获取记录列表列表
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
     * 新增记录列表信息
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
     * 更新记录列表信息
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
     * 删除记录列表信息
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
