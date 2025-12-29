<?php
namespace app\api\controller;

use think\facade\Db;
use think\facade\Log;
use app\api\controller\DdInterface;

class Jb
{
    public function getDeviceStatus()
    {
        $dd = new DdInterface();
        $response = $dd->checkDeviceStatus([]);
        if(is_array($response)){
            $data = $response['data'];
            $insertAll = [];
            $time = time();
            foreach($data as $v){
                $lockId = $v['lockID'];
                $power = $v['battery'];
                $status = ($v['status'] == '在线') ? 1 : 0;
                Db::name('device')->where('lock_id',$lockId)->update([
                    'power' => $power,
                    'status' => $status
                ]);
                $insertAll[] = [
                    'lockId' => $v['lockID'],
                    'power' => $power,
                    'status' => $status,
                    'create_time' => $time
                ];
            }
            Db::name('device_status')->insertAll($insertAll);
        }

        echo 'SUCCESS';
    }

    public function queryLog()
    {
        set_time_limit(0);
        $dd = new DdInterface();
        $device = Db::name('device')->whereNull('delete_time')->column('lock_id');
        if($device){
            $startTime = date('Y-m-d 00:00:00', strtotime('yesterday'));
            $endTime = date('Y-m-d 23:59:59', strtotime('yesterday'));
            foreach($device as $v){
                $response = $dd->lockLog([
                    'lockID' => $v,
                    'pageSize' => 100,
                    'startTime' => $startTime,
                    'endTime' => $endTime
                ]);
                if(is_array($response) && $response['dataList']){
                    $data = $response['dataList'];
                    Db::name('lock_log')->insertAll($data);
                }
            }
        }

        echo 'SUCCESS';
    }
}
