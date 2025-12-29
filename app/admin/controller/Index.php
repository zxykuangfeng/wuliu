<?php
namespace app\admin\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\RbacAuth;
use think\facade\Db;
use think\facade\Request;
use app\admin\model\Site;

class Index extends AdminBaseController
{

    public function index()
    {
        $r=workFlow('FlowDemo')->getFlowStatus(26);
        return view();
    }


    public function getMenu($returnArr=0)
    {
        $site_id=$this->base['site']['id'];
        $role_ids=$this->base['user']['role_ids'];
        $actNameList=RbacAuth::getActNameList($role_ids, $this->base['roles']);
        $actNameArr_str=implode(',',$actNameList['data']);
        $data['actNames']=$actNameArr_str;
        $data['rules']=RbacAuth::getRulesTree($role_ids,1);
        if ($site_id){
            $data['siteInfo']=Site::where('id', $site_id)->field('id,name,protocol_api,domain_api,title,keyword,logo,copyright,description')->find();
        }
        if ($returnArr==1){
            return $data;
        }else{
            return successJson('获取成功', $data);
        }

    }



}
