<?php
namespace app\wx\model;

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
        $query->where('site_id',$GLOBALS['base']['site']['id']);
    }


    public static function updateRid($id_or_filePath,$table,$rid)
    {
        // 这里没有检测文件是否归属当前用户防止被恶意更改rid
        self::where('id|file_path',$id_or_filePath)->update(['table'=>$table,'rid'=>$rid]);
    }

}