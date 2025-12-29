<?php
namespace app\admin\controller;

use app\admin\model\BindAdminRole;
use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\RbacAuth;
use think\facade\Db;
use think\facade\Request;

class AdminBaseController extends BaseController
{

    /****************************** 属性 ******************************/
    public $initialize_pre_data=[
        'jump'=>[
            'controllerJump'=>[], // 控制器全局跳过某些检测
            'actionsJump'=>[] // 某个方法跳过某些检测
        ]
    ];

    public $base=['site'=>['id'=>1],'token'=>['data'=>[]],'roles'=>[],'user'=>[]];
    public $service;
    public $model;

    /****************************** 初始化 ******************************/

    protected function initialize()
    {
        parent::initialize();
        $this->initialize_pre();
        $this->checks();

        $GLOBALS['base']=$this->base;
        $GLOBALS['thisApp']=$this->app;
        $GLOBALS['flow']=['helper'=>0];
    }

    /****************************** 权限控制 ******************************/

    /**
     * 给子类继承做一些前置初始化
     * 有些子类需要跳过一些检查，可以在这里面进行设置
     */
    protected function initialize_pre()
    {}

    protected function checks()
    {
        $this->checkTokenUser(); // 获取 token、user
        $this->checkSite(); // 获取 site
        $this->checkAuth();// 获取 roles
    }

    // 是否需要检测
    protected function isNeedCheck($name)
    {
        if (isset($this->initialize_pre_data['jump'])){
            $conf=$this->initialize_pre_data['jump'];
        }else{
            return true;
        }
        if (isset($conf['controllerJump'])){
            if (in_array($name,$conf['controllerJump'])){
                return false;
            }
        }
        $action=request()->action();
        if (isset($conf['actionsJump'][$action])){
            if (in_array($name,$conf['actionsJump'][$action])){
                return false;
            }
        }
        return true;
    }

    // 检测站点信息
    protected function checkSite()
    {
        if ($this->isNeedCheck('checkSite')==false){
            return;
        }

        $site['id']=$this->base['user']['site_id'];
        $site['status']=1;
        $siteInfo=Db::name('site')->where($site)->where('delete_time','null')->find();
        if (!$siteInfo){
            errorJson('站点信息不存在或已关闭',[],501)->send();
            exit;
        }
        $this->base['site']=$siteInfo;
    }


    // 检测用户信息
    protected function checkTokenUser()
    {
        if ($this->isNeedCheck('checkTokenUser')==false){
            return;
        }

        $verifyToken=JwtAuth::doVerifyToken();
        if ($verifyToken['code']!=1){
            errorJson('token无效',['reason'=>$verifyToken['msg']],501)->send();
            exit;
        }else{
            // 检测ip，token里的ip与当前ip是否一致，不一致就需要客户端刷新token，如果客户端没有refresh_token那说明token可能被盗用
            if ($verifyToken['data']['login_ip']!=getClientIP()){
                errorJson('ip变动，请刷新token',[],500)->send();
                exit;
            }
            if (isset($verifyToken['setting']['isRefreshToken']) && $verifyToken['setting']['isRefreshToken']==1){
                errorJson('真聪明，可是refresh_token不是这样用的',[],501)->send();
                exit;
            }

            $this->base['token']=$verifyToken;
            $user=Db::name('admin')->where('id',$this->base['token']['data']['id'])->where('status',1)->where('delete_time','null')->find();
            if (!$user){
                errorJson('账号已被停用',[],501)->send();
                exit;
            }else{
                $this->base['user']=$user;
            }
        }
    }

    // 检测操作权限，依赖 checkTokenUser(), 用到user信息
    protected function checkAuth()
    {
        if ($this->isNeedCheck('checkAuth')==false){
            return;
        }
        $bind=new BindAdminRole();
        $role_ids=$bind->getBindRoleIds($this->base['user']['id']);
        $ret=RbacAuth::verify($role_ids);

        if ($ret['code']!=1){
            $module=\think\facade\App::initialize()->http->getName(); // $this->app->http->getName();
            if ($module=='addons'){
                // 插件应用不在主程序上验证权限
                return;
            }
            errorJson('对不起，您无此操作权限',['reason'=>$ret['msg']])->send();
            exit;
        }

        $this->base['roles']=$ret['roles'];
        $this->base['user']['isSuperAdmin']=$ret['isSuperAdmin'];
        $this->base['user']['role_ids']=$ret['role_ids'];
    }


    /****************************** 基类方法 ******************************/

    /******************** 自动调用服务里的方法 ********************/
    public function __call($name,$arguments) {

        if ($this->service){
            if (method_exists($this->service,$name)){
                $rf=new \ReflectionClass(get_class($this->service));
                $doc=$rf->getMethod($name)->getDocComment();
                $docArr=parseDocComment($doc);
                if (isset($docArr['openApi'])){
                    return $this->service->$name();
                }else{
                    return errorJson('接口未开放');
                }
            }else{
                return errorJson('接口不存在');
            }
        }else{
            return errorJson('服务不存在');
        }

    }

    /******************** CURD ********************/

    public function getInfo()
    {
        return $this->service->getInfo();
    }

    public function getList()
    {
        return $this->service->getList();
    }

    public function addInfo()
    {
        return $this->service->addInfo();
    }

    public function updateInfo()
    {
        return $this->service->updateInfo();
    }

    public function deleteInfo()
    {
        return $this->service->deleteInfo();
    }

    public function batchDelete()
    {
        return $this->service->batchDelete();
    }

    public function opLog($data)
    {
        $data['uid'] = isset($data['uid']) ? $data['uid'] : gv('user.id');
        $data['udeptid'] = isset($data['udeptid']) ? $data['udeptid'] : gv('user.dept_id');
        $data['create_time'] = date('Y-m-d H:i:s');
        Db::name('op_log')->insert($data);
    }

    protected function insertWorkDept($mid,$deptids,$type)
    {
        Db::name('work_dept')->where(['mid' => $mid,'type' => $type])->update([
            'delete_time' => time()
        ]);
        $data = [];
        $time = time();
        foreach($deptids as $deptid){
            $data[] = [
                'mid' => $mid,
                'type' => $type,
                'deptid' => $deptid,
                'create_time' => $time
            ];
        }
        Db::name('work_dept')->insertAll($data);
    }
}
