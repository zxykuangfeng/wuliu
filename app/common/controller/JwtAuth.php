<?php
namespace app\common\controller;

use app\BaseController;
use think\facade\Request;

class JwtAuth extends BaseController
{

    //头部
    private static $header=array(
        'alg'=>'HS256', //生成signature的算法
        'typ'=>'JWT'    //类型
    );
    //使用HMAC生成信息摘要时所使用的密钥
    private static $key='s6i1cqmyg8+9er@g8tysdss09u*ni#f8twmy90,4tf&gh8dtsgx3jg!nf34_80pt';

    /**
     * 获取jwt token
     * @param array $payload jwt载荷   格式如下非必须
     * [
     *  'iss'=>'www.a.com',  //该JWT的签发者 (后端信息)
     *  'sub'=>'username',  //面向的用户 (用户信息)
     *  'aud'=>'client', //接收jwt的一方 (客户端信息)
     *  'iat'=>time(),  //签发时间
     *  'exp'=>time()+7200,  //过期时间
     *  'nbf'=>time()+60,  //该时间之前不接收处理该Token
     *  'jti'=>md5(uniqid('JWT').time().rand(1,65536))  //该Token唯一标识
     * ]
     * @return bool|string
     */
    public static function getToken(array $data, $key='', $jwtSettings=[])
    {
        if ($key==''){
            $key=self::$key;
        }
        if(is_array($data))
        {
            $payload=[
                'iss'=>$_SERVER['HTTP_HOST'],  //该JWT的签发者
                'iat'=>time(),  //签发时间
                'exp'=>time()+(3600*2),  //过期时间,2小时,建议配合refresh_token自动更新token
                'nbf'=>time(),  //该时间之前不接收处理该Token
                'sub'=>'',  //面向的用户
                'aud'=>'',
                'jti'=>md5(uniqid('JWT'.mt_rand(10000,60000)).'t'.microtime(true).'r'.rand(10000,60000).'r'.rand(10000,60000)),  //该Token唯一标识
                'data'=>[] // 其实用户信息应该写在sub里
            ];

            if ($jwtSettings!==[]){
                $payload=array_merge($payload,$jwtSettings);
            }

            $payload['data']=$data;

            $base64header=self::base64UrlEncode(json_encode(self::$header,JSON_UNESCAPED_UNICODE));
            $base64payload=self::base64UrlEncode(json_encode($payload,JSON_UNESCAPED_UNICODE));
            $token=$base64header.'.'.$base64payload.'.'.self::signature($base64header.'.'.$base64payload,$key,self::$header['alg']);
            return $token;
        }else{
            return false;
        }
    }
    /**
     * 验证token是否有效,默认验证exp,nbf,iat时间
     * @param string $Token 需要验证的token
     * @return bool|string
     */
    public static function verifyToken(string $Token='', $key='')
    {
        if ($key==''){
            $key=self::$key;
        }
        if ($Token==''){
            return ['code'=>0,'msg'=>'不可为空'];
            // $Token=Request::instance()->header('token');
        }
        $tokens = explode('.', $Token);
        if (count($tokens) != 3)
            return ['code'=>0,'msg'=>'token格式不对'];
        list($base64header, $base64payload, $sign) = $tokens;
        //获取jwt算法
        $base64decodeheader = json_decode(self::base64UrlDecode($base64header), JSON_OBJECT_AS_ARRAY);
        if (empty($base64decodeheader['alg'])){
            return ['code'=>0,'msg'=>'缺失加密类型信息'];
        }
        //签名验证
        if (self::signature($base64header . '.' . $base64payload, $key, $base64decodeheader['alg']) !== $sign){
            return ['code'=>0,'msg'=>'验证失败'];
        }
        $payload = json_decode(self::base64UrlDecode($base64payload), JSON_OBJECT_AS_ARRAY);

        //签发时间大于当前服务器时间验证失败
        if (isset($payload['iat']) && $payload['iat'] > time()){
            return ['code'=>0,'msg'=>'签发时间大于服务器当前时间'];
        }
        //过期时间小于当前服务器时间验证失败
        if (isset($payload['exp']) && $payload['exp'] < time()){
            return ['code'=>0,'msg'=>'已过期'];
        }
        //该nbf时间之前不接收处理该Token
        if (isset($payload['nbf']) && $payload['nbf'] > time()){
            return ['code'=>0,'msg'=>'还未生效'];
        }

        // 签发者验证，验证域名，是否当前站点的或当前集群的业务域名，这里简单判断，从访问地址里提取域名进行判断。
        if (isset($payload['iss']) && $payload['iss']!=$_SERVER['HTTP_HOST']){
            return ['code'=>0,'msg'=>'签发者不对'];
        }



        $data=$payload['data'];
        unset($payload['data']);
        return ['code'=>1,'msg'=>'验证通过','setting'=>$payload,'data'=>$data];
    }


    /**
     * 验证token，二次封装，控制器里直接使用这个方法就行。
     * @return array|bool|string
     */
    public static function doVerifyToken($key='')
    {
//        $token=Request::instance()->header('token');
        if (!isset($_SERVER['HTTP_TOKEN'])){
            return ['code'=>0,'msg'=>'未检测到token'];
        }
        $token=$_SERVER['HTTP_TOKEN'];
        $r=self::verifyToken($token, $key);
        if ($r['code']==1){
            $data=$r['data'];
            $data['jti']=$r['setting']['jti'];
            return ['code'=>1,'data'=>$data,'setting'=>$r['setting'],'msg'=>'token正确'];
        }else{
            return $r;
        }
    }



    /**
     * base64UrlEncode   https://jwt.io/  中base64UrlEncode编码实现
     * @param string $input 需要编码的字符串
     * @return string
     */
    private static function base64UrlEncode(string $input)
    {
        return str_replace('=', '', strtr(base64_encode($input), '+/', '-_'));
    }
    /**
     * base64UrlEncode  https://jwt.io/  中base64UrlEncode解码实现
     * @param string $input 需要解码的字符串
     * @return bool|string
     */
    private static function base64UrlDecode(string $input)
    {
        $remainder = strlen($input) % 4;
        if ($remainder) {
            $addlen = 4 - $remainder;
            $input .= str_repeat('=', $addlen);
        }
        return base64_decode(strtr($input, '-_', '+/'));
    }
    /**
     * HMACSHA256签名   https://jwt.io/  中HMACSHA256签名实现
     * @param string $input 为base64UrlEncode(header).".".base64UrlEncode(payload)
     * @param string $key
     * @param string $alg   算法方式
     * @return mixed
     */
    private static function signature(string $input, string $key, string $alg = 'HS256')
    {
        $alg_config=array(
            'HS256'=>'sha256'
        );
        return self::base64UrlEncode(hash_hmac($alg_config[$alg], $input, $key,true));
    }


}
