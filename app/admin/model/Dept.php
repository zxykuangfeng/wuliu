<?php
/**
 * Created by Jamy
 * Date: 2022/02/08
 * Time: 16:14:08
 */

namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class Dept extends Model
{
    protected $name = 'dept';

    // 定义全局的查询范围
    protected $globalScope = ['SiteId'];
    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    /******************** 全局查询范围 ********************/
    
    public function scopeSiteId($query)
    {
        if ($GLOBALS['base']['site']['id']!=1){
            $query->where('site_id',$GLOBALS['base']['site']['id']);
        }
    }


    /******************** 模型关联 ********************/
    
    public function siteInfo()
    {
        return $this->belongsTo(Site::class,'site_id','id');
    }


    /******************** 方法 ********************/
    
    /********** 获取列表 **********/

    public function getList($search=[],$pagination=[],$returnTree=false)
    {
        // 分页初始化
        $page=0;
        $limit=10;
        if (is_array($pagination)){
            if (isset($pagination['page']) && $pagination['page']>0){
                $page=$pagination['page'];
                if (isset($pagination['limit']) && $pagination['limit']>0){
                    $limit=$pagination['limit'];
                }
            }
        }

        // 搜索条件初始化
        $where=[];
        if ($returnTree==true){
            $where[]=['a.pid','=',0];
        }
        if (is_array($search) && count($search)>0){
            if (isset($search['keyword']) && $search['keyword']!=''){
                $where[]=['a.name','like','%'.$search['keyword'].'%'];
            }
            if (isset($search['date']) && $search['date']!=''){
                $where[]=['a.create_time','between',[strtotime($search['date'][0]),strtotime($search['date'][1])+86400]];
            }
            if (isset($search['status']) && $search['status']!==''){
                $where[]=['a.status','=',$search['status']];
            }
        }

        // 查询数据
        if ($page>0){
            $list=$this->alias('a')->where($where)->page($page,$limit)->order('a.sort')->select();
        }else{
            $list=$this->alias('a')->where($where)->order('a.sort')->select();
        }
        $count=$this->alias('a')->where($where)->count();

        // 处理数据
        if (count($list)>0){
            $list=$this->dealList($list);

            // 树形列表
            if ($returnTree==true){
                foreach ($list as &$child ){
                    $child['children']=$this->getChildren($child['id']);
                }
            }
        }
        

        // 返回数据
        $data['rows']=$list;
        $data['total']=$count;
        return $data;
    }


    public function getChildren($pid)
    {
        $children=$this->where('pid',$pid)->order('sort')->select();
        $children=$this->dealList($children);
        foreach ($children as &$child) {
            $child['children'] = $this->getChildren($child['id']);
        }
        return $children->toArray();
    }


    /********** 获取单条 **********/
    public function getOne($whereOrId)
    {
        if (is_numeric($whereOrId)){
            $where=['id','=',$whereOrId];
        }
        $data=$this->where($where)->find();
        $data=$this->dealOne($data);
        return $data;
    }


    /********** 处理单条数据 **********/
    public function dealList($list)
    {
        if (count($list)>0){
            foreach ($list as &$child ){
                $child=$this->dealOne($child);
            }
        }
        return $list;
    }


    public function dealOne($data)
    {
        // $data->siteInfo;
        $manager_names=(new Admin())->where('id','in',explode(',',$data['manager_id']))->column('nickname');
        $data['manager_name']=implode(',',$manager_names);
        return $data;
    }



    /********** 批量操作 **********/

    // 不启用、禁用
    public function batchDisable($ids)
    {
        // 更新status=0
    }

    // 软删除
    public function batchDelete($ids)
    {
        
    }



    
}