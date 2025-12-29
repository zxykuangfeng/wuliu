<?php
/**
 * 当前应用下的通用函数
 */

function commonFunc(){

}


function workFlow($flow_num){
    $GLOBALS['flow']['helper']=1;
    $class=new \app\admin\controller\WorkFlow($GLOBALS['thisApp']);
    $GLOBALS['flow']['helper']=0;
    $class=$class->name($flow_num);
    return $class;
}