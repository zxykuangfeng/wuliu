<?php 
namespace app\api\controller;

use app\BaseController;
use think\facade\Db;

class Test extends BaseController
{

    public function doSend(){
        $api = 'http://218.92.188.45:58888/cootoo/getDeviceInfos';
        $key = 'cootoo';
        $appID = '8888';
        $requestID = rand();
        $time = time();
        $sign1 = md5($time."|".$key);
        $sign = md5($sign1."|".$appID."|".$key);

        $res = $this->curlPost($api,[
            'appID' => $appID,
            'requestID' => $requestID,
            'time' => $time,
            'sign' => $sign
        ]);

        // 转数组
        $arr = json_decode($res, true);

        if(!$arr || !isset($arr['data'])){
            return json(['code'=>0,'msg'=>'厂家数据格式错误','data'=>$arr]);
        }

        $count = 0;

        foreach($arr['data'] as $item){

            // 数据完整性检查
            if(!isset($item['lockID']) || !isset($item['roomName'])){
                continue;
            }

            // 是否已存在
            $exists = Db::name('device')
                ->where('lock_id', $item['lockID'])
                ->where('site_id', 1)
                ->find();

            if($exists){
                continue;
            }

            // 插入数据
            Db::name('device')->insert([
                'site_id'       => 1,
                'uid'           => 1,
                'name'          => $item['roomName'] . '琴房锁',
                'lock_id'       => $item['lockID'],
                'room_name'     => $item['roomName'],
                'building_name' => $item['buildingName'] ?? '',
                'area_name'     => $item['areaName'] ?? '',
                'floor_name'    => $item['floorName'] ?? '',
                'unit_no'       => $item['unitNo'] ?? '',
                'location_id'   => $item['locationID'] ?? 0,
                'status'        => 1,
                'create_time'   => time()
            ]);

            $count++;
        }

        return json([
            'code' => 1,
            'msg' => '同步成功, 新增设备数量：'.$count,
            'total' => count($arr['data'])
        ]);
    }



    // curlPost 方法保持不变
    function curlPost($url,$postFields,$headers=[]){
        $postFields = json_encode($postFields);
        $headersAll = array(
            'Content-Type: application/json; charset=utf-8'
        );
        $headersAll = array_merge($headersAll,$headers);
    
        $ch = curl_init();
        curl_setopt( $ch, CURLOPT_URL, $url );
        curl_setopt( $ch, CURLOPT_HTTPHEADER, $headersAll);
        curl_setopt($ch, CURLOPT_IPRESOLVE, CURL_IPRESOLVE_V4);
        curl_setopt( $ch, CURLOPT_RETURNTRANSFER, 1 );
        curl_setopt( $ch, CURLOPT_POST, 1 );
        curl_setopt( $ch, CURLOPT_POSTFIELDS, $postFields);
        curl_setopt( $ch, CURLOPT_TIMEOUT,60);
        curl_setopt( $ch, CURLOPT_SSL_VERIFYHOST, 0);
        curl_setopt( $ch, CURLOPT_SSL_VERIFYPEER, 0);
        $ret = curl_exec( $ch );
        
        if ($ret === false) {
            $result = curl_error($ch);
        } else {
            $rsp = curl_getinfo($ch, CURLINFO_HTTP_CODE);
            if ($rsp != 200) {
                $result = "请求状态 ".$rsp." ".curl_error($ch);
            } else {
                $result = $ret;
            }
        }
        curl_close($ch);
        return $result;
    }

    public function importFromDevice()
{
    // 1. 取出所有未删除的设备
    $deviceList = Db::name('device')
        ->whereNull('delete_time')
        ->select()
        ->toArray();

    if (empty($deviceList)) {
        return json([
            'code' => 200,
            'msg'  => '设备表没有可导入的数据',
        ]);
    }

    // 2. 查出已经绑定过的 device_id，避免重复导入
    $existsDeviceIds = Db::name('venue')
        ->whereNull('delete_time')
        ->whereNotNull('device_id')
        ->column('device_id');

    $existsDeviceIds = $existsDeviceIds ? $existsDeviceIds : [];

    $now   = time();
    $rows  = [];
    $total = 0;
    $skip  = 0;

    foreach ($deviceList as $dev) {
        $total++;

        // 如果这个设备已经在场馆里绑定过，就跳过
        if (in_array($dev['id'], $existsDeviceIds)) {
            $skip++;
            continue;
        }

    $cleanName = str_replace('锁', '', $dev['name']);

    // 从 "1201琴房锁" 解析房间号（提取前面连续数字）
    preg_match('/^\d+/', $cleanName, $match);

        $rows[] = [
            'site_id'      => $dev['site_id'],
            'uid'          => $dev['uid'],
            'name'         => $cleanName ?: '未命名场馆',

            // 场馆类型：默认先按琴房处理，后续你可以手动调整
            'venue_type'   => 1, // 1：琴房

            // 目前设备表没有建筑/楼层/房间号这些字段，只能先留空或后面人工维护
            'building_name'=> $dev['building_name'],
            'area_name'=> $dev['area_name'],
            'area_id'=> 1,
            'floor_name'   => $dev['floor_name'],
            'room_no'      => $dev['room_name'],

            // 可容纳人数，默认 1
            'capacity'     => 1,

            // 是否开放预约：默认开放
            'open_status'  => 1,

            // 开放时间段：你说的早 9 到晚 17 点
            'open_time'    => '09:00-17:00',

            // 备注：标一下来源，方便后面区分
            'remark'       => '由设备表自动导入，设备ID：' . $dev['id'],

            'pid'          => 0,
            'level'        => 1,
            'sort'         => $dev['sort'] ?? 99,
            'flow_status'  => $dev['flow_status'] ?? 0,
            'status'       => $dev['status'] ?? 1,
            'create_time'  => $dev['create_time'] ?: $now,
            'update_time'  => $dev['update_time'] ?: $now,
            'delete_time'  => null,

            // 绑定设备
            'device_id'    => $dev['id'],

            // 区域：先用设备上的 rid，当作 area_id 用
            'area_id'      => $dev['rid'] ?? null,
        ];
    }

    if (empty($rows)) {
        return json([
            'code' => 200,
            'msg'  => '所有设备都已在场馆表中绑定，无需再次导入',
            'data' => [
                'total_device' => $total,
                'skip'         => $skip,
                'inserted'     => 0,
            ]
        ]);
    }

    // 3. 批量插入
    $inserted = Db::name('venue')->insertAll($rows);

    return json([
        'code' => 200,
        'msg'  => '导入成功',
        'data' => [
            'total_device' => $total,
            'skip'         => $skip,
            'inserted'     => $inserted,
        ]
    ]);
}
}
