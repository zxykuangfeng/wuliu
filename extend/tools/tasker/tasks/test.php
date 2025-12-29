<?php
namespace root\tasks;

use think\facade\Db;

class test extends base{

    public function run()
    {
        $this->main();
    }


    public function main()
    {
        $this->func1();
        $this->func2();
    }

    public function func1()
    {
        echo "func1\n";
    }

    public function func2()
    {
        echo "func2\n";
        for ($i=0;$i<=20;$i++){
            progressBar($i,20);
            usleep(100);
        }
        echo "done\n";
    }


}

