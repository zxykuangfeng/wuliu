<?php
declare (strict_types = 1);

namespace app\command;

use app\test\controller\Test;
use think\console\Command;
use think\console\Input;
use think\console\input\Argument;
use think\console\input\Option;
use think\console\Output;
use think\facade\Db;

class Tasks extends Command
{
    public $output;

    protected function configure()
    {
        // 指令配置
        $this->setName('count')
            ->setDescription('the count command');
    }

    protected function execute(Input $input, Output $output)
    {
        // 指令输出
        $this->output=$output;
        while (1){
            $this->main();
            sleep(5);
        }
    }

    public function main()
    {
        $this->task1();
        $this->task2();
    }


    public function task1()
    {
        $c=new \app\test\controller\Test($this->app);
        $c->test();
    }

    public function task2()
    {

    }



    
    
}
