<?php
/**
 * Created by Jamy
 * Date: 2025/11/24
 * Time: 15:36:26
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\IdenRecordList as IdenRecordListM;
use app\admin\service\IdenRecordList as IdenRecordListS;

/**
 * 识别记录管理
 * Class IdenRecordList
 * @package app\admin\controller
 */
class IdenRecordList extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new IdenRecordListM();
        $this->M = &$this->model;
        $this->service = new IdenRecordListS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 识别记录管理 *****************************/

    /**
     * 获取识别记录信息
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
     * 获取识别记录列表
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
     * 新增识别记录信息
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
     * 更新识别记录信息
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
     * 删除识别记录信息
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
