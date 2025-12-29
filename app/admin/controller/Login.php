<?php
namespace app\admin\controller;

use app\admin\model\BindAdminRole;
use app\BaseController;
use app\common\controller\Alibaba;
use app\common\controller\JwtAuth;
use app\Request;
use think\facade\Db;
use app\admin\model\Site;
use app\admin\model\Dict;
use think\Session;
use app\common\util\captcha;

class Login extends AdminBaseController
{

    protected function initialize_pre()
    {
        $this->initialize_pre_data=[
            'jump'=>[
                'controllerJump'=>['checkTokenUser','checkAuth','checkSite'],
                'actionsJump'=>[]
            ]
        ];
    }


    public function index()
    {
        $GLOBALS['visitLog_note']='test';
        return errorJson()->options(['test'=>1]);
    }


    public function captcha()
    {
        $verify=(new captcha(['store'=>'captcha_login']))->create();
        $data=[
            'img'=>base64_encode($verify['img']),
            'token'=>$verify['token']
        ];
        return successJson($data);
    }


    public function login()
    {
        // 错误次数限制
        $logCount_ip=Db::name('visit_log')
            ->where('module','admin')
            ->where('controller','Login')
            ->where('action','login')
            ->where('ip',getClientIP())
            ->where('note','like','失败%')
            ->where('create_time','>',time()-3600)
            ->order('id desc')
            ->count();
        if ($logCount_ip>=5){
            errorJson('同一IP一小时内登录累计失败5次，请过会儿再试。')->send();
            exit;
        }

        // 获取站点信息
        if (!isset($_SERVER['HTTP_CLIENTDOMAIN'])){
            return errorJson('login.error(1):缺失参数');
        }else{
            $clentDomain=$_SERVER['HTTP_CLIENTDOMAIN'];
            $site=Db::name('site')->where("find_in_set('$clentDomain',domain_page)")->find();
            if (!$site){
                if (isset($_SERVER['HTTP_SITEID']) && isset($_SERVER['HTTP_SITESECRET'])){
                    $site=Db::name('site')
                        ->where('id',$_SERVER['HTTP_SITEID'])
                        ->where('siteSecret',$_SERVER['HTTP_SITESECRET'])
                        ->find();
                    if (!$site){
                        return errorJson('login.error(2):无对应站点');
                    }
                }else{
                    return errorJson('login.error(3):缺失认证参数，无法匹配站点');
                }
            }
        }

        // 检查用户密码
        $username=input('username/s');
        $password=input('password/s');
        $username=AES_decrypt($username,'L0g1nSys');
        $password=AES_decrypt($password,'L0g1nSys');
        $where['username']=$username;
        if ($site['id']!=1){ // 总后台页面可以登录子站账号，方便开发时测试
            $where['site_id']=$site['id'];
        }
        $where['status']=1;
        $where['delete_time']=null;
        $user=Db::name('admin')->where($where)->field('id,site_id,username,nickname,password,salt,mobile,headimg')->find();
        if (!$user || strlen($password)<6){
            $GLOBALS['visitLog']=[
                'note'=>'失败，账号或密码错误',
                'data'=>json_encode(['username'=>$username,'password'=>$password])
            ];
            return errorJson('账号或密码错误');
        }else{

            $GLOBALS['visitLog']=[
                'site_id'=>$user['site_id'],
                'user_id'=>$user['id'],
                'note'=>'成功',
                'data'=>json_encode(['username'=>$username,'password'=>substr($password,0,3).'***'])
            ];

            // 对比密码
            if (md5($password.$user['salt'])!=$user['password']){
                $GLOBALS['visitLog']['note']='失败，密码错误';
                return errorJson('账号或密码错误');
            }

            // 验证码，这里默认是站点1的设置，没有用子站点的设置
            $needCaptcha=$site['captcha'];
            if ($needCaptcha===1){
                $captcha_code=strtolower(input('captcha/s',''));
                $captcha_token=input('captcha_token/s','');
                if (!(new captcha(['store'=>'captcha_login']))->check($captcha_token,$captcha_code)){
                    $GLOBALS['visitLog']['note']='失败，验证码错误';
                    return errorJson('验证码错误或已过期');
                }
            }

            // 验证有无角色，生成token时会验证

            // 生成token
            $tokenInfo=$this->makeLoginToken($user['id']);
            if ($tokenInfo['code']==0){
                return errorJson($tokenInfo['msg']);
            }

            // 网站的一些配置信息
            $sysSetting=[
                'UI_iconfont'=>Dict::getValueByCode('sysSetting_UI_iconfont')
            ];
            return successJson('登录成功', ['token'=>$tokenInfo['data'],'user'=>$user,'sysSetting'=>$sysSetting]);
        }

    }

    public function makeLoginToken($uidOrUserinfo,$where=[])
    {
        if (is_array($uidOrUserinfo)){
            $user=array_get_members($uidOrUserinfo,'id,site_id,username,nickname,mobile,headimg,role_ids');
        }else{
            $user=Db::name('admin')
                ->where($where)
                ->where('id',$uidOrUserinfo)
                ->where('status',1)
                ->where('delete_time',null)
                ->field('id,site_id,username,nickname,mobile,headimg')
                ->find();
            if (!$user){
                return ['code'=>0,'msg'=>'用户不存在或未启用'];
            }
        }

        // 验证有无角色
        $roles=(new BindAdminRole())->getBindRoles($user['id']);
        if (count($roles)==0){
            return ['code'=>0,'msg'=>'账号无有效角色'];
        }

        $user['login_time']=time();
        $user['login_ip']=getClientIP();
        // 因为没有使用redis等缓存工具，就直接把token传到客户端，而不是把唯一标志传出去。
        $token['access_token'] = JwtAuth::getToken($user);
        $jwtSettings=[
            'exp'=>time()+(3600*24*30), // 30天
            'isRefreshToken'=>1
        ];
        // refresh_token里不应该存在太多信息，更新token时应该从库里读取信息做判断，比如用户是否被禁用
        $token['refresh_token'] = JwtAuth::getToken($user,'',$jwtSettings);
        return ['code'=>1,'data'=>$token];
    }


    public function checkToken(){
        $verifyToken=JwtAuth::doVerifyToken();
        if ($verifyToken['code']!=1){
            return errorJson('token无效',['reason'=>$verifyToken['msg']],500);
        }else{
            $this->base['token']=$verifyToken;
            $user=Db::name('admin')->where('id',$this->base['token']['data']['id'])->where('status',1)->where('delete_time','null')->find();
            if (!$user){
                return errorJson('账号已被停用或不存在',[],500);
            }else{
                $this->base['user']=$user;
            }

            $data=[];
            if (input('getMenu/d',0)==1){
                $IndexController=new Index($this->app);
                $data['menu']=$IndexController->getMenu(1);
            }
            $data['weakpass']=0;
            if (md5('123456'.$user['salt'])==$user['password']){
                $data['weakpass']=1;
            }
            $user=array_get_members($GLOBALS['base']['user'],'id,site_id,username,nickname,mobile,headimg,role_ids');
            $user['login_time']=time();
            $user['login_ip']=getClientIP();
            $data['user']=$user;
            $data['sysSetting']=[
                'UI_iconfont'=>Dict::getValueByCode('sysSetting_UI_iconfont')
            ];
            return successJson('token有效',$data);
        }
    }


    public function refreshToken()
    {
        // 因为没有使用redis等缓存工具，就直接把token传到客户端，而不是把唯一标志传出去。
        // 这里的refresh_token的数据部分跟access_token的一样，不应该这样，refresh_token应该只需要和用户有关联字段而不包含用户信息，防止被人拿来混用（在检查access_token时顺带检查下是否有refresh_token的isRefreshToken标记可以避免，但这不是最好的做法）。
        // makeLoginToken()需要可以指定参数，比如jti，如果用了缓存组件，这样token对应的缓存标识还能继续使用，否则刷新token会导致生成新的缓存标识，另外，刷新token也要更新缓存的过期时间。

        $verifyToken=JwtAuth::doVerifyToken();
        if ($verifyToken['code']!=1){
            return errorJson('refresh_token无效',['reason'=>$verifyToken['msg']],500);
        }else{
            if (input('uid/d',0)!=$verifyToken['data']['id'] || input('site_id/d',0)!=$verifyToken['data']['site_id']){
                return errorJson('refresh_token参数与信息不匹配',['reason'=>'refresh_token参数与信息不匹配'],500);
            }
            if (isset($verifyToken['setting']['isRefreshToken']) && $verifyToken['setting']['isRefreshToken']==1){
                // 生成token
                $where=[];
                $where[]=['site_id','=',$verifyToken['data']['site_id']];
                $tokenInfo=$this->makeLoginToken($verifyToken['data']['id'],$where);
                if ($tokenInfo['code']==0){
                    return errorJson($tokenInfo['msg']);
                }
                return successJson('token刷新成功', $tokenInfo['data']);
            }else{
                return errorJson('refresh_token格式错误',['reason'=>'refresh_token格式错误'],500);
            }
        }
    }


    public function getSiteInfo()
    {
        // 获取站点信息
        if (!isset($_SERVER['HTTP_CLIENTDOMAIN'])){
            return errorJson('login.error(1):缺失参数');
        }else{
            $clentDomain=$_SERVER['HTTP_CLIENTDOMAIN'];
            $site=Db::name('site')->where("find_in_set('$clentDomain',domain_page)")->find();
            if (!$site){
                if (isset($_SERVER['HTTP_SITEID']) && isset($_SERVER['HTTP_SITESECRET'])){
                    $site=Db::name('site')
                        ->where('id',$_SERVER['HTTP_SITEID'])
                        ->where('siteSecret',$_SERVER['HTTP_SITESECRET'])
                        ->find();
                    if (!$site){
                        return errorJson('login.error(2):无对应站点');
                    }
                }else{
                    return errorJson('login.error(3):缺失认证参数，无法匹配站点');
                }
            }
        }
        $info=array_get_members($site,'name,protocol_api,domain_api,title,keyword,logo,copyright,description,captcha');
        return successJson('',$info);
    }

}
