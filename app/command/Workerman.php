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
 * 这里使用命令行类自定义workerman指令
 * 也可以使用自定义类作为Worker服务入口文件类，继承think\worker\Server，然后在worker_server.php中注册它，使用 php think worker:server 一键启动。
 * Class Workerman
 * @package app\command
 */
class Workerman extends Command
{
    public $output;

    protected function configure()
    {
        // 指令配置
        $this->setName('workerman')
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

        $this->main();
    }


    public function main()
    {
        $this->ws_server();
        // $this->multi_servers_in_windowsOS();
    }


    public function ws_server()
    {
        $ws_worker = new Worker('websocket://127.0.0.1:6286');
        $ws_worker->count = 4;

        // 也可以用数组方式指定回调函数 $ws_worker->onWorkerStart=[$this,'ws_server_onWorkerStart'];
        $ws_worker->onWorkerStart = function(Worker $worker)
        {
            echo "Worker starting...\n";
        };

        $ws_worker->onConnect=function (TcpConnection $con){

            $con->onMessage = function(TcpConnection $con2, $data)
            {
                // dump($data);
                $con2->send('receive success');
            };

        };

        Worker::runAll();
    }


    public function multi_servers_in_windowsOS()
    {
        $http_worker = new Worker("http://0.0.0.0:2345");
        $http_worker->onMessage = function(TcpConnection $connection, $data)
        {
            $connection->send('hello http');
            $connection->close();
        };

        // 在windows下这样直接定义另外一个Worker是无法正常全部启动的
        $ws_worker = new Worker('websocket://0.0.0.0:4567');
        $ws_worker->onMessage = function(TcpConnection $connection, $data)
        {
            $connection->send('hello websocket');
        };

        // 在事件中定义另一个Worker，然后监听，这样可以变相实现启动多个Worker
        $http_worker->onWorkerStart=function ($con){
            $ws_worker = new Worker('websocket://0.0.0.0:4567');
            $ws_worker->onMessage = function(TcpConnection $connection, $data)
            {
                $connection->send('hello websocket');
            };
            $ws_worker->listen();
        };

        Worker::runAll();
    }



    public function ws_server_onWorkerStart()
    {
        echo "Worker starting...\n";
    }
    
    
}
