
/******************** 配置 ********************/

let Config = function(){
    let conf={
        siteId:1,
        siteSecret:'c2q5m1y7g4y3s8d0s6s',
        domain: getDomain(), // 页面文件和静态资源所在站点
        apiBaseUrl: getDomain(), // 接口域名
        baseDir: '/admin/',
        saveTokenToCookie: true,
    };

    function init() {

    }

    /****** 安全模式 ******/
    if(this instanceof Config){
        init();
        return conf;
    }else{
        return new Config();
    }
};