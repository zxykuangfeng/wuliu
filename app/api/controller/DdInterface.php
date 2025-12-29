<?php
namespace app\api\controller;

use think\facade\Db;
use think\facade\Log;

class DdInterface
{
    protected $domain = 'http://10.10.119.240:8888';
    protected $key = 'cootoo';
    protected $appId = '8888';
    protected $apis = [
        'device' => '/cootoo/getDeviceInfos',
        'device_status' => '/cootoo/selectDeviceStatus',
        'lock_log' => '/cootoo/queryLockLog',
        'lock' => '/cootoo/addPeopleToLock',
        'del_lock' => '/cootoo/deletePeopleFromLock',
        'open_lock' => '/cootoo/openLock'
    ];

    protected function createSign()
    {
        $time = time();
        $key = $this->key;
        $sign1 = md5($time."|".$key);
        $sign = md5($sign1."|".$this->appId."|".$key);

        return [$time,$sign];
    }

    /**
     * 获取设备信息
    */
    public function getDevices()
    {
        $url = $this->domain.$this->apis['device'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            'appID' => $this->appId,
            'requestID' => $nonce,
            'time' => $signRes[0],
            'sign' => $signRes[1]
        ];
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return $response['data'];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }

    public function createNonce()
    {
        return str_replace('-','',str_uuid());
    }

    /**
     * 查看设备状态
     * offLineTime 离线判断时间单位小时
     * lockID 门锁ID
     * unitNo 房间编号
    */
    public function checkDeviceStatus($param)
    {
        $url = $this->domain.$this->apis['device_status'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            "appID" => $this->appId,
            "requestID" => $nonce,
            "time" => $signRes[0],
            "sign" => $signRes[1],
        ];
        if(isset($param['offLineTime']) && $param['offLineTime']){
            $data['offLineTime'] = $param['offLineTime'];
        }
        if(isset($param['lockID']) && $param['lockID']){
            $data['lockID'] = $param['lockID'];
        }
        if(isset($param['unitNo']) && $param['unitNo']){
            $data['unitNo'] = $param['unitNo'];
        }
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return $response['data'];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }

    /**
     * 查询开锁日志
     * lockID 门锁id  lockID和peopleID必须要有一个
     * peopleID 人员id
     * pageNo 页数
     * pageSize 每页记录数
     * startTime 开始时间 (最长支持最近三个月)，格式：yyyy-MM-dd HH:mm:ss
     * endTime 结束时间
    */
    public function lockLog($param)
    {
        $url = $this->domain.$this->apis['lock_log'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            'appID' => $this->appId,
            'requestID' => $nonce,
            'time' => $signRes[0],
            'sign' => $signRes[1]
        ];
        if(isset($param['lockID']) && $param['lockID']){
            $data['lockID'] = $param['lockID'];
        }
        if(isset($param['peopleID']) && $param['peopleID']){
            $data['peopleID'] = $param['peopleID'];
        }
        if(isset($param['pageNo']) && $param['pageNo']){
            $data['pageNo'] = $param['pageNo'];
        }
        if(isset($param['pageSize']) && $param['pageSize']){
            $data['pageSize'] = $param['pageSize'];
        }
        if(isset($param['startTime']) && $param['startTime']){
            $data['startTime'] = $param['startTime'];
        }
        if(isset($param['endTime']) && $param['endTime']){
            $data['endTime'] = $param['endTime'];
        }
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return $response['data'];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }

    /**
     * 新增开锁权限
     * peopleID 人员标识
     * peopleName 姓名
     * lockID 门锁id
     * pwd 门锁密码
     * startTime 开始时间
     * endTime 结束时间
     *
    */
    public function lock($param)
    {
        $url = $this->domain.$this->apis['lock'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            'appID' => $this->appId,
            'requestID' => $nonce,
            'time' => $signRes[0],
            'sign' => $signRes[1],
            'openType' => 2
        ];
        $data = array_merge($data,$param);
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return ['code' => 0];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }

    /**
     * 删除用户开锁权限
     * peopleID 用户标识
     * peopleName 姓名
     * lockID 门锁id
    */
    public function delLock($param)
    {
        $url = $this->domain.$this->apis['del_lock'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            'appID' => $this->appId,
            'requestID' => $nonce,
            'time' => $signRes[0],
            'sign' => $signRes[1],
        ];
        $data = array_merge($data,$param);
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return ['code' => 0];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }

    /**
     * 远程开锁
     * peopleID 用户标识
     * peopleName 姓名
     * lockID 门锁id
    */
    public function openLock($param)
    {
        $url = $this->domain.$this->apis['open_lock'];
        $signRes = $this->createSign();
        $nonce = $this->createNonce();
        $data = [
            'appID' => $this->appId,
            'requestID' => $nonce,
            'time' => $signRes[0],
            'sign' => $signRes[1],
        ];
        $data = array_merge($data,$param);
        try{
            $response = httpClient([
                'verify' => false
            ])->postJson($url,$data);
            if($response['code'] != 0){
                return $response['msg'];
            }
            return ['code' => 0];
        }catch(\Exception $e){
            return $e->getMessage();
        }
    }
}
