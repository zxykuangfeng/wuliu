<?php
namespace app\index\controller;

use app\BaseController;
use think\facade\Db;

/**
 * 这个文件目前只供参考，使用需要进行命名空间等修改
 * Class WapBase
 * @package app\controller
 */
class IndexBase extends BaseController
{
    public $base=['site'=>['id'=>1],'token'=>['data'=>[]],'roles'=>[],'user'=>[]];

    protected function initialize()
    {
        parent::initialize();
        $this->checkSite();
        $GLOBALS['base']=$this->base;
    }


    public function checkSite()
    {
        $where=[];
        if (isset($_SERVER['HTTP_SITEID']) && isset($_SERVER['HTTP_SITESECRET'])){
            $where['id']=$_SERVER['HTTP_SITEID'];
            $where['siteSecret']=$_SERVER['HTTP_SITESECRET'];
        }

        $siteInfo=Db::name('site')->where($where)->find();
        if (!$siteInfo){
            errorJson('站点信息不存在或已关闭')->send();
            exit;
        }
        $this->base['site']=$siteInfo;

    }


}
