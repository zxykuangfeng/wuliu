<?php

declare (strict_types = 1);

namespace app\common\middleware;

use Closure;
use think\Config;
use think\Request;
use think\Response;

/**
 * 跨域请求支持
 */
class AllowCrossDomain
{
    protected $cookieDomain;

    protected $header;

    public function __construct(Config $config)
    {
        $this->header['Access-Control-Allow-Origin']=env('AllowCrossDomain.Origin', '*');
        $this->header['Access-Control-Allow-Credentials']=env('AllowCrossDomain.Credentials', 'true');
        $this->header['Access-Control-Max-Age']=env('AllowCrossDomain.MaxAge', 1800);
        $this->header['Access-Control-Allow-Methods']=env('AllowCrossDomain.Methods', 'GET, POST, PATCH, PUT, DELETE, OPTIONS');
        $this->header['Access-Control-Allow-Headers']=env('AllowCrossDomain.Headers', 'Authorization, Content-Type, If-Match, If-Modified-Since, If-None-Match, If-Unmodified-Since, X-CSRF-TOKEN, X-Requested-With, Token, ClientDomain, SiteId, SiteSecret');

        $this->cookieDomain = $config->get('cookie.domain', '');
    }

    /**
     * 允许跨域请求
     * @access public
     * @param Request $request
     * @param Closure $next
     * @param array   $header
     * @return Response
     */
    public function handle($request, Closure $next, ? array $header = [])
    {
        $header = !empty($header) ? array_merge($this->header, $header) : $this->header;

        if (!isset($header['Access-Control-Allow-Origin'])) {
            $origin = $request->header('origin');

            if ($origin && ('' == $this->cookieDomain || strpos($origin, $this->cookieDomain))) {
                $header['Access-Control-Allow-Origin'] = $origin;
            } else {
                $header['Access-Control-Allow-Origin'] = '*';
            }
        }

        foreach ($header as $key=>$v){
            header($key.': '.$v); // 在执行控制器之前就设置好header
        }

        return $next($request);
//        return $next($request)->header($header);// 这种设置header其实是后置功能，在控制器返回之后才会执行，中途出错无法正常返回响应到跨域端
    }
}
