<?php
/**
 * Created by Jamy
 * Date: 2025/12/02
 * Time: 19:25:39
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Alarm as AlarmM;
use app\admin\service\Alarm as AlarmS;

/**
 * 告警信息
 * Class Alarm
 * @package app\admin\controller
 */
class Alarm extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new AlarmM();
        $this->M = &$this->model;
        $this->service = new AlarmS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 告警信息 *****************************/

    /**
     * 获取告警信息信息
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
     * 获取告警信息列表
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
     * 新增告警信息信息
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
     * 更新告警信息信息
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
     * 删除告警信息信息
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
