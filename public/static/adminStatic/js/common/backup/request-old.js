/******************** axios封装 ********************/
loadFile_write({src:"/static/js/axios/0.22.0/axios.min.js"});

const http = request = {
    get: function (url, params, success) {
        return doAxios('get', url, params, success)
    },
    post: function (url, data, success) {
        return doAxios('post', url, data, success)
    },
    _get: function (url, params, success, option={}) {
        return _doAxios('get', url, params, success, option);
    },
    _post: function (url, params, success, option={}) {
        return _doAxios('post', url, params, success, option);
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
            console.log('token失效，请重新登陆');
            if (window.layer!==undefined){
                window.layer.msg(data.msg,{icon: 2, time: 2000},function(){
                    parent.location.href=config.baseDir+'login.html';
                });
                return;
            }else{
                location.href=config.baseDir+'login.html';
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
                // console.log('no layer');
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

function _doAxios(method,url,data,success,_option={}) {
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
    if (_option.hasOwnProperty('baseURL')){
        option.baseURL=_option.baseURL;
    }
    if (_option.hasOwnProperty('headers')){
        option.headers=_option.headers;
    }
    if (_option.hasOwnProperty('catch')){
        option.catch=_option.catch;
    }else{
        option.catch=function(error){
            console.log('访问出错',error);
        };
    }
    if (_option.hasOwnProperty('then')){
        option.then=_option.then;
    }else{
        option.then=function(response){
            // let data=JSON.parse(response.data);
            let data=response.data;
            option.success(data);
        };
    }

    return callAxios(option);
}

function callAxios(option) {
    // chrome80之后不支持跨域携带cookie
    axios.defaults.withCredentials = true;
    let promiseAxios = axios(option).then(function (response) {
        option.then(response);
    }).catch(function (error) {
        if (option.catch!==undefined){
            option.catch(error);
        }
    });
    return promiseAxios;
}

