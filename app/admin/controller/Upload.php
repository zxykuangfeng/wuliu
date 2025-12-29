<?php
namespace app\admin\controller;

use app\admin\model\UploadFile;
use app\admin\model\UploadFileConfig;
use Intervention\Image\ImageManager;

class Upload extends AdminBaseController
{

    public function uploadFileAjax()
    {
        $cid=input('cid',0);
        $ret=$this->uploadFile($cid);
        if ($ret['code']){
            return successJson('上传成功',$ret['data']);
        }else{
            return errorJson('上传失败，'.$ret['msg'],[],400,503);
        }
    }


    /**
     * 通用上传文件，目前只支持单文件上传
     * @param $config_id
     * @return array
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\DbException
     * @throws \think\db\exception\ModelNotFoundException
     */
    public function uploadFile($config_id)
    {
        $config=UploadFileConfig::where('id',$config_id)->where('status',1)->find();
        if (!$config){
            return ['code'=>0,'msg'=>'此配置已失效或配置不存在'];
        }

        $data=[];
        $ret=[];
        $site_id=$GLOBALS['base']['site']['id'];
        $user_id=$GLOBALS['base']['user']['id'];
        $config['dir']=str_replace('{siteId}',$site_id,$config['dir']);

        $file = request()->file($config['field']);
        try{
            if ($config['file_type_limit']=='*'){
                if (in_array($file->getOriginalExtension(),['php'])){
                    return ['code'=>0,'msg'=>'禁止上传此类型文件'];
                }
                $extCheck='';
            }else{
                $extCheck='|fileExt:'.$config['file_type_limit'];
            }

            validate(['file'=>'fileSize:'.($config['file_size_limit']*1024).$extCheck])->check(['file'=>$file]);
            $savename = \think\facade\Filesystem::disk('public')->putFile( $config['dir'], $file);
            $path=str_replace("\\",'/','/storage/'.$savename);

            $mime=$file->getMime();
            $mimeStrArr=explode('/',$mime);
            if ($mimeStrArr[0]=='image'){
                if ($config['thumbImg']==1){
                    // 没有记录缩略图的文件大小
                    $manager = new ImageManager(['driver' => env('Config.ImageManagerDriver','gb')]); // driver默认为gd
                    $img = $manager->make('.'.$path);
                    $width = $img->width() * 0.5;
                    $height = $img->height() * 0.5;
                    $img->resize($width, $height);
                    $ext=$file->getOriginalExtension();
                    $thumbName=substr($path,0,strlen($path)-strlen($ext)).'thumb.'.$ext;
                    $img->save('.'.$thumbName);
                    $data['img_thumb_path']=$thumbName;
                    $ret['thumb']=$thumbName;
                }
            }

            $pathArr=explode('/',$path);
            $fileName=$pathArr[count($pathArr)-1];

            $data['site_id']=$site_id;
            $data['uid']=$user_id;
            $data['cid']=$config_id;
            $data['module']=\think\facade\App::initialize()->http->getName();
            $data['file_name']=$fileName;
            $data['file_name_original']=$file->getOriginalName();
            $data['file_type']=$file->getOriginalExtension();
            $data['file_size']=round($file->getSize()/1024,4);
            $data['file_path']=$path;
            $data['md5']=$file->md5();
            $data['status']=1;
            $data['create_time']=time();
            $id=(new UploadFile())->insertGetId($data);
            $ret['url']=$path;
            $ret['id']=$id;
            $ret['name_original']=$data['file_name_original'];
            return ['code'=>1,'data'=>$ret];
        }catch (\think\exception\ValidateException $e){
            return ['code'=>0,'msg'=>$e->getMessage()];
        }catch (\Exception $e){
            return ['code'=>0,'msg'=>$e->getMessage()];
        }

    }



}
