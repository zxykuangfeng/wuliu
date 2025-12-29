/**
 * 客户端的common.js尽量简单，不拆成模块，防止缓存不更新，太分散难刷新。
 */

/******************** 加载配置 ********************/

/****** config start******/

var config={
    siteId: 2,
    siteSecret: 'c2q5m1y7g4y3s8d0s6s',
    domain: getDomain(), // 前台域名
    apiBaseUrl: getApiBaseUrl(),
    baseDir: '/wx/',
    wxInfo:{
        appid: 'wxa635c29370357340',
    },
    saveTokenToCookie: true,
};

/****** config end******/


/******************** 初始化 ********************/
init();

function init() {
    if (window.layer==undefined){
        if (parent.layer!=undefined){
            window.layer=parent.layer;
        }
    }
    localStorage.setItem('config', JSON.stringify(config));
    localStorage.setItem('domain', config.domain);
}

/******************** 子站点 信息初始化 ********************/

function getApiBaseUrl(){

}


/******************** public ********************/
const jsHeader = "<script type='text/javascript' src='";
const jsFooter = "'></script>";


/******************** axios封装 ********************/
document.write(jsHeader + "/static/common/js/axios/0.22.0/axios.min.js" + jsFooter);

const http = {
    get: function (url, params, success) {
        return doAxios('get', url, params, success)
    },
    post: function (url, data, success) {
        return doAxios('post', url, data, success)
    }
};

function doAxios(method,url,data,success) {
    let option={
        'method': method,
        'url': url,
        'success': success
    };
    if (method=='get'){
        option.params=data;
    }else if(method=='post'){
        option.data=data;
    }
    option.baseURL=config.apiBaseUrl;
    option.headers={
        'SiteId': config.siteId,
        'SiteSecret': config.siteSecret,
        'Token': getToken(),
        'Accept': 'application/json'
    };
    option.catch=function(error){
        console.log('访问出错',error);
        if (window.layer!==undefined){
            window.layer.msg('访问出错',{icon: 2, time: 2000},function(){
                // 弹出询问框是否要重新登录试试。
                // location.href='/';
            });
            return;
        }
    };
    option.then=function(response){
        // let data=JSON.parse(response.data);
        let data=response.data;
        if (data.code==undefined){
            console.log('返回数据格式不对',response);
            if (window.layer!==undefined){
                window.layer.msg('返回数据格式不对',{icon: 2, time: 2000});
                return;
            }
        }else if (data.code==500){
            if (data.data.referer){
                localStorage.setItem("referer",data.data.referer);
            }
            console.log('token失效，请重新登陆');
            if (window.layer!==undefined){
                window.layer.msg(data.msg,{icon: 2, time: 2000},function(){
                    parent.location.href=config.baseDir+'auth/auth.html?rand='+Math.random();
                });
                return;
            }else{
                location.href=config.baseDir+'auth/auth.html?rand='+Math.random();
            }
        }else if (data.code==501){
            if (window.layer!==undefined){
                window.layer.msg(data.msg,{icon: 2, time: 2000});
                return;
            }else{
                // console.log('checksite error');
            }
        }else if(data.code==400){
            console.log(data.msg);
            if (window.layer!==undefined){
                // console.log('has layer');
                window.layer.msg(data.msg,{icon: 2, time: 2000});
                return;
            }else{
                alert(data.msg);
            }
        }else if(data.code==200){
            if (data.token!=undefined){
                setToken(data.token);
            }
            option.success(data);
        }else{
            console.log('返回值code不在预期之中', data.code);
            return;
        }
    };

    return callAxios(option);
}

function callAxios(option) {
    // chrome80之后不支持跨域携带cookie，好像设置withCredentials也没用
    // axios.defaults.withCredentials = true; // 如果开启且跨域，AllowCrossDomain.Origin必须为页面的域名，不可以用*
    let promiseAxios = axios(option).then(function (response) {
        option.then(response);
    }).catch(function (error) {
        if (option.catch!==undefined){
            option.catch(error);
        }
    });
    return promiseAxios;
}


/******************** 常用函数 ********************/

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

function getUrlParams(name) {
    let reg = `(^|&)${name}=([^&]*)(&|$)`;
    let r = window.location.search.substr(1).match(reg);
    if (r != null) return unescape(r[2]); return null;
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
            domain=document.location.hostname;
            break;
        case "host":
            domain=document.location.host;
            break;
        case "port":
            domain=window.location.host.split(':')[1];
            break;
    }
    return domain;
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
        while (c.charAt(0)==' ') c = c.substring(1);
        if (c.indexOf(name) != -1) return c.substring(name.length, c.length);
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

/******************** token操作 ********************/
function setToken(token) {
    localStorage.setItem("token",token);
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

/******************** localStorage操作 ********************/

function setLocalStorage(name,value){
    if (typeof value == 'object'){
        value=JSON.stringify(value);
    }
    localStorage.setItem(name,value);
}

function getLocalStorage(name,isObject=false){
    let value=localStorage.getItem(name);
    if (isObject){
        value=JSON.parse(value);
    }
    return value;
}

function deleteLocalStorage(name){
    localStorage.removeItem(name);
}

function clearLocalStorage() {
    localStorage.clear();
}