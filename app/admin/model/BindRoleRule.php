<?php
namespace app\admin\model;

use think\facade\Db;
use think\Model;

class BindRoleRule extends Model
{
    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    public function addBind($role_id,$rule_ids)
    {
        $data=[];
        foreach ($rule_ids as $rule_id){
            $row['role_id']=$role_id;
            $row['rule_id']=$rule_id;
            $row['status']=1;
            $data[]=$row;
        }
        $this->insertAll($data);
    }

    public function updateBind($role_id,$rule_ids)
    {
        $data=[];
        $oldIds=[];
        $deleteIds=[];
        $existIds=$this->where('role_id',$role_id)->where('status',1)->column('rule_id');
        if (!$existIds){
            $existIds=[];
        }
        foreach ($existIds as $ok=>$o){
            if (!in_array($o,$rule_ids)){
                $deleteIds[]=$o;
            }
        }
        foreach ($rule_ids as $nk=>$n){
            foreach ($existIds as $o){
                if ($n==$o){
                   $oldIds[]=$o;
                   unset($rule_ids[$nk]);
                   break;
                }
            }
        }

        foreach ($rule_ids as $rule_id){
            $row['role_id']=$role_id;
            $row['rule_id']=$rule_id;
            $row['status']=1;
            $data[]=$row;
        }
        $this->insertAll($data);
        $this->where('role_id',$role_id)->where('status',1)->where('rule_id','in',$deleteIds)->update(['status'=>0]);
    }

    public function deleteBindRole($role_id)
    {
        $this->where('role_id',$role_id)->where('status',1)->update(['status'=>0]);
    }

    public function deleteBindRule($rule_id)
    {
        $this->where('rule_id',$rule_id)->where('status',1)->update(['status'=>0]);
    }

    public function getBindRuleIds($role_id)
    {
        $rule_ids=$this->where('role_id',$role_id)->where('status',1)->column('rule_id');
        return $rule_ids;
    }

    public function getBindRules($role_id)
    {
        $rule_ids=$this->where('role_id',$role_id)->where('status',1)->column('rule_id');
        if ($rule_ids){
            $rules=Db::name('rule')->where('id','in',$rule_ids)->where('status',1)->select()->toArray();
        }else{
            $rules=[];
        }
        return $rules;
    }



}