<?php
namespace app\admin\model;

use think\facade\Db;
use think\Model;

class BindAdminRole extends Model
{
    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    public function addBind($admin_id,$role_ids)
    {
        $data=[];
        foreach ($role_ids as $role_id){
            $row['role_id']=$role_id;
            $row['admin_id']=$admin_id;
            $row['status']=1;
            $data[]=$row;
        }
        $this->insertAll($data);
    }

    public function updateBind($admin_id,$role_ids)
    {
        $data=[];
        $oldIds=[];
        $deleteIds=[];

        $existIds=$this->where('admin_id',$admin_id)->where('status',1)->column('role_id');
        if (!$existIds){
            $existIds=[];
        }
        foreach ($existIds as $ok=>$o){
            if (!in_array($o,$role_ids)){
                $deleteIds[]=$o;
            }
        }
        foreach ($role_ids as $nk=>$n){
            foreach ($existIds as $o){
                if ($n==$o){
                   $oldIds[]=$o;
                   unset($role_ids[$nk]);
                   break;
                }
            }
        }

        foreach ($role_ids as $role_id){
            $row['admin_id']=$admin_id;
            $row['role_id']=$role_id;
            $row['status']=1;
            $data[]=$row;
        }
        $this->insertAll($data);
        $this->where('admin_id',$admin_id)->where('status',1)->where('role_id','in',$deleteIds)->update(['status'=>0]);
    }

    public function deleteBindAdmin($admin_id)
    {
        $this->where('admin_id',$admin_id)->where('status',1)->update(['status'=>0]);
    }

    public function deleteBindRole($role_id)
    {
        $this->where('role_id',$role_id)->where('status',1)->update(['status'=>0]);
    }

    public function getBindRoleIds($admin_id)
    {
        $role_ids=$this->where('admin_id',$admin_id)->where('status',1)->column('role_id');
        return $role_ids;
    }

    public function getBindRoleNames($admin_id)
    {
        $role_ids=$this->where('admin_id',$admin_id)->where('status',1)->column('role_id');
        if (count($role_ids)>0){
            $role_names=Db::name('role')->where('id','in',$role_ids)->where('status',1)->column('name');
            $names=implode(',',$role_names);
        }else{
            $names='';
        }
        return $names;
    }

    public function getBindRoles($admin_id)
    {
        $admins_id=$this->where('admin_id',$admin_id)->where('status',1)->column('role_id');
        if ($admins_id){
            $roles=Db::name('role')->where('id','in',$admins_id)->where('status',1)->select()->toArray();
        }else{
            $roles=[];
        }
        return $roles;
    }



}