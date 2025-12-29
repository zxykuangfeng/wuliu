<?php
/**
 * Created by Jamy
 * Date: 2025/11/03
 * Time: 09:37:21
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Device as DeviceM;
use app\admin\service\Device as DeviceS;

/**
 * 设备管理
 * Class Device
 * @package app\admin\controller
 */
class Device extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new DeviceM();
        $this->M = &$this->model;
        $this->service = new DeviceS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 设备管理 *****************************/

    /**
     * 获取设备信息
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
     * 获取设备列表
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
     * 新增设备信息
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
     * 更新设备信息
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
     * 删除设备信息
     * @return \think\response\Json
     */
    /*
    public function deleteInfo()
    {
        $result=$this->M->deleteInfo();
        return $result;
    }
    */



    /**
 * 获取可用设备列表（用于场馆绑定设备）
 * @return \think\response\Json
 */
public function getSimpleList()
{
    $keyword = input('keyword', '');

    $query = Db::name('device')->where('status', 1);

    if ($keyword) {
        $query->where('name|room_name|building_name|area_name|floor_name', 'like', "%{$keyword}%");
    }

    $rows = $query
        ->field('id, lock_id, name, room_name, building_name, floor_name, area_name')
        ->order('id desc')
        ->select();

    return json([
        'code' => 200,
        'msg'  => 'success',
        'data' => $rows
    ]);
}




}
