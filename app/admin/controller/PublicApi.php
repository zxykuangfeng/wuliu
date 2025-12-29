<?php
namespace app\admin\controller;

use app\admin\model\Dict;
use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\RbacAuth;
use think\facade\Db;
use think\facade\Request;
use app\admin\model\Site;

class PublicApi extends AdminBaseController
{
    /**
     * 遍历部门与人员，人员选择框会用到
     * @return \think\response\Json
     */
    public function getUserTreeGroupByDept()
    {
        $deptM=new \app\admin\model\Dept();
        $adminM=new \app\admin\model\Admin();
        $GLOBALS['getUserTreeGroupByDept']=['expanded'=>[]];

        function getTree($deptM,$adminM,$pid){
            $list=$deptM->where('pid',$pid)->where('status',1)->select()->toArray();
            foreach ($list as $k=>&$dept) {
                $dept['tree_id']='d'.$dept['id'];
                $dept['type']='dept';
                if ($pid==0){
                    $GLOBALS['getUserTreeGroupByDept']['expanded'][]=$dept['tree_id'];
                    $userList=$adminM->where('dept_id','in',[0,$dept['id']])->where('status',1)
                        ->field('id,nickname,dept_id,mobile,username,headimg,pid')
                        ->select()->toArray();
                }else{
                    $userList=$adminM->where('dept_id',$dept['id'])->where('status',1)
                        ->field('id,nickname,dept_id,mobile,username,headimg,pid')
                        ->select()->toArray();
                }
                foreach ($userList as &$user){
                    $user['tree_id']='u'.$user['id'];
                    $user['type']='user';
                    $user['name']=$user['nickname'];
                }
                $dept['children']=getTree($deptM,$adminM,$dept['id']);
                if (!$dept['children']){
                    $dept['children']=[];
                }
                $dept['children']=array_merge($dept['children'],$userList);
            }
            return $list;
        }

        $tree=getTree($deptM,$adminM,0);
        return successJson(['tree'=>$tree,'expanded'=>$GLOBALS['getUserTreeGroupByDept']['expanded']]);

    }



    /**
     * 部门树形列表
     * @return \think\response\Json
     */
    public function getDeptTree()
    {
        $deptM=new \app\admin\model\Dept();
        $GLOBALS['getDeptTree']=['expanded'=>[]];

        function getTree($deptM,$pid){
            $list=$deptM->where('pid',$pid)->where('status',1)->select()->toArray();
            foreach ($list as $k=>&$dept) {
                $dept['tree_id']='d'.$dept['id'];
                if ($pid==0){
                    $GLOBALS['getDeptTree']['expanded'][]=$dept['tree_id'];
                }
                $dept['type']='dept';
                $dept['children']=getTree($deptM,$dept['id']);
                if (!$dept['children']){
                    $dept['children']=[];
                }
            }
            return $list;
        }

        $tree=getTree($deptM,0);
        return successJson(['tree'=>$tree,'expanded'=>$GLOBALS['getDeptTree']['expanded']]);

    }


    /**
     * 数据字典，根据code值获取下级
     * @return \think\response\Json
     */
    public function dict_getChildrenByCode()
    {
        $list=Dict::getNextLevelItemsByCode(input('code/s'));
        return successJson($list);
    }


    /**
     * 获取表字段注释解析
     * @return \think\response\Json
     */
    public function getTableFieldsInfo()
    {
        $table=input('table','');
        if ($table===''){
            return errorJson('参数错误');
        }
        $table=AES_decrypt($table,KEY_TABLENAME);
        $filteFields=[];
        if (gv('site.id')>1){
            $filteFields=['site_id','pid','level','delete_time','sort'];
        }
        $data=parseTableFieldsCommont($table,$filteFields);
        return successJson($data['parsedInfo']);
    }

    public function getManagers()
    {
        $uid = gv('user.id');
        $where = [];
        $where[] = ['role_ids','=',3];
        if($uid != 1){
            $where[] = ['id','=',$uid];
        }
        $data = Db::name('admin')->field('id,nickname')->where($where)->whereNull('delete_time')->select()->toArray();

        return successJson('获取成功',$data);
    }

    public function getDepts()
    {
        $role = gv('user.role_ids');
        $role = $role[0];
        $where = [];
        if($role == 2){
            //部门
            $where[] = ['id','=',gv('user.dept_id')];
        }elseif($role == 3){
            //局领导
            $adminId = gv('user.id');
            $deptIds = Db::name('dept')->where('manager_id',$adminId)->column('id');
            $where[] = ['id','in',$deptIds];
        }
        $data = Db::name('dept')->field('id,name')->where('id','<>',1)->where($where)->order('sort','asc')->select()->toArray();

        return successJson('获取成功',$data);
    }

    public function getRegions()
    {
        $data = Db::name('region')->field('id,name')->where('status',1)->whereNull('delete_time')->select();

        return successJson('获取成功',$data);
    }

    public function getDict()
    {
        $code = input('code');
        $pid = Db::name('dict')->where('code',$code)->value('id');
        $res = Db::name('dict')->field('name,value')->where('pid',$pid)->select();

        return successJson('获取成功',$res);
    }
}
