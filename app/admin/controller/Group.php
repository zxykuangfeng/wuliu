<?php
/**
 * Created by Jamy
 * Date: 2022/07/08
 * Time: 10:10:57
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Group as GroupM;
use app\admin\service\Group as GroupS;

/**
 * 用户组管理
 * Class Group
 * @package app\admin\controller
 */
class Group extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new GroupM();
        $this->M = &$this->model;
        $this->service = new GroupS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 用户组管理 *****************************/

    /**
     * 获取用户组信息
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
     * 获取用户组列表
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
     * 新增用户组信息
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
     * 更新用户组信息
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
     * 删除用户组信息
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
