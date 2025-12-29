<?php
namespace app\wx\controller;

use app\BaseController;
use think\facade\Request;
use app\wx\controller\WxBase;
use app\common\controller\Weixin;
use WeChat\User;

class Index extends WxBase
{
    public function test()
    {
        return successJson('ok',['openid'=>$this->openid]);
    }

    public function getUsers()
    {
        $config=(new Weixin())->config;
        var_dump($config);
        $wx=new User($config);
        $list=$wx->getUserList();
        var_dump($list);
    }

    public function getToken()
    {
        $token=(new Weixin())->getToken();
        var_dump($token);
    }

    public function sendMsg()
    {
        $url='http://autodev.openspeech.cn/csp/api/v2.1/weather?openId=aiuicus&clientType=android&sign=android&city=%E7%9B%90%E5%9F%8E&needMoreData=true&pageNo=1&pageSize=7';
        $json=file_get_contents($url);
        $info=json_decode($json,true);

        $nextYear=date('Y')*1+1;
        $nextBirth=strtotime(date("$nextYear-05-23"));
        $long=($nextBirth-time())/60/60/24;

        (new Weixin())->send_template_messages([
            'touser'=>'oe7hB5384GvFValZls4dz53arrP8',
            'template_id'=>'0Q6w2eQtJBHPbsJ5e-tH60QWAyeCgDw6wXTOH1jzVLs',
            'topcolor'=>'#FF0000',
            'data'=>[
                'date'=>[
                    'value'=>date('Y-m-d',strtotime("+1 day",time())),
                    'color'=>'#5f5afa'
                ],
                'city'=>[
                    'value'=>'盐城',
                    'color'=>'#cc438c'
                ],
                'tianqi'=>[
                    'value'=>$info['data']['list'][1]['weather'],
                    'color'=>'#3c8014'
                ],
                'wendu'=>[
                    'value'=>$info['data']['list'][1]['low'].'℃ ~ '.$info['data']['list'][1]['high'].'℃',
                    'color'=>'#4dbbfa'
                ],
                'shengri'=>[
                    'value'=>round($long,0),
                    'color'=>'#fa7a11'
                ],
            ]
        ]);
    }

    public function sendText()
    {
        (new Weixin())->send_text_msg('oe7hB5384GvFValZls4dz53arrP8','测试呀');
    }


}
