<?php
namespace app\common\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class RbacAuth extends BaseController
{

    /**
     * 验证权限
     * @param array $role_ids
     * @return array
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public static function verify(Array $role_ids){
        $roles=Db::name('role')->where('id','in',$role_ids)->where('status',1)->where('delete_time','null')->select();
        if (!$roles){
            return ['code'=>0,'msg'=>'未查到角色信息'];
        }
        $role_ids=[];
        foreach ($roles as $role) {
            $role_ids[]=$role['id'];
        }
        $where['module']=\think\facade\App::initialize()->http->getName();
        $where['controller']=request()->controller();
        $where['action']=request()->action();
        $where['status']=1;
        $where['delete_time']=null;
        $rules=Db::name('rule')->where($where)->select();
        // $rules_ids=Db::name('rule')->where($where)->column('id');
        $rules_ids=[];
        foreach ($rules as $rule) {
            $rules_ids[]=$rule['id'];
        }

        if (!$rules){
            // 判断是否为超级管理员
            foreach ($roles as $role) {
                if ($role['rule_ids']=='*' || $role['superadmin']==1){
                    // 这里仅限开发时使用，上线后最好注释掉。
                    return ['code'=>1,'msg'=>'超级管理员拥有所有权限','roles'=>$roles,'isSuperAdmin'=>1,'role_ids'=>$role_ids];
                }
            }
            return ['code'=>0,'msg'=>'无此权限规则'];
        }else{
            // 判断是否为超级管理员
            foreach ($roles as $role) {
                if ($role['rule_ids']=='*' || $role['superadmin']==1){
                    // 这里仅限开发时使用，上线后最好注释掉。
                    return ['code'=>1,'msg'=>'超级管理员拥有所有权限','roles'=>$roles,'isSuperAdmin'=>1,'role_ids'=>$role_ids];
                }
            }
            // 判断此规则是否需要验证
            foreach ($rules as $rule) {
                if ($rule['verify']==0){
                    return ['code'=>1,'msg'=>'无需验证','roles'=>$roles,'isSuperAdmin'=>0,'role_ids'=>$role_ids];
                }
            }
            // 验证角色是否有此规则权限
            $bind_role_ids=Db::name('bind_role_rule')->where('rule_id','in',$rules_ids)->where('status',1)->distinct('role_id')->column('role_id');
            foreach ($bind_role_ids as $bind_role_id) {
                if (in_array($bind_role_id,$role_ids)){
                    return ['code'=>1,'msg'=>'权限通过','roles'=>$roles,'isSuperAdmin'=>0,'role_ids'=>$role_ids];
                }
            }
            return ['code'=>0,'msg'=>'此角色无此权限'];
        }
    }

    /**
     * 获取操作名称列表，一般用于控制页面上的按钮
     * @param $role_ids
     * @return array
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public static function getActNameList($role_ids=[]){
        if (in_array(1,$role_ids)){
            $isSuperadmin=1;
        }else{
            $isSuperadmin=0;
        }
        if (count($role_ids)>0){
            $rule_ids=Db::name('bind_role_rule')->where('role_id','in',$role_ids)->distinct('rule_id')->where('status',1)->column('rule_id');
            if ($isSuperadmin==0){ // 不是超级管理员
                $where[]=['id','in',$rule_ids];
            }
            $where[]=['act_name','<>',''];
            $where[]=['status','=',1];
            $where[]=['delete_time','=',null];
            $actNameArr=Db::name('rule')->where($where)->column('act_name');
            return ['code'=>1,'data'=>$actNameArr];
        }else{
            return ['code'=>0,'msg'=>'传递的角色信息不正确','data'=>[]];
        }
    }

    /**
     * 获取权限的三级树形列表，一般用于权限配置页面以供方便管理
     * @param array $role_ids
     * @return array|bool
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public static function getRulesTree(Array $role_ids, $show = 2, $status=1)
    {
        $where[]=['delete_time','=',null];
        if ($status==1){
            $where[]=['status','=',1];
        }
        if (count($role_ids)>0){
            $roles=Db::name('role')->where('id','in',$role_ids)->where('status',1)->where('delete_time',null)->select();
            if (!$roles){
                return [];
            }
            $isSuperAdmin=0;
            foreach ($roles as $role) {
                if ($role['rule_ids']=='*' || $role['superadmin']==1){
                    $isSuperAdmin=1;
                    break;
                }
            }
            if ($isSuperAdmin==0){
                $rule_ids=Db::name('bind_role_rule')->where('role_id','in',$role_ids)->where('status',1)->distinct('rule_id')->column('rule_id');
                $where[]=['id','in',$rule_ids];
            }
        }
        if ($show!=2){
            $where[]=['show','=',$show];
        }
        $rules=Db::name('rule')->where('pid',0)->where($where)->order('sort')->select()->toArray();
        foreach ($rules as &$v){
            $children=Db::name('rule')->where('pid',$v['id'])->where($where)->order('sort')->select()->toArray();
            if ($children){
                foreach ($children as &$v2){
                    $children2=Db::name('rule')->where('pid',$v2['id'])->where($where)->order('sort')->select()->toArray();
                    if ($children2){
                        $v2['children']=$children2;
                        $v2['hasChildren']=true;
                    }else{
                        $v2['children']=[];
                        $v2['hasChildren']=false;
                    }
                }
                $v['children']=$children;
                $v['hasChildren']=true;
            }else{
                $v['children']=[];
                $v['hasChildren']=false;
            }
        }
        return $rules;
    }


    /**
     * 获取无限极树形列表，还未测试。
     * @param int $role_id
     * @param int $show
     * @param int $page
     * @param int $limit
     * @param string $keyword
     * @return array
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public function getTree($role_id = 0, $show = 2, $page=0, $limit=1, $keyword='')
    {
        if ($role_id!=0){
            $role=Db::name('role')->where('id',$role_id)->where('status',1)->find();
            if (!$role){
                return [];
            }
            if ($role['rule_ids']!='*'){
                $where[]=['id','in',explode(',',$role['rule_ids'])];
            }
        }
        if ($show!=2){
            $where[]=['show','=',$show];
        }

        $where[]=['status','=',1];
        if ($keyword!=''){
            $where[]=['name|act_name','like','%'.$keyword.'%'];
        }else{
            $where[]=['pid','=',0];
        }
        if ($page){
            $list=Db::name('rule')->where($where)->page($page,$limit)->select()->toArray();
        }else{
            $list=Db::name('rule')->where($where)->select()->toArray();
        }
        foreach ($list as &$child ){
            $child['children']=$this->getChildren($child['id']);
        }
        $count=Db::name('rule')->where($where)->count();
        $data['rows']=$list;
        $data['total']=$count;
        return $data;
    }



}
