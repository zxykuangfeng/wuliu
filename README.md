JamyAdmin后台
===============
[作者博客](http://www.imjamy.com)

## 环境要求

> PHP 7.4+

> php mysqli 拓展

> php fileinfo 拓展

> php imagick 拓展

> Mysql 5.6+
>
## 组件
后端：ThinkPHPV6.0

前端：Vue + ElementUI + Layui + axios

## 安装
1、创建好站点与数据库

2、直接浏览域名，进入安装页面。

## 文档

[TP6 完全开发手册](https://www.kancloud.cn/manual/thinkphp6_0/content)

## 使用说明

##### 【配置】
后端 .env 需要配置 数据库、跨域域名
前端 配置文件 ，复制对应应用下的静态文件进行修改 config.js/common.js ，如 static/adminStatic/js/common/config.js.tpl 复制改成 config.js

##### 【使用】
1、配置短信模板预设参数
app\common\functions.php -> sendSms()
app\common\controller\Alibaba.php -> sms_sendSMS()

2、如果跨域，不要用session，防止被谷歌内核安全协议禁掉跨域cookie

3、在localStorage不稳定的环境里，可以把token存在cookie里，发送请求前读取cookie加到协议头里。
注意：Chrome只支持在线网站的cookie的读写操作，对本地html的cookie操作是禁止的。config.js中saveTokenToCookie需要设置为false

4、目前使用到的模块是admin、wx，api和index内控制器不是拿来即用，需要参考wx模块，test是测试代码用的。

5、saas模式使用模型“全局查询范围”进行站点分离，在用模型执行保存更新的操作前先用find一下定位记录，不然操作的不是模型方法。

6、验证码正常有过期的缓存文件，默认以五百分之一的概率清空对应的缓存池

7、localStorage 操作已被封装好，全局变量'ls'对象，方便调用数据。 ls.set(),ls.get(),ls.del(),ls.clear(),ls.data ,其中ls.data实时更新

8、目前上传接口不支持多文件上传

##### 【数据库字段说明】
1、site_id:站点id

2、uid:创建者id