<?php
namespace app\common\controller;

use AlibabaCloud\Client\AlibabaCloud;
use AlibabaCloud\Client\Exception\ClientException;
use AlibabaCloud\Client\Exception\ServerException;
use think\facade\Db;

class Alibaba
{

    public function __construct($config=[])
    {
        $access=[];
        if ($config==[]){
            $config['site_id']=1;
        }

        if(isset($config['site_id'])){
            $site  = Db::name('site')->where('id',$config['site_id'])->find();
            if (!$site){
                throw new \Exception('无此站点');
            }
            $access['accessKeyId']=$site['aliyun_accessKeyId'];
            $access['accessKeySecret']=$site['aliyun_accessKeySecret'];
        }else{
            $access['accessKeyId']='';
            $access['accessKeySecret']='';
            if (isset($config['accessKeyId']) && isset($config['accessKeySecret'])){
                $access['accessKeyId']=$config['accessKeyId'];
                $access['accessKeySecret']=$config['accessKeySecret'];
            }
        }

        if ($access['accessKeyId']=='' || $access['accessKeySecret']==''){
            throw new \Exception('阿里云凭证不可为空');
        }else{
            AlibabaCloud::accessKeyClient($access['accessKeyId'], $access['accessKeySecret'])
                ->regionId('cn-hangzhou')
                ->asDefaultClient();
        }

    }

    public function sms_sendSms($option){
        $query=[
            'RegionId' => "cn-hangzhou"
        ];

        if (isset($option['typeid'])){
            switch ($option['typeid']){
                case 1:
                    // 这里进行预设短信模板
                    $query['SignName']='sing';
                    $query['TemplateCode']='code';
                    break;

                default:
                    return ['code'=>0, 'msg'=>'未配置此typeid参数'];
            }
        }

        $query['PhoneNumbers']=$option['PhoneNumbers'];

        if (isset($option['SignName'])){
            $query['SignName']=$option['SignName'];
        }
        if (isset($option['TemplateCode'])){
            $query['TemplateCode']=$option['TemplateCode'];
        }
        if (isset($option['TemplateParam'])){
            $query['TemplateParam']=$option['TemplateParam'];
        }
        if (isset($option['OutId'])){
            $query['OutId']=$option['OutId'];
        }else{
            $query['OutId']=time().str_rand(6);
        }

        try {
            $result = AlibabaCloud::rpc()
                ->product('Dysmsapi')
                // ->scheme('https') // https | http
                ->version('2017-05-25')
                ->action('SendSms')
                ->method('POST')
                ->host('dysmsapi.aliyuncs.com')
                ->options([
                    'query' => $query,
                ])
                ->request();
            $r=$result->toArray();
            if ($r['Code']=='OK'){
                $r['OutId']=$query['OutId'];
                $ret['code']=1;
                $ret['data']=$r;
            }else{
                $ret['code']=0;
                $ret['msg']=$r['Message'];
            }
            return $ret;
        } catch (ClientException $e) {
            return ['code'=>0, 'msg'=>$e->getErrorMessage()];
        } catch (ServerException $e) {
            return ['code'=>0, 'msg'=>$e->getErrorMessage()];
        }
    }


    // 语音呼叫
    public function vms($option)
    {
        $action=$option['action'];
        unset($option['action']);

        if (!isset($option['OutId'])){
            $option['OutId']=time().str_rand(6);
        }

        try {
            $result = AlibabaCloud::rpc()
                ->product('Dyvmsapi')
                // ->scheme('https') // https | http
                ->version('2017-05-25')
                ->action($action)
                ->method('POST')
                ->host('dyvmsapi.aliyuncs.com')
                ->options([
                    'query' => $option,
                ])
                ->request();
            $r=$result->toArray();
            if ($r['Code']=='OK'){
                $r['OutId']=$option['OutId'];
                $ret['code']=1;
                $ret['data']=$r;
            }else{
                $ret['code']=0;
                $ret['msg']=$r['Message'];
            }
            return $ret;
        } catch (ClientException $e) {
            return ['code'=>0, 'msg'=>$e->getErrorMessage()];
        } catch (ServerException $e) {
            return ['code'=>0, 'msg'=>$e->getErrorMessage()];
        }
    }





}