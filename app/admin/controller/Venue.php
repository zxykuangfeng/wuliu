<?php
/**
 * Created by Jamy
 * Date: 2025/11/28
 * Time: 11:27:35
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Venue as VenueM;
use app\admin\service\Venue as VenueS;

/**
 * 场馆管理
 * Class Venue
 * @package app\admin\controller
 */
class Venue extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new VenueM();
        $this->M = &$this->model;
        $this->service = new VenueS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 场馆管理 *****************************/

    /**
     * 获取场馆信息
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
     * 获取场馆列表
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
     * 新增场馆信息
     * @return \think\response\Json
     */

     /**
 * 新增场馆信息
 * @return \think\response\Json
 */
public function addInfo()
{
    $data = request()->post();

    if (empty($data['name'])) {
        return json(['code'=>400, 'msg'=>'请输入场馆名称']);
    }

    // radio 提交的是字符串 → 转成 int
    $venue_type = isset($data['venue_type']) ? intval($data['venue_type']) : 1;

    $insert = [
        'site_id'       => $this->site_id ?? 1,
        'uid'           => $this->uid ?? 1,
        'name'          => $data['name'] ?? '',
        'room_no'       => $data['room_no'] ?? '',
        'venue_type'    => $venue_type,
        'area_name'     => $data['area_name'] ?? '',
        'building_name' => $data['building_name'] ?? '',
        'floor_name'    => $data['floor_name'] ?? '',
        'capacity'      => isset($data['capacity']) ? intval($data['capacity']) : 0,
        'lock_id'       => isset($data['lock_id']) ? intval($data['lock_id']) : 0,
        'sort'          => isset($data['sort']) ? intval($data['sort']) : 99,
        'status'        => isset($data['status']) ? intval($data['status']) : 1,
        'device_id'    => intval($data['device_id'] ?? 0),
        'area_id'=>$data['area_id'] ?? '',
        'pid'           => 0,
        'level'         => 1,
        'flow_status'   => 0,
        'create_time'   => time(),
        'update_time'   => time(),
        'type'          => isset($data['type']) ? intval($data['type']) : 1,
    ];

    $res = Db::name('venue')->insert($insert);

    return $res
        ? json(['code'=>200,'msg'=>'新增成功'])
        : json(['code'=>500,'msg'=>'新增失败']);
}

/**
 * 更新场馆信息
 */
public function updateInfo()
{
    $data = request()->post();

    if (empty($data['id'])) {
        return json(['code' => 400, 'msg' => '缺少ID']);
    }

    $venue = Db::name('venue')->where('id', $data['id'])->find();
    if (!$venue) {
        return json(['code' => 404, 'msg' => '场馆不存在']);
    }

    $update = [];

    foreach ([
        'name','room_no','area_name','building_name','floor_name'
    ] as $f) {
        if (isset($data[$f])) $update[$f] = $data[$f];
    }

    if (isset($data['venue_type']))  $update['venue_type'] = intval($data['venue_type']);
    if (isset($data['capacity']))    $update['capacity']   = intval($data['capacity']);
    if (isset($data['device_id']))   $update['device_id']  = intval($data['device_id']);
    if (isset($data['sort']))        $update['sort']       = intval($data['sort']);
    if (isset($data['status']))      $update['status']     = intval($data['status']);
    if (isset($data['is_open']))     $update['is_open']    = intval($data['is_open']);
    if (isset($data['open_status']))     $update['open_status']    = intval($data['open_status']);
    if (isset($data['area_id']))     $update['area_id']    = intval($data['area_id']);
    if (isset($data['type']))     $update['type']    = intval($data['type']);
    $update['update_time'] = time();

    $res = Db::name('venue')->where('id', $data['id'])->update($update);

    return json([
        'code' => $res !== false ? 200 : 500,
        'msg'  => $res !== false ? '更新成功' : '更新失败'
    ]);
}


}
