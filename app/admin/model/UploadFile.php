<?php
namespace app\admin\model;

use think\Model;
use think\model\concern\SoftDelete;

class UploadFile extends Model
{
    // 定义全局的查询范围
    protected $globalScope = ['SiteId'];
    use SoftDelete;
    protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        //TODO:初始化内容
    }

    public function scopeSiteId($query)
    {
        if (isset($GLOBALS['base']['site']['id']) && $GLOBALS['base']['site']['id']!=1){
            $query->where('site_id',$GLOBALS['base']['site']['id']);
        }
    }


    public static function updateRid($id_or_filePath,$table,$rid)
    {
        // 这里没有检测文件是否归属当前用户防止被恶意更改rid
        self::where('id|file_path',$id_or_filePath)->update(['table'=>$table,'rid'=>$rid]);
    }


    public function getFileInfo($ids)
    {
        if (is_numeric($ids)){
            $idsArr=[$ids];
        }else{
            $idsArr=$ids;
        }
        $list=$this->where('id','in',$idsArr)->where('status',1)->select()->each(function ($item){
            $item->file_path_all=substr(public_path(),0,-1).$item->file_path;
            $item->file_exists=file_exists($item->file_path_all);
            return $item;
        });
        return $list->toArray();
    }



}