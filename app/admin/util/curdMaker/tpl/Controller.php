<?php
/**
 * Created by _authorName_
 * Date: _date_
 * Time: _time_
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\_Model_ as _Model_M;
use app\admin\service\_Service_ as _Service_S;

/**
 * _ControllerName_
 * Class _Controller_
 * @package app\admin\controller
 */
class _Controller_ extends _extendController_
{

    public $_ModelVariable_; // model
    public $_ServiceVariable_; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new _Model_M();
        $this->_ModelVariable_ = &$this->model;
        $this->service = new _Service_S($this->app);
        $this->_ServiceVariable_ = &$this->service;
    }


    /***************************** _ControllerName_ *****************************/

    /**
     * _method.getInfo.name_
     * @return \think\response\Json
     */
    /*
    public function getInfo()
    {
        $result=$this->_ServiceVariable_->getInfo();
        return $result;
    }
    */


    /**
     * _method.getList.name_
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
        $result=$this->_ModelVariable_->getList($params);
        return $result;
    }
    */

    /**
     * _method.addInfo.name_
     * @return \think\response\Json
     */
    /*
    public function addInfo()
    {
        $result=$this->_ModelVariable_->addInfo();
        return $result;
    }
    */

    /**
     * _method.updateInfo.name_
     * @return \think\response\Json
     */
    /*
    public function updateInfo()
    {
        $result=$this->_ModelVariable_->updateInfo();
        return $result;
    }
    */

    /**
     * _method.deleteInfo.name_
     * @return \think\response\Json
     */
    /*
    public function deleteInfo()
    {
        $result=$this->_ModelVariable_->deleteInfo();
        return $result;
    }
    */





}
