<?php
namespace app\common\util;

use Gregwar\Captcha\CaptchaBuilder;
use Gregwar\Captcha\PhraseBuilder;
use think\facade\Cache;

class captcha{

    public $options;

    public function __construct($options=[])
    {
        $this->options=[
            'store'=>'captcha',
            'expire'=>60,
            'clear_probability'=>500,
            'builderStrings'=>'23456789ABCDEFGHJKMNPQRSTUVWXYZabcdefghjkmnpqrsturwxyz',
            'length'=>4
        ];
        $this->options=array_merge($this->options,$options);
    }


    /**
     * 创建验证码
     * @param string $business 业务名（用于隔离业务，防止验证码混用欺骗，也可以配置缓存的store目录来隔离）
     * @param int $uid
     * @return mixed
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public function create($business='login',$uid=0)
    {
        if (rand(1,$this->options['clear_probability'])==1){
            Cache::store($this->options['store'])->clear();
        }
        $phraseBuilder=new PhraseBuilder($this->options['length'],$this->options['builderStrings']);
        $builder=new CaptchaBuilder(null, $phraseBuilder);
        $builder->setBackgroundColor(rand(150,240),rand(150,240),rand(150,240));
        $builder->build();
        $code=$builder->getPhrase();
        $token=md5(uniqid('verify').rand(10000,999999999).$code);
        Cache::store($this->options['store'])->set($business.'-uid'.$uid.'-'.$token,strtolower($code));
        $verify['token']=$token;
        $verify['img']=$builder->get();
        return $verify;
    }


    /**
     * 核销验证码
     * @param $token
     * @param $code
     * @param string $business
     * @param int $uid
     * @return bool
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public function check($token,$code,$business='login',$uid=0)
    {
        if (trim($token)=='' || trim($code)==''){
            return false;
        }

        if (Cache::store($this->options['store'])->has($business.'-uid'.$uid.'-'.$token)){
            if (Cache::store($this->options['store'])->get($business.'-uid'.$uid.'-'.$token)==$code){
                Cache::store($this->options['store'])->delete($business.'-uid'.$uid.'-'.$token);
                // 如果验证码没有被使用一直在缓存中，被人记录了token和验证码，然后在其它验证处替换使用，此时无法区分验证码合法性
                // 解决办法：生成验证码时多一项参数，场景(业务)，登录验证码只能用于登录场景。登录后生成的验证码都跟jwt的jti标识符绑定，类似于session机制，直接判断值，而不是从缓存里读取验证码信息比对，这种注意，每个场景的key要不同。
                // 总结：校验验证码要有多个参数，1、验证码值；2、场景；3、用户信息标志；4、验证码token；5、过期时间；
                // 实际上图片验证码不需要这么严格，因为图片验证码是防机器人操作，如果机器人能识别图片验证码，多处使用都是一样会被识别。
                // 手机短信验证码主要是为了安全，更需要考虑这些问题。手机验证码可以规定唯一性，5分钟内多次触发发送的验证码都一样或5分钟之内只能发1次，要么不用过期，要么使用作废，但场景值和用户标识是必须绑定的，防止业务混用造成欺骗事故。
                // 还有种方案可以测试看看，只要用户登录进系统后，验证码不需要绑定业务名，只需要绑定用户标识，每次生成的验证码都是用同样的token，每次生成新验证码就覆盖之前的验证码，保持唯一性。
                return true;
            }else{
                return false;
            }
        }else{
            return false;
        }
    }
    
    
    
    
}
