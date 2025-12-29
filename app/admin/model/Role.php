<?php
namespace app\admin\model;

use think\Model;
use think\facade\Db;
use think\model\concern\SoftDelete;

class Role extends BaseModel
{
    static $Bind;
    use SoftDelete;
    protected $deleteTime = 'delete_time';
    protected $globalScope = [];

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
        self::$Bind=new BindRoleRule();
    }


    /**
     * 旧版本，弃用
     */
    public function getTree($page=0,$limit=10,$keyword='')
    {
        if ($keyword!=''){
            $where[]=['name','like','%'.$keyword.'%'];
        }else{
            $where[]=['pid','=',0];
        }
        if ($page){
            $list=$this->where($where)->page($page,$limit)->select()->toArray();
        }else{
            $list=$this->where($where)->select()->toArray();
        }
        foreach ($list as &$child ){
            $child['children']=$this->getChildren($child['id']);
            $child['rule_ids']=implode(',',self::$Bind->getBindRuleIds($child['id']));
        }
        $count=$this->where($where)->count();
        $data['rows']=$list;
        $data['total']=$count;
        return $data;
    }


    public function getChildren($pid)
    {
        $children=$this->where('pid',$pid)->select()->toArray();
        foreach ($children as &$child) {
            $child['children'] = $this->getChildren($child['id']);
            $child['rule_ids']=implode(',',self::$Bind->getBindRuleIds($child['id']));
        }
        return $children;
    }


    public function getAdminCanUsedRolesId($admin_id)
    {
        $role_ids=Db::name('bind_admin_role')->where('admin_id',$admin_id)->where('status',1)->distinct('role_id')->column('role_id');
        $ids=$role_ids;
        foreach ($role_ids as $role_id){
            $down=$this->getDownRolesId($role_id);
            if ($down!=''){
                $down_arr=explode(',',$down);
                foreach ($down_arr as &$v){
                    $v=$v*1;
                }
                $ids=array_merge($ids,$down_arr);
                $ids=array_unique($ids);
            }
        }
        return $ids;
    }


    public function getDownRolesId($pid)
    {
        $ids = $this->getDownRolesId_recursion($pid);
        if (substr($ids,strlen($ids)-1,1)==','){
            $ids=substr($ids,0,strlen($ids)-1);
        }
        return $ids;
    }

    public function getDownRolesId_recursion($pid,$ids='')
    {
        $children=$this->where('pid',$pid)->select()->toArray();
        foreach ($children as &$child) {
            $ids.=$child['id'].',';
            $downIds=$this->getDownRolesId_recursion($child['id'],$ids);
            if ($downIds!=$ids){
                $ids=$downIds;
            }
        }
        return $ids;
    }

    public function hasRoles($role_ids=[],$uid=0,$hasAll=false)
    {
        if ($uid==0){
            $uid=gv('user.id');
        }
        $can_use_roles=$this->getAdminCanUsedRolesId($uid);
        $count=0;
        if (count($role_ids)){
            foreach ($role_ids as $role_id) {
                if (in_array($role_id,$can_use_roles)){
                    $count=$count+1;
                }
            }
        }

        if ($hasAll){
            if ($count==count($can_use_roles)){
                return true;
            }else{
                return false;
            }
        }else{
            if ($count>0){
                return true;
            }else{
                return false;
            }
        }
    }


}