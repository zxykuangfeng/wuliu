<?php
namespace app\test\controller;

use app\common\util\oneTimePassword\oneTimePasswordClient;
use app\common\util\oneTimePassword\OneTimePasswordServer;



class OneTimePassword extends TestBase
{

    public function api()
    {
        header('Content-Type: application/json');
        if (!isset($_POST['data']) || trim($_POST['data'])==''){
            echo json_encode(['code'=>0]);
            die;
        }

        $data=$_POST['data'];
        $server=new OneTimePasswordServer();
        $data=$server->parseClientData($data);

        if (!in_array($data['appName'],['taobao'])){
            echo json_encode(['code'=>0]);
            die;
        }

        $ret=$server->checkPassword($data['appName'],$data['userName'],$data['salt'],$data['oneTimePassword']);
        echo $ret;
    }


    public function test()
    {
        $client=new oneTimePasswordClient('http://jamyadmin.com/test/OneTimePassword/api');
        $ret=$client->check('taobao','admin','123456','92 80 5A F6');
        var_dump($ret);
    }


}
