<?php
namespace root\tasks;

use think\facade\Db;

class gongshi extends base{

    public function run()
    {
        $this->main();
    }


    public function main()
    {
        $classids=getopt('t:c:')['c'];
        $classidArr=str_split($classids);
        foreach ($classidArr as $classid){
            $this->getTitleList($classid);
            echo "\n";
        }
    }

    public function getTitleList($classid)
    {
        $totalPage=1;
        $page=1;
        $limit=2000;

        for ($page=1;$page<=$totalPage;$page++){
            self::checkStatus(self::class);
            $url='http://www.zfgs.jsga.gov.cn/cbsCmsIndex/wslist_data?curr='.$page.'&limit='.$limit.'&gajddm=&classid='.$classid.'&title=';
            $json=file_get_contents($url);
            $data=@json_decode($json,true);
            if (!is_array($data) || !isset($data['count'])){
                $page=$page-1;
                continue;
            }
            $totalPage=ceil($data['count']/$limit);
            if($totalPage>10){
                $totalPage=10; // 定时拉取近期的
            }
            
            
            $list=$data['listData'];
            foreach ($list as $info) {
                $this->saveInfo($info,$classid);
            }
            progressBar($page,$totalPage);
            usleep(1000);
        }
    }


    public function saveInfo($info,$classid)
    {
        $data['title']=$info['title'];
        $data['gajgjgdm']=$info['gajgjgdm'];
        $data['newstime']=$info['newstime'];
        $data['date_timestamp']=strtotime($info['newstime']);
        $data['titleurl']=$info['titleurl'];
        $data['classid']=$classid;
        $data['status']=1;
        $exist=Db::name('zhifagongshi')
            ->where('gajgjgdm',$info['gajgjgdm'])
            ->where('classid',$classid)
            ->where('title',$info['title'])
            ->where('titleurl',$info['titleurl'])
            ->find();
        if (!$exist){
            Db::name('zhifagongshi')->insert($data);
        }
    }



}

