<?php

declare (strict_types = 1);

namespace app\admin\middleware;

use app\Request;
use Closure;
use think\App;
use think\Response;
use think\facade\Db;

/**
 * 后台操作日志
 */
class ActionLog
{
    /*
     * 可以在控制器中创建 $GLOBALS['visitLog'] 更改日志信息
     * 只需要修改备注可以使用 $GLOBALS['visitLog_note']
     * */

    public function handle(Request $request, Closure $next)
    {
        // 处理用户操作
        $response = $next($request);// 后置中间件

        // 记录日志
        try{
            if ($request->method()=='OPTIONS'){
                // 不记录OPTIONS
                return $response;
            }

            if (isset($GLOBALS['base']['site'])){
                if (isset($GLOBALS['base']['site']['visitlog']) && $GLOBALS['base']['site']['visitlog']==0){
                    return $response;
                }
            }

            $data=json_encode(input(),JSON_UNESCAPED_UNICODE);

            $visitLog=[
                'site_id'=>isset($GLOBALS['base']['site']['id'])?$GLOBALS['base']['site']['id']:0,
                'user_id'=>isset($GLOBALS['base']['token']['data']['id'])?$GLOBALS['base']['token']['data']['id']:0,
                'url'=>strlen($request->url())>255?substr($request->url(),0,255):$request->url(),
                'module'=>\think\facade\App::initialize()->http->getName(),
                'controller'=>$request->controller(),
                'action'=>$request->action(),
                'method'=>$request->method(),
                'data'=>$data!='[]'?$data:'',
                'ip'=>getClientIP(),
                'browser'=>getBrowse(),
                'user_agent'=>$_SERVER['HTTP_USER_AGENT'],
                'datetime'=>date('Y-m-d H:i:s'),
                'create_time'=>time()
            ];

            if (isset($GLOBALS['visitLog_note'])){
                $visitLog['note']=$GLOBALS['visitLog_note'];
            }
            if (isset($GLOBALS['RbacAuth_nowrule'])){
                if (isset($GLOBALS['RbacAuth_nowrule']['name'])){
                    $visitLog['action_name']=$GLOBALS['RbacAuth_nowrule']['name'];
                }
            }else{
                $actionName=Db::name('rule')
                    ->where([
                        'module'=>$visitLog['module'],
                        'controller'=>$visitLog['controller'],
                        'action'=>$visitLog['action']
                    ])
                    ->value('name');
                $visitLog['action_name']=$actionName;
            }
            if (isset($GLOBALS['visitLog']) && is_array($GLOBALS['visitLog'])){
                $visitLog=array_merge($visitLog, $GLOBALS['visitLog']);
            }

            Db::name('visit_log')->insert($visitLog);
        }catch (\Exception $e){
            // return errorJson('日志记录失败，请联系管理员。');
        }

        // 返回响应
        return $response;
    }




}
