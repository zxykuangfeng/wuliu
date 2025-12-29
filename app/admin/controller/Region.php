<?php
/**
 * Created by Jamy
 * Date: 2025/11/03
 * Time: 09:32:54
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Region as RegionM;
use app\admin\service\Region as RegionS;

/**
 * 区域管理
 * Class Region
 * @package app\admin\controller
 */
class Region extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new RegionM();
        $this->M = &$this->model;
        $this->service = new RegionS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 区域管理 *****************************/

    /**
     * 获取区域信息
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
     * 获取区域列表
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
     * 新增区域信息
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
     * 更新区域信息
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
     * 删除区域信息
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

    $query = Db::name('region')->where('status', 1);

    $rows = $query
        ->field('id, name')
        ->order('id desc')
        ->select();

    return json([
        'code' => 200,
        'msg'  => 'success',
        'data' => $rows
    ]);
}



}
