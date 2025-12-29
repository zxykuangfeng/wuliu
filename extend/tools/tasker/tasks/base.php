<?php
namespace root\tasks;

use think\facade\Db;

class base{

    public function __construct()
    {
        $this->initDbConfig();
    }

    protected function initDbConfig(){
        $dbConfig=require('./config/database.php');
        Db::setConfig($dbConfig);
    }

    protected static function checkStatus($className){
        $list=require('./config/status.php');
        if (isset($list[$className])){
            $status=$list[$className]?true:false;
            if ($status==false){
                die;
            }
        }
    }

}