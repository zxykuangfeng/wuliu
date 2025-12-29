<?php
namespace app\admin\flow\userClass;

/**
 * 用于自定义函数条件判断 或者 业务流程内用到的方法
 */
class FlowDemo{

    /**
     * 用于流程条件判断
     * 类名和方法名可以自己定义，必须接收 lineData 参数，必须返回布尔值
     * @param $lineData
     * @return true
     */
    public function judge($lineData)
    {
        return true;
    }


    /**
     * 流程操作成功后的回调
     * @param $bill
     * @param $act
     * @param $actOption
     * @return void
     */
    public function flow_act_do_callback($bill,$act,$actOption)
    {
        // 不要输出内容，会导致请求返回数据格式不对
    }
    
    
}