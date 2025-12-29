<?php
namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class Dict extends Model
{
    use SoftDelete;
    protected $deleteTime = 'delete_time';


    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }


    public function getTree($page=0,$limit=10,$keyword='')
    {
        if ($keyword!=''){
            $where[]=['name|code|value','like','%'.$keyword.'%'];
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

    public static function getValueByCode($code){
        $value=self::where('code',$code)->value('value');
        $value=($value!==null)?$value:'';
        return $value;
    }

    public static function getNextLevelValuesByCode($code){
        $parent_id=self::where('code',$code)->value('id');
        $valueArr=self::where('pid',$parent_id)->where('status',1)->column('value');
        if (!is_array($valueArr)){
            $valueArr=[];
        }
        return $valueArr;
    }

    public static function getNextLevelItemsByCode($code,$pid=''){
        if ($pid===''){
            $where=[];
        }else{
            $where['pid']=$pid;
        }
        $parent_id=self::where('code',$code)->where($where)->value('id');
        $itemArr=self::where('pid',$parent_id)->where('status',1)->order('sort')->select()->toArray();
        if (!is_array($itemArr)){
            $itemArr=[];
        }
        return $itemArr;
    }

    public static function getNameByValueAndParentCode($code,$value){
        $parent_id=self::where('code',$code)->value('id');
        $name=self::where('pid',$parent_id)->where('value',$value)->value('name');
        $name=$name?$name:'';
        return $name;
    }

    public static function getValueByNameAndParentCode($code,$name){
        $parent_id=self::where('code',$code)->value('id');
        $value=self::where('pid',$parent_id)->where('name',$name)->value('value');
        $value=($value!==null)?$value:'';
        return $value;
    }


    
}