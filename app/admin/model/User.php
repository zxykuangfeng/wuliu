<?php
namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class User extends Model
{

    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }


    public function getUserWxInfo($uid)
    {
        $WxUserInfo=new WxUserinfo();
        $info=$WxUserInfo->where(['uid'=>$uid])->find();
        return $info;
    }

    public function wxUserInfo()
    {
        return $this->hasOne(WxUserinfo::class, 'uid');
    }


    public function getList($page=0,$limit=10,$keyword='')
    {
        $where=[];
        if ($keyword!=''){
            $where[]=['u.name|w.openid|w.nickname','like','%'.$keyword.'%'];
        }

        if ($page){
            $list=$this->alias('u')->where($where)->page($page,$limit)->select()->toArray();
        }else{
            $list=$this->alias('u')->select()->toArray();
        }


//        foreach($list as $key => &$value){
//            $value['mobile'] = $value['mobile'] ? decData($value['mobile']) : '';
//            $value['idnum'] = $value['idnum'] ? decData($value['idnum']) : '';
//        }
        $count=$this->alias('u')->join('wx_userinfo w','w.uid=u.id')->where($where)->field('u.id')->count();
        $data['rows']=$list;
        $data['total']=$count;
        return $data;
    }





}
