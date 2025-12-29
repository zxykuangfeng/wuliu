<?php
/**
 * Created by Jamy
 * Date: 2025/11/10
 * Time: 14:23:26
 */

namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;
use app\admin\model\Info as InfoM;
use app\admin\service\Info as InfoS;

/**
 * 提示信息管理
 * Class Info
 * @package app\admin\controller
 */
class Info extends AdminBaseController
{

    public $M; // model
    public $S; // service

    protected function initialize()
    {
        parent::initialize();
        $this->model = new InfoM();
        $this->M = &$this->model;
        $this->service = new InfoS($this->app);
        $this->S = &$this->service;
    }


    /***************************** 提示信息管理 *****************************/

    /**
     * 获取提示信息信息
     * @return \think\response\Json
     */
    /*
    public function getInfo()
    {
        $result=$this->S->getInfo();
        return $result;
    }
    */


    /**
     * 获取提示信息列表
     * @return \think\response\Json
     */
    /*
    public function getList()
    {
        $params=[
            'search'=>input('search/a',[]),
            'pagination'=>input('pagination/a',[]),
            'returnTree'=>false
        ];
        $result=$this->M->getList($params);
        return $result;
    }
    */

    /**
     * 新增提示信息信息
     * @return \think\response\Json
     */
    /*
    public function addInfo()
    {
        $result=$this->M->addInfo();
        return $result;
    }
    */

    /**
     * 更新提示信息信息
     * @return \think\response\Json
     */
    /*
    public function updateInfo()
    {
        $result=$this->M->updateInfo();
        return $result;
    }
    */

    /**
     * 删除提示信息信息
     * @return \think\response\Json
     */
    /*
    public function deleteInfo()
    {
        $result=$this->M->deleteInfo();
        return $result;
    }
    */


    public function getXz()
    {
        $pid = Db::name('dict')->where('code','prompt_text_type')->value('id');
        $res = Db::name('dict')->where('pid',$pid)->column('value as id,name');

        return successJson('获取成功',$res);
    }


}
