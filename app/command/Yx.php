<?php
declare (strict_types = 1);

namespace app\command;

use think\console\Command;
use think\console\Input;
use think\console\input\Argument;
use think\console\input\Option;
use think\console\Output;
use Workerman\Connection\TcpConnection;
use Workerman\Worker;

/**
 *
 * 互动游戏 测试
 *
 * 这里使用命令行类自定义workerman指令
 * 也可以使用自定义类作为Worker服务入口文件类，继承think\worker\Server，然后在worker_server.php中注册它，使用 php think worker:server 一键启动。
 * Class Workerman
 * @package app\command
 */
class Yx extends Command
{
    public $output;
    public $game;

    protected function configure()
    {
        // 指令配置
        $this->setName('yx')
            ->addArgument('action', Argument::OPTIONAL, "start|stop|restart|reload|status|connections", 'start')
            ->addOption('mode', 'm', Option::VALUE_OPTIONAL, 'Run the workerman server in daemon mode.')
            ->setDescription('the workerman command');
    }

    protected function execute(Input $input, Output $output)
    {
        // 指令输出
        $this->output=$output;
        // $output->writeln("自定义命令'workerman'开始执行");

        $action = $input->getArgument('action');
        $mode = $input->getOption('mode');

        // 重新构造命令行参数,以便兼容workerman的命令
        global $argv;

        $argv = [];

        array_unshift($argv, 'think', $action);
        if ($mode == 'd') {
            $argv[] = '-d';
        } else if ($mode == 'g') {
            $argv[] = '-g';
        }

        $this->game=new Game();
        $this->main();
    }


    public function main()
    {
        $this->ws_server();
        // $this->multi_servers_in_windowsOS();
    }


    public function ws_server()
    {
        $ws_worker = new Worker('websocket://127.0.0.1:3260');
        $this->game->worker=&$ws_worker; // 用不用&应该是一样的效果，worker中的属性好像就是指针引用的，可以全局调用。
        $ws_worker->count = 4;

        // 也可以用数组方式指定回调函数 $ws_worker->onWorkerStart=[$this,'ws_server_onWorkerStart'];
        $ws_worker->onWorkerStart = function(Worker $worker)
        {
            echo "Worker starting...\n";
        };

        $ws_worker->onConnect=function (TcpConnection $con){

            $con->send('connect success');

        };

        // 断开事件也要处理，玩家掉线

        $ws_worker->onMessage=function (TcpConnection $con, $message){
            $message=$this->parseMessage($message);
            switch ($message['actionType']){
                case 'data':
                    $ret=$this->onMessage_deal_data($con,$message);
                    break;
                case 'heartbeat':
                    $ret='pong';
                    break;
                default:
                    $ret='';
                    break;
            }
            $data=[
                'actionType'=>$message['actionType'],
                'dataType'=>ucwords(gettype($ret)),
                'data'=>$ret
            ];
            $con->send(json_encode($data,JSON_UNESCAPED_UNICODE));
        };

        Worker::runAll();
    }


    /****************************** 解析报文 ******************************/

    public function parseMessage($message)
    {
        // {dataType:'object',data:data,actionType:actionType}
        $message=json_decode($message,true);
        return $message;
    }


    /****************************** 处理业务 ******************************/

    public function onMessage_deal_data($con,$message)
    {
        if (!isset($message['data']['action'])){
            return '未知的操作命令';
        }
        if (!isset($message['data']['data'])){
            $message['data']['data']=[];
        }
        $action=$message['data']['action'];

        if (method_exists($this->game,$action)){
            try{
                $ret=$this->game->$action($con,$message['data']);
            }catch (\Exception $e){
                echo $e->getMessage()."\n";
                return 'error';
            }
            $retData=[
                'action'=>$action,
                'data'=>$ret!=null?$ret:''
            ];
        }else{
            return '未知的操作命令2';
        }

        return $retData;


    }

    /****************************** 业务类 ******************************/
    

}


class Game{
    public $worker;
    public $users;

    public function sendToAll($action,$data)
    {
        $message=$this->makeMsg('mass',$action,$data);
        foreach($this->worker->connections as $connection) {
            $connection->send($message);
        }
    }

    public function makeMsg($actionType,$action,$data)
    {
        $retData=[
            'action'=>$action,
            'data'=>$data!=null?$data:''
        ];
        $ret=[
            'actionType'=>$actionType,
            'dataType'=>ucwords(gettype($retData)),
            'data'=>$retData
        ];
        return json_encode($ret,JSON_UNESCAPED_UNICODE);
    }


    public function join($con,$messageData)
    {
        $data=$messageData['data'];
        $uid=$data['name'].'u'.rand(1000,9999);
        $user=[
            'uid'=>$uid,
            'score'=>0
        ];
        if (!isset($this->users[$uid])){
            $this->users[$uid]=$user;
        }
        // var_dump($this->users);

        $this->sendToAll('joinNew',$user);

        return $user; // 还需要返回所有玩家列表
    }


    public function move($con,$messageData)
    {
        $data=$messageData['data'];
        $this->sendToAll('move',['uid'=>$data['uid'],'direction'=>$data['direction']]);
    }
    
    
}
