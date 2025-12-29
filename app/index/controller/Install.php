<?php
namespace app\index\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class Install extends BaseController
{

    public function checkEnv()
    {
        $env=[];

        // php版本
        $e['name']='PHP版本';
        $e['value']='≥7.4';
        $e['result']=substr(PHP_VERSION,0,3)>=7.4?1:0;
        $e['result_str']=$e['result']?'≥7.4('.substr(PHP_VERSION,0,3).')':'低于7.4';
        $env[]=$e;

        // mysqli
        $e['name']='mysqli拓展';
        $e['value']=extension_loaded('mysqli')?'有':'无';
        $e['result']=($e['value']=='有')?1:0;
        $e['result_str']=$e['result']?'已加载':'未加载';
        $env[]=$e;

        // finfo
        $e['name']='fileinfo拓展';
        $e['value']=extension_loaded('fileinfo')?'有':'无';
        $e['result']=($e['value']=='有')?1:0;
        $e['result_str']=$e['result']?'已加载':'未加载';
        $env[]=$e;

        // imagick
        $e['name']='imagick拓展';
        $e['value']=extension_loaded('imagick')?'有':'无';
        $e['result']=($e['value']=='有')?1:0;
        $e['result_str']=$e['result']?'已加载':'未加载';
        $env[]=$e;

        $satisfy=0;
        foreach ($env as $e){
            if ($e['result']==1){
                $satisfy++;
            }
        }

        $data['env']=$env;
        $data['result']=(count($env)==$satisfy)*1;

        return successJson($data);
    }


    public function setOptions()
    {
        try{
            $data=input();

            // 安装数据库
            $envTpl=file_get_contents('../.example.env');
            $envTpl=str_replace('db_hostname',$data['database']['host'],$envTpl);
            $envTpl=str_replace('db_database',$data['database']['database'],$envTpl);
            $envTpl=str_replace('db_username',$data['database']['user'],$envTpl);
            $envTpl=str_replace('db_password',$data['database']['pass'],$envTpl);
            $envTpl=str_replace('db_port',$data['database']['port'],$envTpl);
            $envTpl=str_replace('db_prefix',$data['database']['prefix'],$envTpl);
            file_put_contents('../.env',$envTpl);

            $databaseConfig=config('database');
            $databaseConfig['connections']['mysql']['hostname']=$data['database']['host'];
            $databaseConfig['connections']['mysql']['database']=$data['database']['database'];
            $databaseConfig['connections']['mysql']['username']=$data['database']['user'];
            $databaseConfig['connections']['mysql']['password']=$data['database']['pass'];
            $databaseConfig['connections']['mysql']['hostport']=$data['database']['port'];
            $databaseConfig['connections']['mysql']['prefix']=$data['database']['prefix'];
            config($databaseConfig,'database');

            $sqlTpl=file_get_contents('../projectFiles/database.sql');
            $sqlTplArr=explode("\n",$sqlTpl);
            $notes=0;
            $sqlText='';
            $sqlArr=[];
            foreach ($sqlTplArr as $sql){
                $str_pre_two=substr($sql,0,2);
                if ($notes==1){
                    if ($str_pre_two!='*/'){
                        continue;
                    }else{
                        $notes=0;
                        continue;
                    }
                }else{
                    if ($str_pre_two=='/*'){
                        $notes=1;
                        continue;
                    }
                }

                if ($str_pre_two=='--'){
                    continue;
                }

                $sql=trim($sql);
                $sqlText=$sqlText.$sql.' ';
                if (substr($sql,strlen($sql)-1,1)==";"){
                    $sqlArr[]=$sqlText;
                    $sqlText='';
                }

            }

            foreach ($sqlArr as $sql){
                Db::execute($sql);
            }

            // 导入数据库数据(数据量大的表)，这里应该做成遍历
            $sql=file_get_contents('../projectFiles/database_data/area.sql');
            Db::execute($sql);
            $json=file_get_contents('../projectFiles/database_data/area.json');
            $dataArr=json_decode($json,true);
            Db::name('area')->insertAll($dataArr);


            // 设置站点信息
            $admin['username']=$data['site']['user'];
            $admin['salt']=str_rand(4);
            $admin['password']=md5($data['site']['pass'].$admin['salt']);
            Db::name('admin')->where('id',1)->update($admin);
            $site['domain_api']=$data['site']['domain'];
            $site['domain_page']=$data['site']['domain'];
            Db::name('site')->where('id',1)->update($site);

            file_put_contents('../install.lock',"installed");
            return successJson(['code'=>1]);

        }catch (\Exception $e){
            return successJson(['code'=>0,'msg'=>'安装出错:'.$e->getMessage()]);
        }


    }


}
