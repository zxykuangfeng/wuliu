<?php
/**
 * Created by Jamy
 * Date: 2022/03/03
 * Time: 22:10:10
 */

namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class BaseModel extends Model
{
    // protected $name = 'base';
    protected $alias='';

    // 定义全局的查询范围
    protected $globalScope = ['SiteId'];
    use SoftDelete;
    protected $deleteTime = 'delete_time';
    public $pk = 'id';

    // 脱敏设置，注意，加密后的数据会比明文长，字段长度需要宽松些
    protected $sensitiveKey='cqmygyjhcfzx'; // 秘钥
    protected $sensitiveFields=[]; // 需要脱敏加密的字段
    protected $sensitiveAutoDecrypt=true; // 自动解密
    protected $sensitiveMosaicFields=['idnum','tel','address','mobile','phone']; // 输出时打码的字段
    
    protected $tempStore=[];

    /**************************************** 拓展属性 ****************************************/

    public function getAlias()
    {
        return $this->alias?:$this->getName();
    }

    public function setAlias($alias)
    {
        return $this->alias=$alias;
    }

    /**************************************** 初始化 ****************************************/

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    /**************************************** 全局查询范围 ****************************************/

    public function scopeSiteId($query)
    {
        if (!isset($GLOBALS['base']['site']['id'])){
            return;
        }
        if ($GLOBALS['base']['site']['id']!=1){
            $query->where('site_id',$GLOBALS['base']['site']['id']);
        }
    }


    /**************************************** 模型关联 ****************************************/

    public function siteInfo()
    {
        return $this->belongsTo(Site::class,'site_id','id');
    }

    public function imgInfo()
    {
        return $this->belongsTo(UploadFile::class,'img_id','id');
    }

    /**************************************** CURD 方法 ****************************************/

    /********** 获取单条 getInfo **********/
    public function getInfo($whereOrId)
    {
        if (is_numeric($whereOrId)){
            $where[]=[$this->pk,'=',$whereOrId];
        }else{
            $where=$whereOrId;
        }
        $data=$this->where($where)->find();
        $data=$this->dealList_dealOne($data);
        $data=$data->toArray();
        // 脱敏 解密
        $data=$this->dealSensitiveFields($data,2);

        return $data;
    }

    /********** 获取列表 getList **********/
    public function getList($params=[])
    {
        $this->tempStore['getList']=['params'=>[]];
        $alias=$this->getAlias();

        if ($params===[]){
            $params=['where'=>[],'pagination'=>[],'returnTree'=>false,'order'=>"{$alias}.".$this->pk.' desc'];
        }
        $where=isset($params['where'])?$params['where']:[];
        $pagination=isset($params['pagination'])?$params['pagination']:[];
        $returnTree=isset($params['returnTree'])?$params['returnTree']:false;
        $lazyLoadTree=isset($params['lazyLoadTree'])?$params['lazyLoadTree']:false;
        $order=isset($params['order'])?$params['order']:"{$alias}.".$this->pk.' desc';
        $fields=isset($params['fields'])?$params['fields']:"";
        $withJoin=isset($params['withJoin'])?$params['withJoin']:[[],''];
        if (!is_array($withJoin) || !isset($withJoin[0]) || !is_array($withJoin[0])){
            throw new \Exception('withJoin参数格式错误');
        }else{
            if (!isset($withJoin[1])){$withJoin[]='';}
        }
        $with=isset($params['with'])?$params['with']:[];
        if (!is_array($with)){
            throw new \Exception('with参数格式错误');
        }

        // 看看上面的各种变量能不能直接用$params，不要拆开

        $this->tempStore['getList']['params']['lazyLoadTree']=$lazyLoadTree;
        $this->tempStore['getList']['params']['order']=$order;
        if ($returnTree==true){
            if (hasFieldInWhereArr($where,"{$alias}.pid")==false){
                $where[]=["{$alias}.pid",'=',0];
                if (count($where)>1){
                    // (其实前端树形表格搜索时是没用树形展示的，直接列表列出来所有附和条件的，这里是另一种思路记录而已)
                    //树形表格搜索时只要有where条件就取消pid=0的条件，这种做法思考不是很全面，暂时先这样。
                    $where=deleteFromWhereArr($where,"{$alias}.pid");
                }
            }else{
                // 懒加载根据pid获取下级
            }
        }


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

        // 查询数据
        if ($page>0){
            $list=$this->alias($alias)->withJoin($withJoin[0],$withJoin[1])->with($with)->where($where)->page($page,$limit)->order($order)->field($fields)->select();
        }else{
            $list=$this->alias($alias)->withJoin($withJoin[0],$withJoin[1])->where($where)->order($order)->field($fields)->select();
        }
        $count=$this->alias($alias)->withJoin($withJoin[0],$withJoin[1])->where($where)->field($fields)->count();

        // 处理数据
        if (count($list)>0){
            $list=$this->dealList($list);

            // 树形列表
            if ($returnTree==true && $lazyLoadTree==false){
                foreach ($list as &$child ){
                    $child['children']=$this->getChildren($child[$this->pk]);
                }
            }
        }

        // 返回数据
        $data['rows']=$list->toArray();
        $data['total']=$count;
        return $data;
    }

    // 获取子级
    public function getChildren($pid)
    {
        $alias=$this->getAlias();
        $children=$this->alias($alias)->where('pid',$pid)->order($this->tempStore['getList']['params']['order'])->select();
        $children=$this->dealList($children);
        foreach ($children as &$child) {
            $child['children'] = $this->getChildren($child[$this->pk]);
        }
        return $children->toArray(); // 不转为数组的话在转json时可能会被转为json字符串而不是json对象
    }

    // 处理列表数据
    public function dealList($list)
    {
        if (count($list)>0){
            foreach ($list as &$child ){
                $child=$this->dealList_dealOne_lazyLoadTree($child);
                // 脱敏 解密
                $child=$this->dealSensitiveFields($child,2);
                $child=$this->dealList_dealOne($child);
            }
        }
        return $list;
    }

    public function dealList_dealOne_lazyLoadTree($data)
    {
        if ($this->tempStore['getList']['params']['lazyLoadTree']==true){
            $children=$this->where('pid',$data['id'])->field('id')->find();
            if ($children){
                $data['hasChildren']=true;
            }
        }
        return $data;
    }

    // 处理单条数据，子类可覆写
    public function dealList_dealOne($data)
    {
        // $data->siteInfo;
        return $data;
    }

    /********** 新增信息 addInfo **********/

    public function addInfo(Array $data)
    {
        try{
            // 脱敏 加密
            $data=$this->dealSensitiveFields($data,1);

            $m=$this::create($data);
            $pk=$this->pk;
            $ret=['code'=>1,'msg'=>'保存成功','primaryKey'=>$pk,'pk'=>$m->$pk,'model'=>$m];
            return $ret;
        }catch (\Exception $e){
            return ['code'=>0,'msg'=>$e->getMessage()];
        }
    }


    /********** 更新信息 updateInfo **********/

    public function updateInfo(Array $data,Array $readonlyFields=[])
    {
        try{
            if (isset($data[$this->pk])){
                $id=$data[$this->pk];
            }else{
                throw new \Exception('缺失主键参数');
            }

            $this->updateInfo_before($data);

            // 保存时过滤掉指定字段
            if ($readonlyFields===[]){
                $readonlyFields=['create_time'];
            }else{
                $readonlyFields=array_merge(['create_time'],$readonlyFields);
            }

            // 脱敏 加密
            $data=$this->dealSensitiveFields($data,1);

            $r=$this::where($this->pk,$id)->find()->readonly($readonlyFields)->save($data);
            if ($r){
                $ret=['code'=>1,'msg'=>'保存成功'];
            }else{
                $ret=['code'=>0,'msg'=>'保存失败'];
            }
            return $ret;
        }catch (\Exception $e){
            return ['code'=>0,'msg'=>$e->getMessage()];
        }
    }


    public function updateInfo_before($data)
    {

    }

    /********** 删除信息 deleteInfo **********/
    public function deleteInfo($whereOrId)
    {
        if (is_numeric($whereOrId)){
            $where[]=[$this->pk,'=',$whereOrId];
        }else{
            $where=$whereOrId;
        }
        $data=$this->where($where)->find();
        $this->deleteInfo_before($data);
        $r=$this->where($where)->find()->delete();
        return $r;
    }


    public function deleteInfo_before($data)
    {
        $child=$this->where('pid',$data[$this->pk])->where('status',1)->find();
        if ($child){
            throw new \Exception('此记录存在子级记录，无法直接删除');
        }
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
        $this::startTrans();
        try{
            foreach ($ids as $id) {
                $this->where($this->pk,$id)->find()->delete();
            }
            $this::commit();
            return true;
        }catch (\Exception $e){
            $this::rollback();
            return false;
        }
    }



    /**************************************** 脱敏 ****************************************/

    /**
     * 数据脱敏，直接调用这个方法进行多项处理
     * @param $data
     * @param int $type
     * @return mixed
     * @throws \Exception
     */
    private function dealSensitiveFields($data,$type=1){
        if ($type==1){
            $data=$this->sensitiveFields_encrypt($data);
        }
        if ($type==2){
            $data=$this->sensitiveFields_decrypt($data);
            $data=$this->sensitiveMosaicFields_deal($data);
        }
        return $data;
    }


    /**
     * 敏感字段加密
     * @param $data
     * @param array $sensitiveFields
     * @return mixed
     * @throws \Exception
     */
    private function sensitiveFields_encrypt($data,$sensitiveFields=[])
    {
        $sensitiveKey=$this->sensitiveKey;
        if ($sensitiveKey==''){$sensitiveKey='cqmygyjhcfzx';}
        $fields=($sensitiveFields==[])?$this->sensitiveFields:$sensitiveFields;
        if (is_array($fields) && count($fields)>0){
            $data=array_fields_AES_encrypt($data,$fields,$sensitiveKey);
        }
        return $data;
    }

    /**
     * 敏感字段解密
     * @param $data
     * @param array $sensitiveFields
     * @return mixed
     * @throws \Exception
     */
    private function sensitiveFields_decrypt($data,$sensitiveFields=[])
    {
        if ($this->sensitiveAutoDecrypt){
            $sensitiveKey=$this->sensitiveKey;
            if ($sensitiveKey==''){$sensitiveKey='cqmygyjhcfzx';}
            $fields=($sensitiveFields==[])?$this->sensitiveFields:$sensitiveFields;
            if (is_array($fields) && count($fields)>0){
                $data=array_fields_AES_decrypt($data,$fields,$sensitiveKey);
            }
        }
        return $data;
    }

    /**
     * 敏感字段打码
     * @param $data
     * @param array $sensitiveMosaicFields
     * @return mixed
     */
    private function sensitiveMosaicFields_deal($data,$sensitiveMosaicFields=[]){
        $fields=($sensitiveMosaicFields==[])?$this->sensitiveMosaicFields:$sensitiveMosaicFields;
        if (is_array($fields) && count($fields)>0){
            $data=array_fields_mosaic($data,$fields);
        }
        return $data;
    }



    /**************************************** 其它 ****************************************/




}