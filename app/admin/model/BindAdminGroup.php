<?php
namespace app\admin\model;

use think\facade\Db;
use think\Model;

class BindAdminGroup extends Model
{

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    public function addBind($admin_id,$group_ids)
    {
        $data=[];
        foreach ($group_ids as $group_id){
            $row['group_id']=$group_id;
            $row['admin_id']=$admin_id;
            $row['status']=1;
            $data[]=$row;
        }
        $this->insertAll($data);
    }

    /**
     * 更新组成员
     * @param $group_ids
     * @param $admin_id
     */
    public function updateBind($group_id,$admin_ids)
    {
        $data=[];
        $oldIds=[];
        $deleteIds=[];
        $changedIds=[];

        $existIds=$this->where('group_id',$group_id)->where('status',1)->column('admin_id');
        if (!$existIds){
            $existIds=[];
        }
        foreach ($existIds as $ok=>$o){
            if (!in_array($o,$admin_ids)){
                $deleteIds[]=$o;
                $changedIds[]=$o;
            }
        }
        foreach ($admin_ids as $nk=>$n){
            foreach ($existIds as $o){
                if ($n==$o){
                    $oldIds[]=$o;
                    unset($admin_ids[$nk]);
                    break;
                }
            }
        }

        foreach ($admin_ids as $admin_id){
            $changedIds[]=$admin_id;
            $row['admin_id']=$admin_id;
            $row['group_id']=$group_id;
            $row['status']=1;
            $row['create_time']=time();
            $data[]=$row;
        }
        $this->insertAll($data);
        $this->where('group_id',$group_id)->where('status',1)->where('admin_id','in',$deleteIds)->update(['status'=>0,'update_time'=>time()]);

        // 更新用户表里的group_ids
        foreach ($changedIds as $uid){
            $gids=$this->getBindGroupIds($uid);
            if (is_array($gids) && count($gids)>0){
                $group_ids=implode(',',$gids);
            }else{
                $group_ids='';
            }
            Db::name('admin')->where('id',$uid)->update(['group_ids'=>$group_ids]);
        }

    }

    public function deleteBindAdmin($admin_id)
    {
        $this->where('admin_id',$admin_id)->where('status',1)->update(['status'=>0,'update_time'=>time()]);
        // 更新用户表里的group_ids
        $gids=$this->getBindGroupIds($admin_id);
        if (is_array($gids) && count($gids)>0){
            $group_ids=implode(',',$gids);
        }else{
            $group_ids='';
        }
        Db::name('admin')->where('id',$admin_id)->update(['group_ids'=>$group_ids]);
    }

    public function deleteBindGroup($group_id)
    {
        $uids=$this->where('group_id',$group_id)->where('status',1)->column('admin_id');
        $this->where('group_id',$group_id)->where('status',1)->update(['status'=>0,'update_time'=>time()]);
        // 更新用户表里的group_ids
        foreach ($uids as $uid){
            $gids=$this->getBindGroupIds($uid);
            if (is_array($gids) && count($gids)>0){
                $group_ids=implode(',',$gids);
            }else{
                $group_ids='';
            }
            Db::name('admin')->where('id',$uid)->update(['group_ids'=>$group_ids]);
        }
    }

    public function getBindGroupIds($admin_id)
    {
        $group_ids=$this->where('admin_id',$admin_id)->where('status',1)->column('group_id');
        return $group_ids;
    }

    public function getBindGroupNames($admin_id)
    {
        $group_ids=$this->where('admin_id',$admin_id)->where('status',1)->column('group_id');
        if (count($group_ids)>0){
            $group_names=Db::name('group')->where('id','in',$group_ids)->where('status',1)->column('name');
            $names=implode(',',$group_names);
        }else{
            $names='';
        }
        return $names;
    }

    public function getBindGroups($admin_id)
    {
        $admins_id=$this->where('admin_id',$admin_id)->where('status',1)->column('group_id');
        if ($admins_id){
            $groups=Db::name('group')->where('id','in',$admins_id)->where('status',1)->select()->toArray();
        }else{
            $groups=[];
        }
        return $groups;
    }

    public function getBindUserIds($group_id)
    {
        $admin_ids=$this->where('group_id',$group_id)->where('status',1)->column('admin_id');
        return $admin_ids;
    }

    public function getBindUsers($group_id)
    {
        $ids=$this->getBindUserIds($group_id);
        $users=(new Admin())->where('id','in',$ids)->field('id,username,nickname,mobile,headimg')->select();
        return $users;
    }

    public function getNotBindUserIds($group_id)
    {
        $ids=$this->getBindUserIds($group_id);
        $admin_ids=(new Admin())->where('id','not in',$ids)->column('id');
        return $admin_ids;
    }

    public function getNotBindUsers($group_id)
    {
        $ids=$this->getBindUserIds($group_id);
        $users=(new Admin())->where('id','not in',$ids)->field('id,username,nickname,mobile,headimg')->select();
        return $users;
    }




}