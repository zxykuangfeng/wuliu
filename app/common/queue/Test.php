<?php
namespace app\common\queue;

use think\queue\Job;

class Test{

    /**
     * fire是默认任务，'app\common\Job\Test'
     * 指定任务：'app\common\Job\Test@func1'
     * 使用 "php think queue:listen" 执行消费端监听，可以热重载php文件，因为这个模式下是通过"proc_open('php think queue:work')"启用子进程执行队列任务
     * php think queue:listen --queue 队列名称 ，投递时没有指定队列名称则可以不指定--queue 队列名称
     * 必须捕捉异常，使用事务，规范操作，处理各种错误，防止运行一半停止了，尽量不要留下脏数据。
     * 参数  重试次数：--tries 10，超时：--timeout 300，内存：--memory 256
     * @param Job $job
     * @param $data
     */
    public function fire(Job $job, $data){
        try{
            // 执行具体的任务
            $str="队列 【{$job->getQueue()}】, id: ".$job->getJobId().", data: ".json_encode($data,JSON_UNESCAPED_UNICODE);
            echo $str." start \n";
            sleep(5);
            echo $str." done \n";

            // 如果任务执行成功后 记得删除任务，不然这个任务会重复执行，直到达到最大重试次数后失败后，执行failed方法
            $job->delete();

        }catch (\Exception $e){
            // 任务已经重试次数
            $attempts=$job->attempts();
            echo "已重试{$attempts}次\n";

            // 重新发布这个任务，这样是为了添加延迟不要立即重试，但依然会累加重试次数，达到最大重试次数后失败后，执行failed方法
            $job->release(10); //$delay为延迟时间
        }
    }


    public function func1(Job $job, $data)
    {
        try{
            $str="队列 【{$job->getQueue()}】, id: ".$job->getJobId().", data: ".json_encode($data,JSON_UNESCAPED_UNICODE);
            echo $str." start \n";
            sleep(5);
            echo $str." done \n";
            $job->delete();
        }catch (\Exception $e){
            var_dump($e->getMessage());
            $job->release(10);
        }
    }


    /**
     * 任务重试失败回调，$data里用户数据要记录下来，比如订单号
     * @param $data
     */
    public function failed($data){
        // 任务达到最大重试次数后，失败了
        echo "任务达到最大重试次数\n";
    }

}