<?php
// 应用公共文件
use think\facade\Db;
use app\common\controller\Send;

require_once 'common/common.php'; // 引入统一定义的偏向于系统内部使用的函数
require_once 'common/functions/commonClasses.php'; // 引入统一定义的偏向于系统内部使用的class

/************************************************** 全局共享数据 **************************************************/
/**
 * 此类供存放数据
 * Class GSD
 */
class GSD{ // global shared data
    public static $data;
}

/**
 * 获取/设置 GSD 内的数据
 * @param string $keyPath
 * @param string $value
 * @return array|mixed|null
 */
function gsd($keyPath='',$value=''){
    if ($value===''){
        // 读取
        $tempValue=GSD::$data;
        $keyPathArr=explode('.',$keyPath);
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
        $keyPathArr=explode('.',$keyPath);
        $pathLength=count($keyPathArr);
        $tempValue=&GSD::$data;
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
    }
}


/************************************************** 网络 **************************************************/

/**
 * 获取GuzzleHttp客户端
 * @param array $option
 * @return GuzzleHttpClient
 */
function httpClient(Array $option=[]){
    return new GuzzleHttpClient($option);
}


/**
 * curl post请求
 * @param $url
 * @param $postFields
 * @param array $headers
 * @return bool|string
 */
function curlPost($url,$postFields,$headers=[]){
    $postFields = json_encode($postFields);
    $headersAll = array(
        'Content-Type: application/json; charset=utf-8'   //json版本需要填写  Content-Type: application/json;
    );
    $headersAll=array_merge($headersAll,$headers);

    $ch = curl_init ();
    curl_setopt( $ch, CURLOPT_URL, $url );
    curl_setopt( $ch, CURLOPT_HTTPHEADER, $headersAll);
    curl_setopt($ch, CURLOPT_IPRESOLVE, CURL_IPRESOLVE_V4); //若果报错 name lookup timed out 报错时添加这一行代码
    curl_setopt( $ch, CURLOPT_RETURNTRANSFER, 1 );
    curl_setopt( $ch, CURLOPT_POST, 1 );
    curl_setopt( $ch, CURLOPT_POSTFIELDS, $postFields);
    curl_setopt( $ch, CURLOPT_TIMEOUT,60);
    curl_setopt( $ch, CURLOPT_SSL_VERIFYHOST, 0);
    curl_setopt( $ch, CURLOPT_SSL_VERIFYPEER, 0);
    $ret = curl_exec ( $ch );
    if (false == $ret) {
        $result = curl_error(  $ch);
    } else {
        $rsp = curl_getinfo( $ch, CURLINFO_HTTP_CODE);
        if (200 != $rsp) {
            $result = "请求状态 ". $rsp . " " . curl_error($ch);
        } else {
            $result = $ret;
        }
    }
    curl_close ( $ch );
    return $result;
}

/**
 * 获取浏览器
 * @return string
 */
function getBrowse()
{
    $Agent = $_SERVER['HTTP_USER_AGENT'];
    $browseinfo='';
    if(strpos( $Agent,'Mozilla') && strpos( $Agent,'MSIE')){
        $browseinfo = 'Netscape Navigator';
    }else if(strpos( $Agent,'Opera')) {
        $browseinfo = 'Opera';
    }else if(strpos( $Agent,'Mozilla') && strpos( $Agent,'MSIE')){
        $browseinfo = 'IE';
    }else if(strpos( $Agent,'Chrome')){
        $browseinfo="Chrome";
    }else if(strpos( $Agent,'Safari')){
        $browseinfo="Safari";
    }else if(strpos( $Agent,'Firefox')){
        $browseinfo="Firefox";
    }
    return $browseinfo;
}

/**
 * 获取客户端ip
 * @return array|false|mixed|string
 */
function getClientIP() {
    if (getenv('HTTP_CLIENT_IP')) {
        $ip = getenv('HTTP_CLIENT_IP');
    }elseif (getenv('HTTP_X_FORWARDED_FOR')) {
        $ip = getenv('HTTP_X_FORWARDED_FOR');
    }elseif (getenv('HTTP_X_FORWARDED')) {
        $ip = getenv('HTTP_X_FORWARDED');
    }elseif (getenv('HTTP_FORWARDED_FOR')) {
        $ip = getenv('HTTP_FORWARDED_FOR');
    }elseif (getenv('HTTP_FORWARDED')) {
        $ip = getenv('HTTP_FORWARDED');
    }else {
        $ip = $_SERVER['REMOTE_ADDR'];
    }
    return $ip;
}


/************************************************** 网络api **************************************************/

/**
 * 天气预报
 * @param string $city
 * @return bool
 */
function api_getWeather($city='北京'){
    $url='http://autodev.openspeech.cn/csp/api/v2.1/weather?openId=aiuicus&clientType=android&sign=android&city='.urlencode($city).'&needMoreData=true&pageNo=1&pageSize=7';
    $json=file_get_contents($url);
    $info=json_decode($json,true);
    if (isset($info['data']['list'])){
        return $info['data']['list'];
    }else{
        return false;
    }
}


/************************************************** 文本 **************************************************/

/**
 * 过滤emoji字符
 * @param $str
 * @return string|string[]|null
 */
function str_filter_emoji($str)
{
    $str = preg_replace_callback(    //执行一个正则表达式搜索并且使用一个回调进行替换
        '/./u',
        function (array $match) {
            return strlen($match[0]) >= 4 ? '' : $match[0];
        },
        $str);
    return $str;
}

/**
 * 随机字符串
 * @param int $length
 * @param int $type
 * @return string
 */
function str_rand($length=8, $type=1) {
    switch ($type){
        case 1:
            $pattern = '1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLOMNOPQRSTUVWXYZ';
            break;
        case 2:
            $pattern = '1234567890';
            break;
        case 3:
            $pattern = 'abcdefghijklmnopqrstuvwxyz';
            break;
        case 4:
            $pattern = 'ABCDEFGHIJKLOMNOPQRSTUVWXYZ';
            break;
        case 5:
            $pattern = '~!@#$%^&*()_+';
            break;
    }
    $str='';
    for ($i = 0; $i < $length; $i++) {
        $str.= $pattern[mt_rand(0, mb_strlen($pattern)-1)];
    }
    return $str;
}

/**
 * 生成uuid
 * @return string
 */
function str_uuid() {
    $data = random_bytes(16);
    // 添加额外的随机因素
    $data .= uniqid(mt_rand(), true);
    $data .= microtime(true) . getmypid();
    $data .= memory_get_usage(true);
    // 对数据进行哈希处理
    $hashedData = hash('sha256', $data);
    // 格式化为 UUID 格式
    $uuid = vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split($hashedData, 4));
    return $uuid;
}

/************************************************** 数组 **************************************************/

/**
 * 转为数组
 * @param $data
 * @return array|mixed
 */
function toArray($data){
    if (is_object($data)){
        if(method_exists($data,'__toString')){
            return json_decode($data->__toString(),true);
        }else{
            return json_decode(json_encode($data),true);
        }
    }
    if (is_string($data)){
        return json_decode($data,true);
    }
    if (is_array($data)){
        return $data;
    }
    if (is_numeric($data)){
        return [$data];
    }
    return $data;
}


/**
 * 从数组中获取指定部分成员
 * @param $array
 * @param array $keys
 * @return array
 */
function array_get_members($array,$keys){
    $ret=[];
    if (is_string($keys)){
        $keys=explode(',',$keys);
    }

//    foreach ($array as $k=>$v){
//        if (in_array($k,$keys)){
//            $ret[$k]=$v;
//        }
//    }

    foreach ($keys as $key){
        if (array_key_exists($key,$array)){
            $ret[$key]=$array[$key];
        }
    }

    return $ret;
}

/**
 * 二维数组排序
 * 粗略测试下来比 array_multisort 方法快15%左右
 * @param $array
 * @param $sortkey
 * @param string $sort
 * @param int $sortingtype
 * @return array
 */
function array_sort_2d($array,$sortkey,$sort='asc',$sortingtype=SORT_REGULAR) {
    $newArr = $valArr = array();
    foreach ($array as $key=>$value) {
        $valArr[$key] = $value[$sortkey];
    }
    (strtolower($sort) == 'asc') ?  asort($valArr,$sortingtype) : arsort($valArr,$sortingtype);
    foreach($valArr as $key=>$value) {
        $newArr[] = $array[$key];
    }
    return $newArr;
}

/**
 * 数组字段加密
 * @param array $data
 * @param array $fields
 * @param string $sensitiveKey
 * @return array
 * @throws Exception
 */
function array_fields_AES_encrypt($data=[],$fields=[],$sensitiveKey='cqmygyjhcfzx'){
    foreach ($fields as $field) {
        if ($field){
            if (isset($data[$field])){
                $data[$field]=AES_encrypt($data[$field],$sensitiveKey);
            }
        }
    }
    return $data;
}

/**
 * 数组字段解密
 * @param array $data
 * @param array $fields
 * @param string $sensitiveKey
 * @return array
 * @throws Exception
 */
function array_fields_AES_decrypt($data=[],$fields=[],$sensitiveKey='cqmygyjhcfzx'){
    foreach ($fields as $field) {
        if ($field){
            if (isset($data[$field])){
                $data[$field]=AES_decrypt($data[$field],$sensitiveKey);
            }
        }
    }
    return $data;
}

/**
 * 数组字段打码
 * @param array $data
 * @param array $fields
 * @return array
 */
function array_fields_mosaic($data=[],$fields=[]){
    foreach ($fields as $field) {
        if ($field){
            if (isset($data[$field])){
                $value=$data[$field];
                $len=mb_strlen($value);
                $showLen=ceil(0.15*$len);
                $data[$field]=mb_substr($value,0,$showLen).str_repeat('*',$len-2*$showLen).mb_substr($value,-1*$showLen);
            }
        }
    }
    return $data;
}





/************************************************** 时间 **************************************************/

function msectime() {
    list($msec, $sec) = explode(' ', microtime());
    $msectime = (float)sprintf('%.0f', (floatval($msec) + floatval($sec)) * 1000);
    return $msectime;
}

function checkHm($data,$content)
{
    $deptIds = $data['lsdw'];
    $ids = explode(',',$deptIds);
    $mobiles = Db::name('dept')->whereIn('id',$ids)->column('mobile');
    $deptName = Db::name('dept')->whereIn('id',$ids)->column('name');
    if($mobiles){
        $res = [];
        foreach($mobiles as $v){
            if(!$v){
                continue;
            }
            $tmp = explode(',',$v);
            $res = array_merge($res,$tmp);
        }
        $jzMobiles = Db::name('dept')->where('id',1)->value('mobile');
        if(isset($data['flag'])){
            array_push($res,$jzMobiles);
            //$res = array_merge($res,explode(',',$jzMobiles));
        }
        if($res){
            $res = array_unique($res);
            //发送短信
            $time = time();
            $obj = new Send();
            foreach($res as $val){
                if($val == $jzMobiles){
                    $cont = '下发给【'.implode(',',$deptName).'】的【'.$data['str'].'（'.$data['jh'].'）:'.$data['nr'].'】未在7日内反馈';
                }else{
                    $cont = $content;
                }
                $obj->send($val,$cont);
                $tmp = [
                    'mobile' => $val,
                    'create_time' => $time,
                    'content' => $cont,
                    'mid' => $data['mid'],
                    'lx' => $data['lx'],
                    'type' => isset($data['flag']) ? 1 : 0
                ];
                Db::name('send_record')->insert($tmp);
            }
            //更新三天未签收短信发送状态
            if(isset($data['type'])){
                $table = ($data['lx'] == 1) ? 'psjb' : 'zdgz';
                Db::name($table)->where('id',$data['mid'])->update(['dxtx' => 1]);
            }
        }
    }
}

function sendJz($data,$content)
{
    $jzMobile = Db::name('dept')->where('id',1)->value('mobile');
    $obj = new Send();
    $obj->send($jzMobile,$content);
    $tmp = [
        'mobile' => $jzMobile,
        'create_time' => time(),
        'content' => $content,
        'mid' => $data['mid'],
        'lx' => $data['lx'],
        'type' => 0
    ];
    Db::name('send_record')->insert($tmp);
}

function encData($data) {
    $encrypted = openssl_encrypt($data, 'AES-128-ECB', 'Lysoo8!9@0#', OPENSSL_RAW_DATA);
    return base64_encode($encrypted);
}

function decData($data) {
    $encrypted = base64_decode($data);
    return openssl_decrypt($encrypted, 'AES-128-ECB', 'Lysoo8!9@0#', OPENSSL_RAW_DATA);
}


function validateIdCard($idCardNumber) {
    if(strlen($idCardNumber)<18){
        return false;
    }
    // 地区编码
    $areaCodes = array(
        '11', '12', '13', '14', '15', '21', '22', '23', '31', '32', '33', '34', '35',
        '36', '37', '41', '42', '43', '44', '45', '46', '50', '51', '52', '53', '54',
        '61', '62', '63', '64', '65', '71', '81', '82', '91'
    );

    // 验证地区编码
    if (!in_array(substr($idCardNumber, 0, 2), $areaCodes)) {
        return false;
    }

    // 验证校验码
    $idCardArray = str_split($idCardNumber);
    $wi = array(7, 9, 10, 5, 8, 4, 2, 1, 6, 3, 7, 9, 10, 5, 8, 4, 2); // 加权因子
    $validateCodeList = array('1', '0', 'X', '9', '8', '7', '6', '5', '4', '3', '2'); // 校验码对应值

    $sum = 0;
    $mod = 0;
    for ($i = 0; $i < 17; $i++) {
        $sum += intval($idCardArray[$i]) * $wi[$i];
    }
    $mod = $sum % 11;
    $validateCode = $validateCodeList[$mod];

    if (strtoupper($validateCode) !== $idCardArray[17]) {
        return false;
    }

    return true;
}

function validatePhone($phone) {
    // 简单的手机号正则（11位数字，1开头）
    $pattern = '/^1[3-9]\d{9}$/';
    return preg_match($pattern, $phone) === 1;
}
