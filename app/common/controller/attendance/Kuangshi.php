<?php
namespace app\common\controller\attendance;

use think\Exception;
use think\facade\Db;
use GuzzleHttp\Client;

class Kuangshi
{

    public $http;
    public $token;
    public $adminInfo;
    public $base_uri;
    public $ksErrMsg;

    public function __construct()
    {
        $this->adminInfo=[
            'username'=>'admin1@megvii.com',
            'password'=>'admin123456'
        ];
        $this->base_uri='http://222.188.99.141:81';
        // $this->base_uri='http://192.168.1.50';

    }

    /****************************** 网络访问 ******************************/

    /**
     * 访问url
     * @param $url
     * @param $data
     * @param array $options
     * @return bool|mixed
     */
    public function request($url,$data,$options=[])
    {
        $this->ksErrMsg='';
        $headers=[
            'user-agent'=>'Koala Admin',
            'Authorization'=>$this->getToken()
        ];
        if (isset($options['headers'])){
            $headers=array_merge($headers,$options['headers']);
        }

        $_options=[
            'base_uri'=>$this->base_uri,
            'method'=>'POST',
            'timeout'=>60,
            'headers'=>$headers,
            'hasFile'=>0
        ];

        $options=array_merge($_options,$options);

        if (in_array($options['method'],['GET','DELETE'])){
            $options['query']=$data;
        }

        if (in_array($options['method'],['DELETE'])){
            $options['form_params']=$data;
        }

        if (in_array($options['method'],['POST','PUT'])){
            if ($options['hasFile']){
                $options['multipart']=[];
                foreach ($data as $n=>$c){
                    $options['multipart'][]=[
                        'name'=>$n,
                        'contents'=>$c
                    ];
                }
            }else{
                $options['json']=$data;
            }

        }

        $client = new \GuzzleHttp\Client(['base_uri'=>$options['base_uri']]);
        $res=$client->request($options['method'],$url,$options);
        $contents=$res->getBody()->getContents();
        try{
            $ret=json_decode($contents,true);
            if (!is_array($ret)){
                $this->ksErrMsg='接口返回数据格式不对';
                return false;
            }
            if ($ret['code']==0){
                return ['code'=>1,'data'=>$ret];
            }else{
                if (isset($ret['desc'])){
                    $this->ksErrMsg=$ret['desc'];
                }else{
                    $this->ksErrMsg='接口返回code错误';
                }
                return false;
            }
        }catch (\Exception $e){
            $this->ksErrMsg=$e->getMessage();
            return false;
        }
    }

    /****************************** 旷视接口 ******************************/

    /**
     * 登录
     * @return string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function login()
    {
        $this->http = new \GuzzleHttp\Client(['base_uri' => $this->base_uri]);
        $json=$this->adminInfo;
        $json['auth_token']=true;
        $res = $this->http->post( '/auth/login',[
            'json' => $json,
            'headers'=>[
                'user-agent'=>'Koala Admin'
            ],
        ]);

        $body=$res->getBody()->getContents();
        $data=json_decode($body,true);
        if (is_array($data) && isset($data['code']) && $data['code']==0){
            $token=$data['data']['auth_token'];
            $overtime=time()+60*60;
            $text=$token.';'.$overtime;
            file_put_contents('../ks.token.txt',$text);
            return $token;
        }else{
            return '';
        }

    }


    /**
     * 获取token
     * @return string
     * @throws Exception
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function getToken(){
        $text=file_get_contents('../ks.token.txt');
        if (strpos($text,';')==-1 || strpos($text,';')===false){
            // 重新登录
            $token=$this->login();
        }
        $info=explode(';',$text);
        $token=$info[0];
        $overtime=$info[1];
        if ($overtime<time()){
            // 重新登录
            $token=$this->login();
        }
        if ($token){
            return $token;
        }else{
            throw new Exception('获取token失败');
        }
    }


    /**
     * 获取分组列表
     */
    public function getGroupList()
    {
        $data['size']=100;
        return $this->request('/subjects/group/list',$data,['method'=>'GET']);
    }

    /**
     * 添加人员到人员分组
     * @param $group_id
     * @param array $subject_ids
     * @return bool|mixed
     */
    public function addUsersToGroup($group_id,Array $subject_ids)
    {
        return $this->request("/subjects/group/{$group_id}/insert",['subject_ids'=>$subject_ids]);
    }

    /**
     * 从人员分组中删除人员
     * @param $group_id
     * @param array $subject_ids
     * @return bool|mixed
     */
    public function deleteUsersFromGroup($group_id,Array $subject_ids)
    {
        return $this->request("/subjects/group/{$group_id}/delete",['subject_ids'=>$subject_ids]);
    }


    /**
     * 入库图片质量检查
     * @param $photo_path
     * @return bool|mixed
     */
    public function checkPhoto($photo_path)
    {
        $data['photo']=fopen($photo_path, 'r');
        return $this->request("/subject/photo/check",$data,['hasFile'=>1]);
    }


    /**
     * 创建用户
     * @param $userInfo
     * @return bool|mixed
     */
    public function addSubject($userInfo)
    {
        if (!isset($userInfo['name']) || !isset($userInfo['extra_id'])){
            $this->ksErrMsg='请设置姓名和唯一识别号';
            return false;
        }else{
            $userInfo['extra_id']=strtolower($userInfo['extra_id']);
        }

        if ($userInfo['subject_type']==0){
            // 员工
        }
        if ($userInfo['subject_type']==1){
            // 访客（有时间限制）
            if (!isset($userInfo['start_time']) || !isset($userInfo['end_time']) || $userInfo['start_time']>$userInfo['end_time']){
                $this->ksErrMsg='请设置正确的访客有效期';
                return false;
            }
        }
        return $this->request("/subject",$userInfo);
    }


    /**
     * 创建用户同时上传底库
     * @param $userInfo
     * @param $photo
     * @return bool|mixed
     */
    public function addSubjectAndPhoto($userInfo,$photo_path)
    {
        if (trim($photo_path)==''){
            $this->ksErrMsg='人脸图片文件地址不能为空';
            return false;
        }

        $userInfo['avatar']=fopen($photo_path, 'r');
        $userInfo['photo']=fopen($photo_path, 'r');

        if (!isset($userInfo['subject_type']) || !isset($userInfo['name']) || !isset($userInfo['extra_id'])){
            $this->ksErrMsg='请设置人员类型、姓名、唯一识别号';
            return false;
        }

        if ($userInfo['subject_type']==0){
            // 员工
        }
        if ($userInfo['subject_type']==1){
            // 访客（有时间限制）
            if (!isset($userInfo['start_time']) || !isset($userInfo['end_time']) || $userInfo['start_time']>$userInfo['end_time']){
                $this->ksErrMsg='请设置正确的访客有效期';
                return false;
            }
        }
        return $this->request("/subject/file",$userInfo,['hasFile'=>1]);
    }


    /**
     * 更新单个subject数据
     * @param $subjectInfo
     * @return bool|mixed
     */
    public function updateSubject($subjectInfo)
    {
        return $this->request("/subject/{$subjectInfo['subject_id']}",$subjectInfo,['method'=>'PUT']);
    }


    /**
     * 获取单个subject数据
     * @param $subject_id
     * @return bool|mixed
     */
    public function getSubject($subject_id)
    {
        return $this->request("/subject/{$subject_id}",[],['method'=>'GET']);
    }


    /**
     * 删除单个subject数据
     * @param $subject_id
     * @return bool|mixed
     */
    public function deleteSubject($subject_id)
    {
        return $this->request("/subject/{$subject_id}",[],['method'=>'DELETE']);
    }


    /**
     * 删除subject底库
     * @param $subject_id
     * @return bool|mixed
     */
    public function deleteSubjectPhoto($subject_id)
    {
        return $this->request("/subject/photo",['subject_id'=>$subject_id],['method'=>'DELETE']);
    }


    /**
     * 上传人员底库
     * @param $photo_path
     * @param int $subject_id
     * @param int $old_photo_id
     * @return bool|mixed
     */
    public function uploadPhoto($photo_path,$subject_id=0,$old_photo_id=0)
    {
        $data['photo']=fopen($photo_path, 'r');
        $data['subject_id']=$subject_id;
        $data['old_photo_id']=$old_photo_id;
        return $this->request("/subject/photo",$data,['hasFile'=>1]);
    }


    /**
     * 人员列表
     * @param $data
     * @param int $page
     * @param int $size
     * @return bool|mixed
     */
    public function getSubjectList($data,$page=1,$size=1000)
    {
        if (!isset($data['category'])){
            $this->ksErrMsg='请设置人员类型';
            return false;
        }
        $data['page']=$page;
        $data['size']=$size;
        return $this->request("/subject/list",$data,['method'=>'GET']);
    }


    /**
     * 获取识别记录
     * @param $data
     * @return bool|mixed
     */
    public function getEventsRecords($data)
    {
        return $this->request("/event/events",$data,['method'=>'GET']);
    }
    

    /****************************** 方法 ******************************/

    public function getSubjectByExtraid($extra_id)
    {
        $data['extra_id']=$extra_id;
        $data['category']='employee';
        $list1=$this->getSubjectList($data);
        $data['category']='visitor';
        $list2=$this->getSubjectList($data);
        if ($list1==false || $list2==false){
            throw new \Exception($this->ksErrMsg);
        }
        if ($list1['data']['page']['total']>0){
            return $list1['data']['data'][0];
        }
        if ($list2['data']['page']['total']>0){
            return $list2['data']['data'][0];
        }
        return false;
    }


    public function subject_getPhotoIds($subject)
    {
        $ids=[];
        if (is_array($subject['photos'])){
            foreach ($subject['photos'] as $photo) {
                $ids[]=$photo['id'];
            }
        }
        return $ids;
    }


    public function subject_getGroupIds($subject)
    {
        $ids=[];
        if (is_array($subject['groups'])){
            foreach ($subject['groups'] as $photo) {
                $ids[]=$photo['id'];
            }
        }
        return $ids;
    }



}