
// 封装axios

var request = function () {

    /****** 私有属性 ******/
    var that=this;

    /****** 对象共有属性 ******/

    /****** 私有方法 ******/
    let callAxios = function (option) {
        // chrome80之后不支持跨域携带cookie，好像设置withCredentials也没用
        // axios.defaults.withCredentials = true; // 如果开启且跨域，AllowCrossDomain.Origin必须为页面的域名，不可以用*
        let promiseAxios = axios(option).then(function (response) {
            option.then(response);
            return response;
        }).catch(function (error) {
            if (option.catch!==undefined){
                option.catch(error);
            }
        });
        return promiseAxios;
    };

    let doAxios = function (method,url,data,success,_option={}) {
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

        return callAxios(option);
    };


    /****** 特权方法 --- 可操作私有属性的方法 ******/


    /****** 对象共有方法 ******/
    this.get = function (url, params, success, option={}) {
        return doAxios('get', url, params, success, option);
    };
    this.post = function (url, params, success, option={}) {
        return doAxios('post', url, params, success, option);
    };

    /****** 安全模式 ******/
    if(this instanceof request){

    }else{
        return new request();
    }

};