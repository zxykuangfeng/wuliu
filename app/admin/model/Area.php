<?php
namespace app\admin\model;

use think\Model;

class Area extends Model
{
    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }


    public function getTree($page=0,$limit=10,$keyword='')
    {
        $where[]=['status','=',1];
        if ($keyword!=''){
            $where[]=['name|code','like','%'.$keyword.'%'];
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
        }
        return $children;
    }


    /****************************** 静态方法 ******************************/


    
    
}