
/******************** axios封装 ********************/

/**
 * 依赖：axios.min.js, config.js, common.js
 */

loadFile_write({src:"/static/js/axios/0.22.0/axios.min.js"});

// 封装本文件中的request, get,post 访问本站点的接口, _get,_post 自定义访问
const http = {
    get: function (url, params, success) {
        return this._get(url, params, success, this.option)
    },
    post: function (url, data, success) {
        return this._post(url, data, success, this.option)
    },
    _get: function (url, params, success, option={}) {
        return request.get(url, params, success, option);
    },
    _post: function (url, params, success, option={}) {
        return request.post(url, params, success, option);
    },

    option: {
        baseURL: config.apiBaseUrl,
        headers: {
            'SiteId': config.siteId,
            'SiteSecret': config.siteSecret,
            'Token': getToken(),
            'Accept': 'application/json'
        },
        catch: function(error){
            console.log('访问出错',error);
            if (window.layer!==undefined){
                window.layer.msg('访问出错',{icon: 2, time: 2000},function(){
                    // 弹出询问框是否要重新登录试试。
                    // location.href='/';
                });
                return;
            }
        },
        then: function(response){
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
                this.success(data);
            }else{
                console.log('返回值code不在预期之中', data.code);
                return;
            }
        }

    }
};



// 封装axios, 通用网络访问
const request = {
    get: function (url, params, success, option={}) {
        return this.doAxios('get', url, params, success, option);
    },
    post: function (url, params, success, option={}) {
        return this.doAxios('post', url, params, success, option);
    },
    doAxios: function (method,url,data,success,_option={}) {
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
                this.success(data);
            };
        }

        return this.callAxios(option);
    },
    callAxios: function (option) {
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
};



