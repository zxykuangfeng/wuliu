/******************** polyfill 检测浏览器兼容性 ********************/
checkCompatibility();
function checkCompatibility(){
    // 想办法学一下polyfill的使用，自动兼容
    // polyfill.min.js  polyfill.io/v3/   https://github.com/Financial-Times/polyfill-service
    // check_Object_create();
}


/******************** 加载自定义函数 ********************/


/******************** 加载静态文件 ********************/
doLoadStaticFiles();
function doLoadStaticFiles(){
    // 全局样式
    loadFile_write({src:"/static/adminStatic/css/common/common.css"});

    // iconfont图标
    let sysSetting=localStorage.getItem('sysSetting');
    if (sysSetting){
        sysSetting=JSON.parse(sysSetting);
        if (sysSetting.UI_iconfont){
            loadFile_write({src:sysSetting.UI_iconfont});
        }
    }

    // jquery
    loadFile_write({src:"/static/common/js/jquery-1.9.1.min.js"});

    // vue
    loadFile_write({src:"/static/common/js/vue/2.7.14/vue.js"});
    loadFile_write({src:"/static/common/js/httpVueLoader/1.4.2/httpVueLoader.js"});

    // element-ui
    loadFile_write({src:"/static/common/ui/element-ui/2.15.13/index.css"});
    loadFile_write({src:"/static/common/ui/element-ui/2.15.13/index.js"});

    // localStorageManager.js
    loadFile_write({src:"/static/adminStatic/js/utils/localStorageManager.js"});

    // axios
    loadFile_write({src:"/static/common/js/axios/0.22.0/axios.min.js"});

    // request.js
    loadFile_write({src:"/static/adminStatic/js/utils/request.js"});

    // httpClient.js
    loadFile_write({src:"/static/adminStatic/js/common/httpClient.js"});

    // viewer.js
    loadFile_write({src:"/static/common/js/viewer/viewer.min.css"});
    loadFile_write({src:"/static/common/js/viewer/viewer.min.js"});

    // xlsx.js
    loadFile_write({src:"/static/common/js/sheetjs/xlsx.core.min.js"});

}


/******************** 加载配置 ********************/

loadFile_write({
    src:"/static/adminStatic/js/common/config.js",
    onload:"initAfterLoadConfig();"
});

function initAfterLoadConfig() {
    init(); // 加载完所有静态文件和配置文件后开始执行初始化
}

/******************** 初始化 ********************/

function init() {
    init_globalVariables(); // 初始化_全局变量
    init_setLocalStorage(); // 初始化_设置本地存储
}

/****** 初始化_全局变量 ******/
/**
 * window.layer;   admin.html中消息提示组件，继承到子页面
 * window.layui;   layui，子页面没有就从admin.html中继承
 * window.ls;   localStorage管理器
 * window.config;   全局配置
 * window.http;   后台网络访问组件，已封装拦截器自动处理token与异常
 * app;   页面上vue实列统一用app命名
 *
 */
function init_globalVariables(){
    if (window.top.layer!=undefined){
        window.layer=window.top.layer;
    }
    if (window.layui==undefined){
        window.layui=window.top.layui;
    }
    window.config = new Config();
    window.ls = new localStorageManager();
    window.http = new httpClient();
}

/****** 初始化_设置本地存储 ******/
function init_setLocalStorage() {
    ls.set('config',config);
    ls.set('domain',config.domain);
}



/**************************************** 通用函数 ****************************************/

/******************** public ********************/

/**
 * 判断当前浏览器是否支持ES6、VUE
 */
function isSupportES6() {
    if (!'defineProperty' in Object) {
        console.log('当前浏览器不支持Vue');
        return;
    }else{
        var  arrowFunction ="var t = () => {};";
        try{
            var f = new Function(arrowFunction);
        }catch (e){
            console.log("当前浏览器不支持ES6 ");
            return;
        }
    }
    console.log('当前浏览器支持es6');
}

/**
 * 判断字符串是否为数字
 */
function isNumber(value) {
    return !Number.isNaN(Number(value))
}

/**
 * 获取url中的参数
 * @param name
 * @param url
 * @returns {Object|string|any}
 */
function getUrlParams(name='',url=location.search) {
    // let reg = `(^|&)${name}=([^&]*)(&|$)`;
    // let r = window.location.search.substr(1).match(reg);
    // if (r != null) return decodeURIComponent(r[2]); return null;

    let matchType = function(value){
        // return /^([1-9][0-9]*\.?|0\.)\d*$/.test(value)?value*1:value;
        try{
            // 对象类型需要用{"a":1}这种格式才能被解析，key必须加双引号，数组内的字符串也需要用双引号，推荐使用JSON.stringify()格式化
            value=JSON.parse(value);
        }catch(e){}
        return value;
    };

    // let url = location.search; //获取url中"?"符后的字串
    let theRequest = new Object();
    if (url.indexOf("?") != -1) {
        let str = url.substr(1);
        let strs = str.split("&");
        for(let i = 0; i < strs.length; i ++) {
            theRequest[strs[i].split("=")[0]]=decodeURIComponent(strs[i].split("=")[1]);
        }
    }
    if (name!=''){
        if(theRequest[name]!=undefined){
            return matchType(theRequest[name]);
        }else{
            return '';
        }
    }
    for (let i in theRequest){
        theRequest[i]=matchType(theRequest[i]);
    }
    return theRequest;
}

function isExitsVariable(variableName) {
    try {
        if (typeof(eval(variableName)) == "undefined") {
            // console.log("已声明变量,但未初始化");
            return false;
        } else {
            // console.log("已声明变量,且已经初始化");
            return true;
        }
    } catch(e) {
        // console.log("未声明变量");
    }
    return false;
}

function isExitsFunction(funcName) {
    try {
        if (typeof(eval(funcName)) == "function") {
            return true;
        }
    } catch(e) {}
    return false;
}

function cloneObject(obj) {
    // 克隆对象，也可用es6的Object.create
    if(obj === null) return null
    if(typeof obj !== 'object') return obj;
    if(obj.constructor===Date) return new Date(obj);
    if(obj.constructor === RegExp) return new RegExp(obj);
    var newObj = new obj.constructor ();  //保持继承链
    for (var key in obj) {
        if (obj.hasOwnProperty(key)) {   //不遍历其原型链上的属性
            var val = obj[key];
            newObj[key] = typeof val === 'object' ? arguments.callee(val) : val; // 使用arguments.callee解除与函数名的耦合
        }
    }
    return newObj;
}

function check_Object_create() {
    if(!Object.create){
        Object.create = function(prototype){
            function Func(){}
            Func.prototype = prototype;
            var obj = new Func();
            return obj;
        }
    }
}

function getDomain(type='all') {
    let domain='';
    switch (type) {
        case "all":
            domain=window.location.protocol+'//' + window.location.host;
            break;
        case "protocol":
            domain=window.location.protocol.split(':')[0];
            break;
        case "hostname":
            // 域名
            domain=document.location.hostname;
            break;
        case "host":
            // 域名+端口
            domain=document.location.host;
            break;
        case "port":
            domain=window.location.host.split(':')[1];
            break;
    }
    return domain;
}

// 打开新标签页
function openTabsPage(url,title,encode=true) {
    if (layui && layui.index){
        if (encode){
            let urlArr=url.split('?');
            if (urlArr[1]){
                // encodeURI不会对等于号转码，encodeURIComponent会对等于号转码，复杂参数最好还是传递之前就手动转码且encode设为false。
                urlArr[1]=encodeURI(urlArr[1]);
                url=urlArr[0]+'?'+urlArr[1]
            }
        }
        layui.index.openTabsPage(url,title);
        return true;
    }else{
        return false;
    }
}

function timestampToTime(timestamp) {
    if ((timestamp+'').length==10){
        timestamp=timestamp*1000;
    }
    var date = new Date(timestamp);
    var Y = date.getFullYear() + '-';
    var M = (date.getMonth()+1 < 10 ? '0'+(date.getMonth()+1) : date.getMonth()+1) + '-';
    var D = (date.getDate()<10?'0'+date.getDate():date.getDate()) + ' ';
    var h = (date.getHours()<10?'0'+date.getHours():date.getHours()) + ':';
    var m = (date.getMinutes()<10?'0'+date.getMinutes():date.getMinutes()) + ':';
    var s = (date.getSeconds()<10?'0'+date.getSeconds():date.getSeconds());
    return Y+M+D+h+m+s;
}

function downloadFileWithUrl (url, fileName) {
    const elink = document.createElement('a');
    elink.href = url;
    elink.setAttribute('download', fileName);
    elink.style.display = 'none';
    document.body.appendChild(elink);
    setTimeout(() => {
        elink.click();
        document.body.removeChild(elink)
    }, 50)
}

/******************** 动态加载js、css文件 ********************/
// 这种故障率高，有时候还没加载完vue就执行报错找不到配置信息。
function loadJs_element(option={src:'',callback:function(){},async:true,cache:true}){
    let js= document.createElement("script");
    js.type = "text/javascript";
    js.src = option.src;
    if (option.cache==false){
        js.src=js.src+"?r="+Math.random();
    }
    if (option.async==false){
        js.async = false;// 按顺序加载，不异步执行。
    }
    js.onload = js.onreadystatechange = function() {
        if (!this.readyState || this.readyState === "loaded" || this.readyState === "complete" ) {
            if (option.callback){
                option.callback();
            }
            js.onload = js.onreadystatechange = null;
        }
    };
    document.getElementsByTagName("head")[0].appendChild(js);
}

// 这种故障率低，文件标签会添加在head，加载完才会渲染body。
function loadFile_write(option={src:'',onload:'',cache:true}){
    let srcArr=option.src.split('.');
    let Header='';
    let Footer='';
    let src='';
    let onload = " ";
    if (option.hasOwnProperty('onload')){
        onload=" onload='"+option.onload+"'";
    }
    if (option.cache==false){
        option.src=option.src+"?r="+Math.random();
    }

    switch(srcArr[srcArr.length-1]){
        case 'js':
            Header = "<script type='text/javascript' ";
            Footer = "></script>";
            src="src='"+option.src+"'";
            break;
        case 'css':
            Header = "<link rel='stylesheet' ";
            Footer = ">";
            src="href='"+option.src+"'";
            break;
        default:
            return;
    }

    document.write(Header + src + onload + Footer);
}

/******************** cookie操作 ********************/
function setCookie(cname, cvalue, exdays) {
    var d = new Date();
    d.setTime(d.getTime() + (exdays*24*60*60*1000));
    var expires = "expires="+d.toUTCString();
    document.cookie = cname + "=" + cvalue + "; " + expires + "; Path=/;";
}

function getCookie(cname) {
    var name = cname + "=";
    var ca = document.cookie.split(';');
    for(var i=0; i<ca.length; i++) {
        var c = ca[i];
        while (c.charAt(0)==' '){
            c = c.substring(1);
        }
        if (c.indexOf(name) == 0){
            return c.substring(name.length, c.length);
        }
    }
    return "";
}

function delCookie(name) {
    setCookie(name, "", -1);
}

function clearCookies(){
    let keys = document.cookie.match(/[^ =;]+(?==)/g);
    if (keys) {
        for (var i = keys.length; i--;) {
            // 清除当前域名下的,例如：m.a.cn
            document.cookie = keys[i] + '=0;path=/;expires=' + new Date(0).toUTCString();
            // 清除当前域名下的，例如 .m.a.cn
            document.cookie = keys[i] + '=0;path=/;domain=' + document.domain + ';expires=' + new Date(0).toUTCString();
            // 清除一级域名下的或指定的，例如 .a.cn
            document.cookie = keys[i] + '=0;path=/;domain=ratingdog.cn;expires=' + new Date(0).toUTCString();
        }
    }
}


/******************** localStorage操作 ********************/
// 已封装成 localStorageManager.js ，在初始化全局变量时创建实例'ls'


/**************************************** 业务相关，非通用 ****************************************/

/******************** token操作 ********************/
function setToken(token) {
    ls.set("token",token);
    if (config.saveTokenToCookie==true){
        setCookie('token',token,30);
    }
}

function getToken() {
    let token=localStorage.getItem('token');
    if (config.saveTokenToCookie==true){
        if (token=='' || token==null || token==undefined){
            token=getCookie('token');
        }
    }
    return token;
}

function delToken() {
    localStorage.removeItem('token');
    if (config.saveTokenToCookie==true){
        delCookie('token');
    }
}

function setRefreshToken(token) {
    ls.set("refresh_token",token);
    if (config.saveTokenToCookie==true){
        setCookie('refresh_token',token,30);
    }
}

function getRefreshToken() {
    let refresh_token=localStorage.getItem('refresh_token');
    if (config.saveTokenToCookie==true){
        if (refresh_token=='' || refresh_token==null || refresh_token==undefined){
            refresh_token=getCookie('refresh_token');
        }
    }
    return refresh_token;
}

function delRefreshToken() {
    localStorage.removeItem('refresh_token');
    if (config.saveTokenToCookie==true){
        delCookie('refresh_token');
    }
}

function refreshToken(userOpts={resendRequest:true, http_request_backup_info:{}}) {
    // 在打开页面多个请求并发且token过期时，会连续生成多个token和refresh_token

    let opts={
        resendRequest:true,
        http_request_backup_info:{}
    };
    for(let k in userOpts){
        opts[k]=userOpts[k];
    }

    let gotoLogin=function(){
        localStorage.clear();
        clearCookies();
        showMsg({
            msg:'请重新登陆',
            type:'error',
            onClose: function () {
                parent.location.href=config.baseDir+'login.html';
            },
            onError: function (){
                parent.location.href=config.baseDir+'login.html';
            }
        });
    };

    let refresh_token=getRefreshToken();

    if (refresh_token=='' || refresh_token==undefined){
        gotoLogin();
        return;
    }

    let success = function(res){
        if (opts.resendRequest){
            // 重新发送客户端的操作请求
            http.resendRequest(opts.http_request_backup_info);
        }

    };

    let option = {
        baseURL: config.apiBaseUrl,
            headers: {
                'Token': refresh_token,
                'Accept': 'application/json'
            },
        catch: function(error){
            console.log('错误',error);
            showMsg({
                msg:'错误:'+error,
                type:'error',
                onClose: function(){
                    // 弹出询问框是否要重新登录试试。
                    // location.href='/';
                }
            });
        },
        then: function(response){
            let data=response.data;
            if (data.code==undefined || data.code!=200 || data.data==undefined || data.data.access_token==undefined || data.data.refresh_token==undefined){
                gotoLogin();
            }else{
                if (data.data.access_token!=undefined){
                    setToken(data.data.access_token);
                    setRefreshToken(data.data.refresh_token);
                    this.success();
                }
            }
        }
    };

    let userinfo=localStorage.getItem("user");
    if (userinfo=='' || userinfo==undefined){
        gotoLogin();
        return;
    }
    let userinfoObj=JSON.parse(userinfo);
    let data={
        uid: userinfoObj.id,
        site_id: userinfoObj.site_id
    };

    http._post('/admin/Login/refreshToken',data,success,option);
}


/******************** 消息提示 ********************/
function showMsg(msgOrOption,type='success'){
    let option={};
    if ((typeof msgOrOption) == 'string'){
        option.message = msgOrOption;
        option.type = type;
    }else if ((typeof msgOrOption) == 'object'){
        option = msgOrOption;
        if (msgOrOption.msg==undefined && msgOrOption.message==undefined){
            console.log('showMsg() 消息内容不能为空');
            return false;
        }else{
            if (msgOrOption.message!=undefined){
                option.message=msgOrOption.message;
            }else{
                option.message=msgOrOption.msg;
            }
        }
    }else{
        console.log('showMsg() 调用方式错误');
        return false;
    }

    let onClose=function () {};

    option.type = option.type!=undefined?option.type:'success';
    option.duration = option.duration!=undefined?option.duration:2000;
    option.onClose = option.onClose!=undefined?option.onClose:onClose;
    option.offset = 20;

    if ((typeof option.message)!='string'){
        console.log('showMsg() 消息内容只能是字符串格式');
        return false;
    }
    if (['success','warning','info','error'].indexOf(option.type)==-1){
        console.log('showMsg() 消息类型错误');
        return false;
    }

    // 需要注意初始化vue实例时用var，这样可以覆盖id为app的dom
    if (window.parent.app!==undefined && window.parent.app.$message!=undefined){
        window.parent.app.$message(option);
        return true;
    }

    if (window.parent.layer!==undefined) {
        window.layer=window.parent.layer;
        let iconArr={success:1,warning:3,info:0,error:2};
        let icon=iconArr[option.type];
        window.parent.layer.msg(option.message, {icon: icon, time: option.duration}, option.onClose);
        return true;
    }

    if (option.onError!=undefined){
        option.onError();
        return true;
    }else{
        console.log('showMsg() error','可能是页面上没有加载elementui和layui');
        alert(option.message);
        return false;
    }

}


/******************** 自定义组件 ********************/

function vue_components(componentName) {
    let components={
        workflowAct: '/admin/views/components/workflow/act.vue',
        userSelector: '/admin/views/components/user/userSelector.vue',
        deptSelector: '/admin/views/components/user/deptSelector.vue',
        listPageDetail: '/admin/views/components/listPage/detail.vue',
    };
    if (components[componentName]){
        return httpVueLoader(components[componentName]);
    }else{
        throw '未定义此组件：'+componentName;
    }
}
