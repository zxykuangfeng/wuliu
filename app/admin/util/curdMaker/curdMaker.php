<?php
namespace app\admin\util\curdMaker;


class curdMaker {

    public $options;
    public $willCreateFileList;
    public $table;
    public $ruleList;
    public $cancelInfo;

    public function __construct()
    {

    }

    public function getOptions()
    {
        $options=require(__DIR__.'/options.php');
        return $options;
    }


    public function createAll($form)
    {
        $this->dealOptions($form);

        $this->makeController();
        $this->makeModel();
        $this->makeService();
        $this->makeView();
        $this->makeDatabaseTable();
        $this->makeRule();

        $this->finalDeal();
        return $this;
    }


    public function dealOptions($form)
    {
        $options=$this->getOptions();

        // Rule
        if ($form['Rule']['module']==''){
            $form['Rule']['module']='admin';
        }
        $form['Rule']['controller']=$form['Controller']['controller'];


        // Controller
        $Controller_nameAll=$form['Controller']['nameAll'];
        $Controller_controller=$this->firstCharToUpper($form['Controller']['controller']);
        if (mb_substr($Controller_nameAll,mb_strlen($Controller_nameAll)-2,2)=='管理'){
            $form['Controller']['name']=mb_substr($Controller_nameAll,0,mb_strlen($Controller_nameAll)-2);
        }else{
            $form['Controller']['name']=$Controller_nameAll;
        }
        if ($form['Controller']['extendController']==''){
            $form['Controller']['extendController']='admin';
        }
        if ($form['Controller']['model']==''){
            if ($form['Model']['model']==''){
                $form['Controller']['model']=$Controller_controller;
            }else{
                $form['Controller']['model']=$this->firstCharToUpper($form['Model']['model']);
            }
        }
        if ($form['Controller']['modelVariable']==''){
//            $form['Controller']['modelVariable']=$form['Controller']['model'];
            $form['Controller']['modelVariable']="M";
        }
        if ($form['Controller']['service']==''){
            if ($form['Service']['service']==''){
                $form['Controller']['service']=$Controller_controller;
            }else{
                $form['Controller']['service']=$this->firstCharToUpper($form['Service']['service']);
            }
        }
        if ($form['Controller']['serviceVariable']==''){
//            $form['Controller']['modelVariable']=$form['Controller']['model'];
            $form['Controller']['serviceVariable']="S";
        }


        // Model
        if ($form['Model']['model']==''){
            $form['Model']['model']=$this->firstCharToUpper($form['Controller']['model']);
        }
        if ($form['Model']['extendModel']==''){
            $form['Model']['extendModel']='BaseModel';
        }
        if ($form['Model']['table']==''){
            $form['Model']['table']=$this->uncamelize($form['Controller']['model']);
        }
        $form['Model']['table_encrypt']=AES_encrypt($form['Model']['table'],'^table&Name*');

        // Service
        if ($form['Service']['service']==''){
            $form['Service']['service']=$this->firstCharToUpper($form['Controller']['service']);
        }
        if ($form['Service']['extendService']==''){
            $form['Service']['extendService']='BaseService';
        }

        // View
        $Controller_controller=$Controller_controller;
        $Controller_controller_firstChar_lower=$this->firstCharToLower($Controller_controller);
        if ($form['View']['dirName']==''){
            $form['View']['dirName']=$Controller_controller_firstChar_lower;
        }
        foreach ($form['View']['files'] as $k=>&$v){
            if ($v['name']==''){
                $v['name']=$Controller_controller_firstChar_lower.$k;
            }
        }

        // 保存整理好的表单数据到配置表
        $options['formData']['Rule']=$form['Rule'];
        $options['formData']['Public']['author']=$form['Public']['author'];
        $options['formData']['Controller']=$form['Controller'];
        $options['formData']['Model']=$form['Model'];
        $options['formData']['Service']=$form['Service'];
        $options['formData']['View']=$form['View'];

        $this->options=$options;
    }


    public function makeController()
    {
        $Controller_tplconf=$this->options['tpl']['controller'];
        $replaceList=$this->dealReplaceList($Controller_tplconf['replaceList']);
        $tplFile=$this->replaceTplFile(__DIR__.'/tpl/Controller.php',$replaceList);

        $methodsReplaceList=[];
        foreach ($Controller_tplconf['methodList'] as $methodName=>$method) {
            $methodsReplaceList['method.'.$methodName.'.name']=['value'=>$method['name']];
        }
        $methodsReplaceList=$this->dealReplaceList($methodsReplaceList);

        $tplFile=$this->replaceTplFile($tplFile,$methodsReplaceList,0);

        $ret=$this->recordFile('../app/admin/controller/'.$this->options['formData']['Controller']['controller'].'.php',$tplFile);
        if ($ret['code']==0){
            throw new \Exception($ret['msg']);
        }
    }


    public function makeModel()
    {
        $Model_tplconf=$this->options['tpl']['model'];
        $replaceList=$this->dealReplaceList($Model_tplconf['replaceList']);
        $tplFile=$this->replaceTplFile(__DIR__.'/tpl/Model.php',$replaceList);
        $ret=$this->recordFile('../app/admin/model/'.$this->options['formData']['Model']['model'].'.php',$tplFile);
        if ($ret['code']==0){
            throw new \Exception($ret['msg']);
        }
    }

    public function makeService()
    {
        $Service_tplconf=$this->options['tpl']['service'];
        $replaceList=$this->dealReplaceList($Service_tplconf['replaceList']);
        $tplFile=$this->replaceTplFile(__DIR__.'/tpl/Service.php',$replaceList);
        $ret=$this->recordFile('../app/admin/service/'.$this->options['formData']['Service']['service'].'.php',$tplFile);
        if ($ret['code']==0){
            throw new \Exception($ret['msg']);
        }
    }


    public function makeView()
    {
        $View_tplconf=$this->options['tpl']['view'];
        foreach ($View_tplconf as $file => $conf){
            $replaceList=$this->dealReplaceList($conf['replaceList']);
            $tplFile=$this->replaceTplFile(__DIR__.'/tpl/view/'.$file.'.html',$replaceList);

            $apiReplaceList=[];
            foreach ($conf['apiUrl'] as $apiName=>$apiUrl) {
                $apiReplaceList['apiUrl.'.$apiName]=$apiUrl;
            }

            $apiReplaceList=$this->dealReplaceList($apiReplaceList);
            $tplFile=$this->replaceTplFile($tplFile,$apiReplaceList,0);

            $filename=$this->tplVariableReplace(str_replace('$parentKey',$file,$conf['fileName']));
            if (!is_dir('./admin/views/'.$this->options['formData']['View']['dirName'])){
                mkdir('./admin/views/'.$this->options['formData']['View']['dirName']);
            }
            $ret=$this->recordFile('./admin/views/'.$this->options['formData']['View']['dirName'].'/'.$filename,$tplFile);
            if ($ret['code']==0){
                throw new \Exception($ret['msg']);
            }
        }

    }


    public function makeDatabaseTable()
    {
        $replaceList=$this->dealReplaceList($this->options['tpl']['sql']['replaceList']);
        $tplFile=$this->replaceTplFile(__DIR__.'/tpl/table.sql',$replaceList);

        $table=$replaceList['table'];
        $exist=\think\facade\Db::query("show tables like '$table'");

        if (count($exist)>0){
            throw new \Exception('表'.$table.'已存在');
        }else{
            $this->table=['table'=>$table,'sql'=>$tplFile];
        }
    }


    public function makeRule()
    {
        $rule=$this->options['formData']['Rule'];

        $L2=$rule;
        $L2['name']=$this->options['formData']['Controller']['nameAll'];
        $L2['show']=1;
        $L2['verify']=1;
        $L2['level']=2;

        $viewPage=$this->tplVariableReplace($this->options['tpl']['controller']['view']);
        if (!isset($this->options['tpl']['view'][$viewPage])){
            return ['code'=>0,'msg'=>'controller.view指向的视图配置不存在'];
        }
        if ($viewPage!=''){
            $listFileName=$this->tplVariableReplace(str_replace('$parentKey',$viewPage,$this->options['tpl']['view'][$viewPage]['fileName']));
            $L2['href']='views/'.$this->options['formData']['View']['dirName'].'/'.$listFileName;
        }

        $L2['status']=1;
        $L2['create_time']=time();

        $L3Arr=[];
        $sort=1;
        foreach ($this->options['tpl']['controller']['methodList'] as $methodName=>$method) {
            $rule_tmp=[];
            $rule_tmp['name']=$this->tplVariableReplace($method['name']);
            $rule_tmp['module']=$rule['module'];
            $rule_tmp['controller']=$rule['controller'];
            $rule_tmp['act_name']='';
            $rule_tmp['action']=$methodName;

            if ($method['view']!=''){
                $v=$method['view'];
                $listFileName=$this->tplVariableReplace(str_replace('$parentKey',$v,$this->options['tpl']['view'][$v]['fileName']));
                $rule_tmp['href']='views/'.$this->options['formData']['Controller']['controller'].'/'.$listFileName;
            }

            $rule_tmp['show']=0;
            $rule_tmp['verify']=1;
            $rule_tmp['level']=$L2['level']+1;
            $rule_tmp['sort']=$sort;
            $rule_tmp['status']=1;
            $rule_tmp['create_time']=time();
            $L3Arr[]=$rule_tmp;
            $sort=$sort+1;
        }

        $this->ruleList[]=$L2;
        $this->ruleList[]=$L3Arr;


    }



    /********************* methods *********************/

    public function dealReplaceList($replaceList)
    {
        foreach ($replaceList as $k=>&$v) {
            $v=$this->tplVariableReplace($v['value']);
        }
        return $replaceList;
    }


    public function replaceTplFile($filePath,$replaceArr,$readFromOriginalFile=1)
    {
        if ($readFromOriginalFile==1){
            $file=file_get_contents($filePath);
        }else{
            $file=$filePath;
        }
        foreach ($replaceArr as $k=>$v){
            $file=str_replace("_{$k}_",$v,$file);
        }
        return $file;
    }


    public function recordFile($filePath,$tplFile)
    {
        if (is_file($filePath)){
            return ['code'=>0,'msg'=>'已存在同名文件:'.$filePath];
        }else{
            $this->willCreateFileList[]=['path'=>$filePath,'file'=>$tplFile];
            return ['code'=>1];
        }
    }


    public function finalDeal()
    {
//        dump($this->willCreateFileList);
//        dump($this->table);
//        dump($this->ruleList);
//        die;

        // 写文件
        $this->cancelInfo['file']=[];
        foreach ($this->willCreateFileList as $v){
            file_put_contents($v['path'],$v['file']);
            $data['file_list'][]=$v['path'];
            $this->cancelInfo['file'][]=$v['path'];
        }

        // 创建表
        try{
            \think\facade\Db::execute($this->table['sql']);
        }catch (\Exception $e){
            $this->cancelCreated();
            throw new \Exception($e->getMessage());
        }

        // 写权限规则
        $rule_ids=[];
        $rule_L2_id=\think\facade\Db::name('rule')->insertGetId($this->ruleList[0]);
        $rule_ids[]=$rule_L2_id;
        foreach ($this->ruleList[1] as $rule){
            $rule['pid']=$rule_L2_id;
            $rule_ids[]=\think\facade\Db::name('rule')->insertGetId($rule);
        }
        $this->cancelInfo['rule']=$rule_ids;


        // 记录数据库
        $data['name']=$this->options['formData']['Controller']['nameAll'];
//        $data['formdata']=json_encode($this->options['formData'],JSON_UNESCAPED_UNICODE);
        $data['options']=json_encode($this->options,JSON_UNESCAPED_UNICODE);
        $data['file_list']=json_encode($this->willCreateFileList,JSON_UNESCAPED_UNICODE);
        $data['table']=json_encode($this->table,JSON_UNESCAPED_UNICODE);
        $data['rule_list']=json_encode(['ids'=>$rule_ids,'rules'=>$this->ruleList],JSON_UNESCAPED_UNICODE);
        $data['cancel_info']=json_encode($this->cancelInfo,JSON_UNESCAPED_UNICODE);
        if (isset($GLOBALS['base']['user']['id'])){
            $data['uid']=$GLOBALS['base']['user']['id'];
        }
        $data['status']=1;
        $data['create_time']=time();
        \think\facade\Db::name('curdmaker_record')->insert($data);

    }


    public function cancelCreated()
    {

    }



    /********************* funcs *********************/



    public function tplVariableReplace($value,$formData=[])
    {
        if ($formData==[]){
            $formData=$this->options['formData'];
        }
        preg_match_all('/\{\{.*?\}\}?/',$value,$variables);
        foreach ($variables as $fk=>&$f){
            foreach ($f as $k=>$v) {
                $v2=str_replace("{{","",$v);
                $v2=str_replace("}}","",$v2);
                $vArr=explode('.',$v2);
                $newValue=$formData;
                foreach ($vArr as $kn=>$vn){
                    $newValue=$newValue[$vn];
                }
                $value=str_replace($v,$newValue,$value);
            }
        }

        $valueArr=explode(',',$value);
        foreach ($valueArr as $va){
            if ($va!=''){
                return $va;
            }
        }
    }


    // 驼峰转下划线
    public function uncamelize($camelCaps,$separator='_')
    {
        return strtolower(preg_replace('/([a-z])([A-Z])/', "$1" . $separator . "$2", $camelCaps));
    }


    public function firstCharToLower($str)
    {
        return strtolower(substr($str,0,1)).substr($str,1,strlen($str)-1);
    }

    public function firstCharToUpper($str)
    {
        return strtoupper(substr($str,0,1)).substr($str,1,strlen($str)-1);
    }




}