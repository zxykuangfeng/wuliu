<?php

namespace app\api\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class Record extends ApiBase
{
    public function add()
    {
        $uid = gv('api_user.id');
    
        // 邀约相关字段（可能为空）
        $host_id   = input('host_id/d', 0);
        $host_name = input('host_name', '', 'trim');
    
        // 判断是否绑定信息
        $flag = Db::name('user')->where(['id' => $uid, 'status' => 1])->value('flag');
        if (!$flag) {
            return errorJson('请先绑定个人信息');
        }
    
        // 基本信息
        $stime  = input('stime');
        $etime  = input('etime');
        $reason = input('reason');
    
        if (!$stime || !$etime || !$reason) {
            return errorJson('请填写必填项');
        }
    
        $stime = strtotime($stime);
        $etime = strtotime($etime);
    
        if ($etime <= $stime) {
            return errorJson('结束时间不能小于开始时间');
        }
    
        // ⭐ 新增判断：预约时间必须大于今天（只能预约明天）
        $tomorrowZero = strtotime(date('Y-m-d 00:00:00', strtotime('+1 day')));
    
        if ($stime < $tomorrowZero) {
            return errorJson('预约时间必须为明天及以后，不能预约当天');
        }
    
        // 邀请类型
        if ($host_id > 0 && $host_name !== '') {
            $type   = 2;
            $status = 2;
        } else {
            $type   = 1;
            $status = 1;
        }
    
        // 插入记录
        $rid = Db::name('visit_record')->insert([
            'type'        => $type,
            'stime'       => $stime,
            'etime'       => $etime,
            'uid'         => $uid,
            'reason'      => $reason,
            'host_id'     => $host_id,
            'host_name'   => $host_name,
            'create_time' => time(),
            'status'      => $status
        ]);
    
        if (!$rid) {
            return errorJson('操作失败');
        }
    
        return successJson('操作成功');
    }
    

    public function list()
    {
        $page = input('page',1);
        $limit = input('limit',$this->limit);
        $uid = gv('api_user.id');
        $status = input('status');
        $where = [];
        // if($status){
            $where[] = ['uid','=',$uid];
        // }
        $record = Db::name('visit_record')->field('id,stime,etime,reason,create_time,status')->whereNull('delete_time')->where($where)->page($page,$limit)->select()->toArray();
        if($record){
            foreach($record as &$v){
                $v['stime'] = date('Y-m-d H:i:s',$v['stime']);
                $v['etime'] = date('Y-m-d H:i:s',$v['etime']);
                $v['create_time'] = date('Y-m-d H:i:s',$v['create_time']);
            }
        }

        return successJson('操作成功',$record);
    }



    public function getInviteInfo()
    {
        $invite = input('invite', '', 'trim');

        if ($invite === '') {
            return errorJson('邀请码不能为空');
        }

        // 查询 teacher_invite
        $inv = Db::name('teacher_invite')
            ->where(['invite_code' => $invite])
            ->find();

        if (!$inv) {
            return errorJson('邀请码不存在或已失效');
        }

        // 查询教职工用户信息
        $teacher = Db::name('user')
            ->field('id,name,mobile,idnum')
            ->where(['id' => $inv['teacher_id'], 'status' => 1])
            ->find();

        if (!$teacher) {
            return errorJson('被访人不存在或已禁用');
        }

        // 若手机号/身份证信息是加密存储，可在这里解密
        if (!empty($teacher['mobile']) && function_exists('decData')) {
            $teacher['mobile'] = decData($teacher['mobile']);
        }
        if (!empty($teacher['idnum']) && function_exists('decData')) {
            $teacher['idnum'] = decData($teacher['idnum']);
        }

        return successJson('获取成功', [
            'invite'  => $invite,
            'teacher' => $teacher
        ]);
    }


    public function getVenueList()   
{
    $page  = input('page', 1);
    $limit = input('limit', 100);

    // 场馆类型（1 琴房 / 2 体育馆 / 3 教室 / 4 舞蹈房 / 5 会议室）
    $venueType = input('venue_type/d', 1);

    // ⭐ 楼栋类型
    $buildingType = input('building_type/d', 0);

    // 基本条件
    $where = [
        ['status', '=', 1],
        ['open_status', '=', 1],
    ];

    if ($venueType > 0) {
        $where[] = ['venue_type', '=', $venueType];
    }

    if ($buildingType > 0) {
        $where[] = ['building_type', '=', $buildingType];
    }

    // ⭐ 查询场馆列表（包含 device_id）
    $list = Db::name('venue')
        ->field('id,name,venue_type,building_name,floor_name,room_no,capacity,open_time,remark,sort,building_type,device_id')
        ->whereNull('delete_time')
        ->where($where)
        ->order('id asc')
        ->page($page, $limit)
        ->select()
        ->toArray();

    if (!$list) {
        return successJson('获取成功', []);
    }

    // ⭐ 收集所有 device_id
    $deviceIds = array_column($list, 'device_id');
    $deviceIds = array_filter($deviceIds);

    // ⭐ 查询设备电量 + 在线状态（一次性查）
    $deviceInfos = [];
    if (!empty($deviceIds)) {
        $deviceInfos = Db::name('device')
            ->whereIn('id', $deviceIds)
            ->column('power,status', 'id');  
            // 返回格式:
            // [
            //   89 => ['power'=>78, 'status'=>1],
            //   102 => ['power'=>20, 'status'=>0]
            // ]
    }

    // ⭐ 拼接 power + device_status
    foreach ($list as &$item) {
        $did = $item['device_id'];

        if (isset($deviceInfos[$did])) {
            $item['power'] = intval($deviceInfos[$did]['power']);
            $item['device_status'] = intval($deviceInfos[$did]['status']);
        } else {
            // 没有设备时默认值
            $item['power'] = null;
            $item['device_status'] = 0; // 默认不在线
        }
    }

    return successJson('获取成功', $list);
}



public function createVenueOrder()
{
    $uid = gv('api_user.id');
    $siteId = gv('api_user.site_id');

    $venueId = input('venue_id/d', 0);
    $date = input('date', '', 'trim');
    $timeRange = input('time_range', '', 'trim');

    if (!$venueId) return errorJson('请选择场馆');
    if (!$date) return errorJson('请选择日期');
    if (!$timeRange) return errorJson('请选择时间段');

    // 日期格式检查
    if (strtotime($date) === false) {
        return errorJson('日期格式不正确');
    }

    // 查询场馆（含 device_id）
    $venue = Db::name('venue')
        ->where(['id' => $venueId, 'open_status' => 1, 'status' => 1])
        ->whereNull('delete_time')
        ->find();

    if (!$venue) return errorJson('场馆不存在或未开放预约');

    if (empty($venue['device_id'])) {
        return errorJson('该场馆未绑定设备，无法预约');
    }

    // ⭐ 设备表取 lock_id
    $device = Db::name('device')
        ->where('id', $venue['device_id'])
        ->find();

    if (!$device || empty($device['lock_id'])) {
        return errorJson('该场馆门锁未配置，无法预约');
    }

    $lockID = $device['lock_id'];

    // 解析时间段
    list($start, $end) = explode('-', $timeRange);

    // ⭐ 要求格式：yyyy-MM-dd HH:mm:ss
    $startTime = $date . ' ' . $start . ':00';
    $endTime   = $date . ' ' . $end . ':00';

    // 今天预约判断
    if (strtotime($startTime) <= time()) {
        return errorJson('请选择当前时间之后的时间段');
    }

    // 检查冲突
    $conflict = Db::name('venue_order')
        ->where([
            ['venue_id', '=', $venueId],
            ['date', '=', $date],
            ['time_range', '=', $timeRange],
            ['status', 'in', [1, 2]]
        ])
        ->find();

    if ($conflict) {
        return errorJson('该时间段已被预约，请重新选择');
    }

    // 生成 6 位开门密码
    $password = str_pad(rand(0, 999999), 6, '0', STR_PAD_LEFT);

    // 查询用户，用于下发权限
    $user = Db::name('user')->where('id', $uid)->find();

    // 保存预约记录
    $orderId = Db::name('venue_order')->insertGetId([
        'site_id'     => $siteId,
        'uid'         => $uid,
        'venue_id'    => $venueId,
        'date'        => $date,
        'time_range'  => $timeRange,
        'password'    => $password,
        'status'      => 2,  // 已审核通过
        'create_time' => time(),
    ]);

    if (!$orderId) {
        return errorJson('预约失败，请稍后再试');
    }

    // ⭐ 下发开锁权限（不用事务）
    // try {
        $dd = new DdInterface();
        $param = [
            'peopleID'   => $uid,
            'peopleName' => $user['name'],
            'lockID'     => $lockID,         // ⭐ 从设备表取的 lock_id
            'pwd'        => $password,
            'startTime'  => $startTime,      // ⭐ yyyy-MM-dd HH:mm:ss
            'endTime'    => $endTime         // ⭐ yyyy-MM-dd HH:mm:ss
        ];

        var_dump($param);
        die;
        $res = $dd->lock($param);

        if (!is_array($res) || $res['code'] != 0) {
            trace("下发开锁权限失败: " . json_encode($res), 'error');
        }
    // } catch (\Exception $e) {
    //     trace("开锁权限异常：" . $e->getMessage(), 'error');
    // }

    return successJson('预约成功', [
        'password' => $password
    ]);
}



public function getMyVenueOrders()
{
    $uid = gv('api_user.id');
    $siteId = gv('api_user.site_id');

    if (!$uid) {
        return errorJson('未登录');
    }

    // 查询预约记录
    $list = Db::name('venue_order')
        ->alias('o')
        ->join('venue v', 'o.venue_id = v.id', 'left')
        ->field('
            o.id,
            o.venue_id,
            v.name as venue_name,
            v.room_no,
            v.building_name,
            v.floor_name,
            o.date,
            o.time_range,
            o.password,
            o.status,
            o.create_time
        ')
        ->where('o.uid', $uid)
        ->whereNull('o.delete_time')
        ->order('o.id desc')
        ->select()
        ->toArray();

    // 状态文字
    $statusMap = [
        1 => '待审核',
        2 => '已确认',
        3 => '已取消',
    ];

    foreach ($list as &$item) {
        $item['status_text'] = $statusMap[$item['status']] ?? '未知状态';
        $item['create_time_text'] = date('Y-m-d H:i', $item['create_time']);
    }

    return successJson('获取成功', $list);
}


public function getVenueSchedule()
{
    $venueId = input('venue_id/d', 0);
    $date = input('date', '', 'trim');

    if (!$venueId) return errorJson('缺少场馆ID');
    if (!$date) return errorJson('缺少日期');
    if (strtotime($date) === false) return errorJson('日期格式不正确');

    // 查询场馆信息（获取营业时间 open_time）
    $venue = Db::name('venue')
        ->where('id', $venueId)
        ->whereNull('delete_time')
        ->find();

    if (!$venue) return errorJson('场馆不存在');

    // 默认营业时间：08:00-17:00
    $openTime = $venue['open_time'] ?: '08:00-17:00';
    list($startTime, $endTime) = explode('-', $openTime);

    // 生成时间段（每小时）
    $timeSlots = $this->makeTimeSlots($startTime, $endTime);

    // 查询已预约记录
    $orders = Db::name('venue_order')
        ->where('venue_id', $venueId)
        ->where('date', $date)
        ->where('status', 'in', [1, 2]) // 待审核、已确认 都算占用
        ->column('time_range');

    // 组装状态
    $result = [];
    foreach ($timeSlots as $slot) {
        $result[] = [
            'time' => $slot,
            'status' => in_array($slot, $orders) ? 'busy' : 'free'
        ];
    }

    return successJson('获取成功', $result);
}

/**
 * 生成时间段（每小时一次）
 * 如：08:00–09:00
 */
private function makeTimeSlots($start, $end)
{
    $slots = [];

    $startTs = strtotime($start);
    $endTs   = strtotime($end);

    while ($startTs < $endTs) {
        $next = $startTs + 3600; // 1小时
        if ($next > $endTs) break;

        $slots[] = date('H:i', $startTs) . '-' . date('H:i', $next);
        $startTs = $next;
    }

    return $slots;
}

}
