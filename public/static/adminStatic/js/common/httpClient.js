
/**
 * 依赖：axios.min.js, request.js, config.js, common.js
 */

// get,post 访问本站点的接口, _get,_post 自定义访问
let httpClient = function(){

    /****** 私有属性 ******/
    let that=this;
    let http_request_backup={};
    let _request=new request();

    /****** 私有方法 ******/

    let makeOption = function(userOption){
        let http_request_backup_info=cloneObject(http_request_backup);// 防止并发请求混乱，每次的请求配置都单独深拷贝下来。

        let headers={
            Token: getToken(),
            ClientDomain: getDomain('host'),
            // Accept默认的是 'application/json, text/plain, */*' ，要求json类型的话tp无法记录错误日志（原因暂时无法定位是php的问题还是tp的问题，我的电脑有这个问题，公司服务器没有这个问题，遇到了可以用 */* 解决这个问题，另外我的电脑上trace好像也不行，这两个问题可能是有关联的），但接口的正常响应是转成json的。Accept为'application/json' 时，tp的renturn ['a'=>1]会自动转为json，但还是用return json(array)更规范些。
            // Accept: 'application/json',
            Accept: '*/*',
        };
        if (config.siteId){
            headers.SiteId=config.siteId;
            headers.SiteSecret=config.siteSecret;
        }

        let option={
            baseURL: config.apiBaseUrl,
            headers: headers,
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
                // let data=JSON.parse(response.data);
                let data=response.data;
                if (data.code==undefined){
                    console.log('返回数据格式不对1',response);

                    showMsg({
                        msg:'返回数据格式不对2',
                        type:'error'
                    });

                }else if (data.code==500){
                    // 刷新token
                    console.log('token失效，refreshToken...');
                    refreshToken({http_request_backup_info:http_request_backup_info});

                }else if (data.code==501){

                    showMsg({
                        msg:data.msg,
                        type:'error'
                    });

                }else if(data.code==400){
                    console.log(data.msg);
                    showMsg({
                        msg:data.msg,
                        type:'error'
                    });

                }else if(data.code==200){
                    if (data.token!=undefined){
                        setToken(data.token.access_token);
                        setRefreshToken(data.token.refresh_token);
                    }
                    this.success(data);
                }else{
                    console.log('返回值code不在预期之中', data.code);
                }
            }
        };

        // 使用userOption替换默认的配置，目前只 替换baseURL 与 合并替换headers
        for(let k in userOption){
            if (!option[k]){
                option[k]=userOption[k];
            }else{
                switch (k) {
                    case 'baseURL':
                        option.baseURL=userOption[k];
                        break;
                    case 'headers':
                        for(let h in userOption[k]){
                            option[k][h]=userOption[k][h];
                        }
                        break;
                    default:
                        break;
                }
            }
        }

        return option;
    };



    /****** 对象共有方法 ******/

    this.get = function (url, params, success, userOption={}) {
        http_request_backup={method:'get',url:url,params:params,success:success,userOption:userOption};
        let option=makeOption(userOption);
        return _request.get(url, params, success, option);
    };
    this.post = function (url, data, success, userOption={}) {
        http_request_backup={method:'post',url:url,params:data,success:success,userOption:userOption};
        let option=makeOption(userOption);
        return _request.post(url, data, success, option);
    };
    this._get = function (url, params, success, option={}) {
        return _request.get(url, params, success, option);
    };
    this._post = function (url, params, success, option={}) {
        return _request.post(url, params, success, option);
    };
    this.upload = function(params){
        let url=params.url?params.url:'/admin/Upload/uploadFileAjax';
        let field=params.field?params.field:'file';
        let file=params.file?params.file:undefined;
        let data=params.data?params.data:{};
        let onSuccess=params.onSuccess?params.onSuccess:false;// 兼容elementui的upload组件的自定义上传函数
        let success=params.success?params.success:false;
        if (onSuccess==false && success==false){
            success=function(){}
        }
        if (onSuccess!=false && success==false){
            success=onSuccess;
        }
        let userOption=params.userOption?params.userOption:{};
        // 设置 Content-Type
        if (!userOption.headers){
            userOption.headers = {'Content-Type': "multipart/form-data"};
        }else{
            userOption.headers['Content-Type']="multipart/form-data";
        }
        // 创建表单数据
        let formData = new FormData();
        formData.append(field, file);
        for (let i in data) {
            formData.append(i, data[i])
        }
        // 上传
        return this.post(url, formData, success, userOption)
    };


    this.resendRequest = function (http_request_backup_info) {
        if (http_request_backup_info=={} || http_request_backup_info==undefined){
            http_request_backup_info=http_request_backup;
        }
        // 目前只支持 http.get、http.post 的重新发送
        if (!http_request_backup_info.method){
            return false;
        }
        return this[http_request_backup_info.method](
            http_request_backup_info.url,
            http_request_backup_info.params,
            http_request_backup_info.success,
            http_request_backup_info.userOption
        );
    };

    /****** 安全模式 ******/
    if(this instanceof httpClient){

    }else{
        return new httpClient();
    }
};




