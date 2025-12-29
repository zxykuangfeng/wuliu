<?php
/**
 * Created by Jamy
 * Date: 2022/08/22
 * Time: 11:37:43
 */

namespace app\test\model;

use app\admin\model\Site;
use app\admin\model\UploadFile;
use think\Model;
use think\model\concern\SoftDelete;

class TestTe2 extends Test
{
    protected $name = 'test';
    public $pk = 'id';

    // 定义全局的查询范围
    // protected $globalScope = ['SiteId'];
    // use SoftDelete;
    // protected $deleteTime = 'delete_time';

    // 模型初始化
    protected static function init()
    {
        parent::init();
    }

    /******************** 全局查询范围 ********************/




    /******************** 模型关联 ********************/

    public function siteInfo()
    {
        return $this->belongsTo(Site::class,'site_id','id');
    }
    //
    // public function imgInfo()
    // {
    //     return $this->belongsTo(UploadFile::class,'img_id','id');
    // }


    /******************** 方法 ********************/

    /**
     * 处理单条数据
     * @param $data
     * @return mixed
     */
    /*
    public function dealList_dealOne($data)
    {
        // 示例，覆写方法
        // $data->siteInfo;
        return $data;
    }
    */


    public function test()
    {
        $a=$this->withJoin(['siteInfo','imgInfo'],'LEFT');
        dump('alias',$a->getOptions('alias'));
        dump('table',$a->getOptions('table'));
        dump($a->getOptions());
        dump('table',$a->getTable());
        $a=$a->alias('test');
        var_dump($a->getOptions('alias'));
        $a->select();
        // dump($list);
    }



    /************************************************** 其它方法 **************************************************/


}