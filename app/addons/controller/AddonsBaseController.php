<?php
namespace app\addons\controller;

use app\addons\controller\test\Index;
use app\admin\model\BindAdminRole;
use app\BaseController;
use app\common\controller\JwtAuth;
use app\common\controller\RbacAuth;
use think\facade\Db;
use think\facade\Request;
use app\admin\controller\AdminBaseController;


class AddonsBaseController extends BaseController
{

    protected function initialize()
    {
        parent::initialize();

        // 插件信息，检查插件是否已安装
        $addonName = Request::param('addons');

        // [站点、应用、用户]信息获取


        // 插件的RBAC权限验证



    }

    public function plugin_enter()
    {
        define('__PluginRoot__',pathinfo(__FILE__)['dirname']);
        // require_once __PluginRoot__.'/config.php';

        $plus=input('plus','');
        $ps=input('ps','');
        if ($plus=='' || $ps==''){
            return errorJson('缺少参数[plus 或 ps]');
        }
        $psArr=explode('/',$ps);
        $action=array_pop($psArr);

        $controllerNamespace='addons\\'.$plus.'\\app\\'.$psArr[0].'\\controller\\'.$psArr[1];
        $controllerNamespace=str_replace('.','\\',$controllerNamespace);

        try{
            if (!file_exists(root_path().$controllerNamespace.'.php')){
                throw new \Exception('插件控制器不存在');
            }
            if (class_exists($controllerNamespace)==false){
                throw new \Exception("控制器中 {$psArr[2]} 类 不存在，请检查命名空间和类名");
            }else{
                $controller=new $controllerNamespace($this->app);
                if (method_exists($controller,$action)==false){
                    throw new \Exception("控制器中 $action 方法 不存在");
                }else{
                    $r=$controller->$action();
                    return $r;
                }
            }
        }catch (\Exception $e){
            return errorJson($e->getMessage());
        }

    }


}
