<?php
namespace app\admin\controller;

use app\BaseController;


/**
 * 短信服务，可以做成多家服务商统一接口，暂时先直接用 sendSms() 发送阿里云的短信
 * Class Sms
 * @package app\admin\controller
 */
class Sms extends BaseController
{



    /**
     * 上行消息接收 回调
     * @return false|string
     */
    public function recive(){
        $data=file_get_contents('php://input');
        file_put_contents('sms.txt',$data);
        return json_encode(["code"=>0, "msg"=>"成功"], JSON_UNESCAPED_UNICODE);
    }

}
