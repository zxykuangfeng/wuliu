var config={
    apiBaseUrl: '',
    siteId: 2,
    siteSecret: 'c2q5m1y7g4y3s8d0s6s',
};


var http={
    post: function(url,data,success){
        let url2='';
        if(url.indexOf('http://')==0 || url.indexOf('https://')==0){
            url2=url;
        }else{
            url2=config.apiBaseUrl+url;
        }
        var option={
            type: 'POST',
            url: url2,
            data: data,
            headers: {SITEID:config.siteId, SITESECRET:config.siteSecret},
            success: success
        };
        this.ajax(option);
    },

    ajax: function(option){
        $.ajax({
            type:option.type,
            url:option.url,
            dataType:"json",
            headers: option.headers,
            data:option.data,
            success:option.success,
            error: function(jqXHR){
                alert("发生错误："+jqXHR.status);
            }
        });
    }

};