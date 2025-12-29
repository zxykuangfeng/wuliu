<?php
use mervick\aesEverywhere\AES256;

/************************************************** 引入其它文件 **************************************************/
require_once 'functions/modelFunctions.php';
require_once 'functions/system.php';

/************************************************** 常量 **************************************************/
define('KEY_TABLENAME','^table&Name*');

/************************************************** 系统 **************************************************/

/**
 * 判断响应数据是否需要加密
 * @return bool
 */
function isResponseDataEncrypt(){
    $r1=env('config.ResponseDataEncrypt',false);
    $r2=gv('ResponseDataEncrypt','config');
    $ret=false;
    if ($r1==true){
        if ($r2===false){
            $ret=false;
        }else{
            $ret=true;
        }
    }else{
        $ret=$r2?true:false;
    }

    if ($ret){
        $key=env('ResponseDataEncryptKey','FhSqDlS@yJhCfzX#9');
        gv('ResponseDataEncryptKey','config',$key);
    }
    return $ret;
}


/**
 * 返回JSON类型的 成功响应
 * @param string $msgOrData
 * @param array $data
 * @param int $code
 * @param array $newToken
 * @return \think\response\Json
 */
function successJson($msgOrData='操作成功', $data=[], $code=200, $newToken=[]){
    if (is_array($msgOrData) || is_object($msgOrData)){
        // 第一个参数当做data，其它参数用默认的，偷懒专用。
        $msg='操作成功';
        $data=$msgOrData;
    }else{
        // 第一个参数当做msg，需要返回data必须填第二个参数。
        $msg=$msgOrData;
    }


    $ret=['code'=>$code,'data'=>$data,'msg'=>$msg];
    if ($newToken!==[]){
        $ret['token']=$newToken;
    }
    if (isset($GLOBALS['base']['newToken'])){
        $ret['token']=$GLOBALS['base']['newToken'];
    }
    return json($ret);
}

/**
 * 返回JSON类型的 错误响应
 * @param string $msg
 * @param array $data
 * @param int $code
 * @param int $statusCode
 * @return \think\response\Json
 */
function errorJson($msg='操作失败', $data=[], $code=400, $statusCode=200){
    $ret=['code'=>$code,'data'=>$data,'msg'=>$msg];
    return json($ret,$statusCode);
}

/**
 * 根据type参数返回成功或失败的响应，省去在代码中判断。
 * @param int $type
 * @param array $options
 * @return \think\response\Json
 * @throws Exception
 */
function returnJson($type=1,$options=[]){
    switch ($type){
        case 0:
            $options_default=[
                'msg'=>'操作失败',
                'data'=>[],
                'code'=>400,
                'statusCode'=>200
            ];
            $options=array_merge($options_default,$options);
            return errorJson($options['msg'],$options['data'],$options['code'],$options['statusCode']);
        case 1:
            $options_default=[
                'msg'=>'操作成功',
                'data'=>[],
                'code'=>200,
                'newToken'=>[]
            ];
            $options=array_merge($options_default,$options);
            return successJson($options['msg'],$options['data'],$options['code'],$options['newToken']);
        case 10500:
            return errorJson('系统错误，请联系管理员');
        default:
            throw new \Exception('returnJson() 参数type错误');
    }
}

/**
 * 抛出错误，可携带data数据
 * @param string $message
 * @param int $code
 * @param array $data
 * @param Throwable|null $previous
 */
function throwCommonException($message = "", $code = 0, $data = [], Throwable $previous = null){
    class CommonException extends Exception{
        private $data;
        public function __construct($message = null, $code = 0, $data=null, \Exception $previous = null)
        {
            $this->data = $data;
            parent::__construct($message, $code, $previous);
        }
        public function getData()
        {
            return $this->data;
        }
    }
    $e=new CommonException($message,$code,$data,$previous);
    throw $e;
}


/**
 * 获取/设置 $GLOBALS 内的数据
 * @param string $keyPath
 * @param string/bool $parentPath,默认'base'
 * @param string $value
 * @return array|mixed|null
 */
function gv($keyPath='',$parentPath='base',$value=''){
    if ($value===''){
        // 读取
        $tempValue=$GLOBALS;
        $keyPathArr=explode('.',$parentPath.'.'.$keyPath);
        foreach ($keyPathArr as $key) {
            $key=trim($key);
            if (!$key){continue;}
            if (isset($tempValue[$key])){
                $tempValue=$tempValue[$key];
            }else{
                $tempValue=null;
                break;
            }
        }
        return $tempValue;
    }else{
        // 写入
        $keyPathArr=explode('.',$parentPath.'.'.$keyPath);
        $pathLength=count($keyPathArr);
        // $tempValue=&$GLOBALS; // php8.1会报错
        $tempValue=$GLOBALS;
        foreach ($keyPathArr as $i=>$key) {
            $key=trim($key);
            if (!$key){continue;}
            if ($i!=$pathLength-1){
                if (!isset($tempValue[$key]) || !is_array($tempValue[$key])){
                    $tempValue[$key]=[];
                }
                $tempValue=&$tempValue[$key];
            }else{
                $tempValue[$key]=$value;
            }
        }
        foreach ($tempValue as $k=>$v){
            $GLOBALS[$k]=$v;
        }
    }
}

/**
 * 解析注释
 * @param $DocComment
 */
function parseDocComment($DocComment){
    $data=[];
    $arr=explode("\n",$DocComment);
    foreach ($arr as $doc) {
        preg_match_all("/^[\t| ]*\* @(.*?)$/",$doc,$tmp);
        if (isset($tmp[1][0])){
            $oneline=trim($tmp[1][0]);
            $doc_one_arr=explode(' ',$oneline);
            $field=$doc_one_arr[0];
            $data[$field]='';
            unset($doc_one_arr[0]);
            $data[$field]=implode('',$doc_one_arr);
        }
    }
    return $data;
}



/************************************************** 工具 **************************************************/

/****************************** 通讯 ******************************/

/**
 * 发送短信
 * @param string $phoneNumbers , 手机号码之间以半角逗号（,）分隔
 * @param $templateParam
 * @param $typeId_or_query , 指定预设的签名模板 或 自定义参数
 * @return array
 * @throws Exception
 */
function sendSms(string $phoneNumbers, $templateParam, $typeId_or_query){
    $query=[];
    $query['PhoneNumbers']=$phoneNumbers;
    $query['TemplateParam']=json_encode($templateParam, JSON_UNESCAPED_UNICODE);
    if (is_array($typeId_or_query)){
        if (!isset($typeId_or_query['SignName']) || !isset($typeId_or_query['TemplateCode'])){
            return ['code'=>0, 'msg'=>'签名与模板编号不可为空'];
        }
        $query=array_merge($query,$typeId_or_query);
    }else if(is_numeric($typeId_or_query)){
        switch ($typeId_or_query){
            case 1:
                $query['SignName']='陈振翔的博客';
                $query['TemplateCode']='SMS_226506323';
                break;
            case 2:
                $query['SignName']='陈振翔的博客';
                $query['TemplateCode']='SMS_257876132'; // 事务提醒
                break;

            default:
                return ['code'=>0, 'msg'=>'函数中未配置此typeid参数'];
        }
    }else{
        return ['code'=>0, 'msg'=>'参数类型错误'];
    }

    if (!isset($query['config'])){
        $query['config']=[];
    }

    $r=(new \app\common\controller\Alibaba($query['config']))->sms_sendSms($query);
    return $r;
}

/**
 * 拨打语音消息
 * @param $typeId
 * @param $phoneNumbers
 * @param $templateParam
 * @return array
 * @throws Exception
 */
function ivrCall($typeId, $phoneNumbers, $templateParam){

    $query=[
        'RegionId' => "cn-hangzhou",
        'PlayTimes' => "3", // 重拨次数
        'Timeout' => "10000" // 按键等待时间
    ];

    switch ($typeId){
        case 1:
            $query['CalledShowNumber']='02122797031'; // 呼叫号码
            $query['StartCode']='TTS_227254868'; // 文字转语音模板id
            $query['MenuKeyMap.1.Key']='1'; // 按键1
            // $query['MenuKeyMap.1.TtsParams']=json_encode(['result'=>'您选择了同意'],JSON_UNESCAPED_UNICODE); // 按键1
            $query['MenuKeyMap.1.Code']='TTS_228136583'; // 按键1
            $query['MenuKeyMap.2.Key']='2'; // 按键2
            // $query['MenuKeyMap.2.TtsParams']=json_encode(['result'=>'您选择了拒绝'],JSON_UNESCAPED_UNICODE); // 按键2
            $query['MenuKeyMap.2.Code']='TTS_228136583'; // 按键2
            break;

        default:
            return ['code'=>0, 'msg'=>'函数中未配置此typeid参数'];
    }

    $query['action']='IvrCall'; // 交互语音
    $query['StartTtsParams']=json_encode($templateParam, JSON_UNESCAPED_UNICODE);
    $query['CalledNumber']=$phoneNumbers; // 被呼号码

    $r=(new \app\common\controller\Alibaba())->vms($query);
    return $r;
}


/**
 * 云之讯 发送短信
 * @param $mobile
 * @param $content
 * @return bool|string
 */
function sendSms_yzx($mobile,$content,$sign='签名'){
    $clientid='b06z05';
    $password='thmzj123456';
    $url="http://Request.ucpaas.com/sms-partner/access/".$clientid."/sendsms";
    $head=array(
        "Accept:application/json",
        "Content-Type:application/json",
    );
    $data['clientid']=$clientid;
    $data['password']=md5($password);
    $data['mobile']=$mobile;
    $data['smstype']=0;
    $data['content']='【'.$sign.'】'.$content;
    $re=curlPost($url,$data,$head);
    return $re;
}

/**
 * 钉钉群机器人发送消息
 * @param $content
 * @param int $role
 */
function sendToDingdingGroup($content,$role=1){
    switch ($role) {
        case 1: // 夫人贴身丫鬟
            $token='16ce8c483b8366893e0ecd4997f0206ba278cc054073b7a184fd6a2786624165';
            break;
        case 2: // 老爷小跟班
            $token='12babc752ee14bfc2cca2790eec951ec71467350801c080ed22dcb5e06f682ac';
            break;
        case 3: // 管家
            $token='4f44e04da79367d9a9d1ef2d60f5c3e6ec684a7e75b9a630521b5a583a9b52b1';
            break;

        default:
            $token='';
            break;
    }
    $url='https://oapi.dingtalk.com/robot/send?access_token='.$token;
    curlPost($url,['msgtype' => 'text','text' => ['content' => $content]]);
}

/****************************** 二维码 ******************************/
/**
 * 生成二维码
 * @param $data
 * @param int $act_or_path, 0、1、2、[3,path]、path
 * @param array $options
 * @return \app\common\util\qrcode|bool|string
 * @throws Exception
 */
function qrcodeEncode($data,$act_or_path=0,$options=[]){
    $options['content']=$data;
    $qr=(new \app\common\util\qrcode($options));
    $act=[0];
    if (is_numeric($act_or_path)){
        $act=[$act_or_path];
    }
    if (is_string($act_or_path)){
        $act=[3,$act_or_path];
    }
    if (is_array($act_or_path)){
        $act=$act_or_path;
        if (!isset($act[0]) || !is_numeric($act[0])){
            throw new \Exception('参数格式错误');
        }
    }
    switch ($act[0]){
        case 0:
            return $qr;
        case 1:
            return $qr->getString(); // 获取二维码图像文件
        case 2:
            return $qr->getDataUri(); // 获取二维码图像base64格式，用于网页图片
        case 3:
            if (!isset($act[1])){
                throw new \Exception('参数 act_or_path 缺失成员，请用是数组形式填写 [3, path]');
            }
            return $qr->saveToFile($act[1]); // 保存二维码图片
        default:
            return false;
    }
}

/**
 * 解析二维码
 * @param $filePath
 * @return mixed
 */
function qrcodeDecode($filePath){
    $qrcode = new \Zxing\QrReader($filePath);
    $text = $qrcode->text();
    return $text;
}



/****************************** sm2加密解密 ******************************/

/**
 * sm2加密
 * java端接口源码：http://www.imjamy.com/article/44.html
 * @param $data
 * @param $pubKey
 */
function sm2_encrypt($data,$pubKey,$url='http://127.0.0.1:8636'){
    if (is_array($data)){
        $data=json_encode($data);
    }
    $params=[
        'plainText'=>$data,
        'publicKey'=>$pubKey
    ];
    $ret=curlPost($url.'/public/api/sm2Encrypt',$params);
    $ret=json_decode($ret,true);
    if (!is_array($ret) || $ret['msg']!='success' || $ret['data']==''){
        return false;
    }else{
        return $ret['data'];
    }
}


/**
 * sm2解密
 * @param $data
 * @param $pubKey
 */
function sm2_decrypt($data,$priKey,$url='http://127.0.0.1:8636'){
    $params=[
        'cipherText'=>$data,
        'privateKey'=>$priKey
    ];
    $ret=curlPost($url.'/public/api/sm2Decrypt',$params);
    $ret=json_decode($ret,true);
    if (!is_array($ret) || $ret['msg']!='success' || $ret['data']==''){
        return false;
    }else{
        return $ret['data'];
    }
}

/****************************** AES加密解密 ******************************/
/**
 * AES 加密
 * @param $data
 * @param string $key
 * @return string
 * @throws Exception
 */
function AES_encrypt($data,$key='cqmygyjhcfzx'){
    return AES256::encrypt($data, $key);
}

/**
 * AES 解密
 * @param $data
 * @param string $key
 * @return \mervick\aesEverywhere\numeric|string
 * @throws Exception
 */
function AES_decrypt($data,$key='cqmygyjhcfzx'){
    return AES256::decrypt($data, $key);
}

/****************************** 逐字加密 ******************************/
/**
 * 逐字加密
 * @param $plaintext
 * @param $key
 * @param $type 1：每个字符固定秘钥加密；2：每个字符动态秘钥加密；
 * @return false|string
 */
function words_encrypt($plaintext, $key='cqmygyjhcfzx',$type=1){
    $keyLength = mb_strlen($key);
    $keyMd5=md5($key);
    $keyFixed=hexdec(substr($keyMd5,5,2).substr($keyMd5,28,2));
    $plaintext=mb_str_split($plaintext);
    $ciphertext = '';
    $count=count($plaintext);
    for ($i = 0; $i < $count; $i++) {
        if ($type==1){
            $code=mb_ord($plaintext[$i]) ^ $keyFixed;
        }else{
            $code=mb_ord($plaintext[$i]) ^ mb_ord($key[$i % $keyLength]); // 动态加密，但无法进行sql查询了
        }
        $ciphertext .= base_convert($code, 10, 36).',';
    }
    return substr($ciphertext,0,-1);
}

/**
 * 逐字解密
 * @param $ciphertext
 * @param $key
 * @param $type 1：每个字符固定秘钥加密；2：每个字符动态秘钥加密；
 * @return string
 */
function words_decrypt($ciphertext, $key='cqmygyjhcfzx',$type=1){
    $keyLength = strlen($key);
    $keyMd5=md5($key);
    $keyFixed=hexdec(substr($keyMd5,5,2).substr($keyMd5,28,2));
    $ciphertext=explode(',',$ciphertext);
    $plaintext = '';
    $count=count($ciphertext);
    for ($i = 0; $i < $count; $i++) {
        $code=base_convert($ciphertext[$i], 36, 10);
        if ($type==1){
            $chr=$code ^ $keyFixed;
        }else{
            $chr=$code ^ mb_ord($key[$i % $keyLength]); // 动态加密，但无法进行sql查询了
        }
        $plaintext .= mb_chr($chr);
    }
    return $plaintext;
}

/****************************** 进制转换 ******************************/
function baseConvert($code,$fromBase=10,$toBase=95) {
    $chars = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!\"#$%&\'()*+-./:;<=>?@[\]^_`{|}~,"; // 英文逗号","在最后，使用时防止与分隔符混淆
    $code=$code.'';

    // 从N进制转为十进制
    if ($fromBase!=10){
        $len   = strlen($code);
        $dec   = 0;
        for($i=0;$i<$len;$i++) {
            $pos = strpos($chars,$code[$i]);
            $dec = $dec * $fromBase + $pos;
        }
    }else{
        $dec=$code;
    }

    // 从十进制转为N进制
    if ($toBase==10){
        return $dec;
    }
    $result = '';
    while(true) {
        $remainder = $dec % $toBase;
        $result = $chars[$remainder] . $result;
        $dec = intdiv($dec, $toBase);
        if($dec==0){break;}
    }
    return $result;
}

/****************************** 日志 ******************************/
/**
 * 日志记录器
 * @param $name
 * @param $logFile
 * @param string $lever
 * @return \Monolog\Logger
 */
function Logger($name,$logFile,$lever='info'){
    $logger = new \Monolog\Logger($name);
    $lever=strtoupper($lever);
    $lever=\Monolog\Logger::getLevels()[$lever];
    $logger->pushHandler(new \Monolog\Handler\StreamHandler($logFile,$lever)); // 可以多个Handler，这里只用一个
    $logger->pushProcessor(new \Monolog\Processor\MemoryPeakUsageProcessor()); // 可以多个Processor，这里只用一个
    return $logger;
    // $logger->info($message, array $context);
}

