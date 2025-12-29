/**
 * 消息总线
 * 只做一般场景下跨页面通信，vue有自带的$on,$emit,$off
 * @type {{BcList: *[], _emit(*, *): void, join(*): *, emit(*, *): void, getBcByName(*): (*|boolean), off(string=): void, on(*, *): void}}
 */
const msgBus={
    BcList:[],
    getBcByName(name){
        for (let i = 0; i < this.BcList.length; i++) {
            if (this.BcList[i].name==name){
                return this.BcList[i];
            }
        }
        return false;
    },
    join(name){
        let BC=this.getBcByName(name);
        if (BC==false){
            BC=new BroadcastChannel(name);
            this.BcList.push(BC);
        }
        return BC;
    },
    on(name,callback){
        let BC=this.join(name);
        BC.onmessage=callback;
    },
    emit(name,msg){
        let BC=this.join(name);
        BC.postMessage(msg);
    },
    _emit(name,msg){
        let BC=new BroadcastChannel(name);
        BC.postMessage(msg);
        BC.close();
    },
    off(name=''){
        let BC={};
        if (name==''){
            for (let i = 0; i < this.BcList.length; i++) {
                BC=this.BcList[i];
                BC.close();
            }
            this.BcList=[];
        }else{
            BC=this.getBcByName(name);
            this.BcList.splice(this.BcList.indexOf(BC),1);
        }
    },
}


/**
 * jquery Ajax封装
 * @type {{post: jqHttp.post, ajax: jqHttp.ajax}}
 */
const jqHttp={
    post: function(url,data,success){
        var option={
            type: 'POST',
            url: url,
            data: data,
            headers: {},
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

/**
 * 逐字加密
 * 需要引入 CryptoJS , /static/common/js/crypto-js.min.js
 * @type {{encrypt(*, string=, number=): string, decrypt(*, string=, number=): string, md5(*): *}}
 */
const wordsCrypto={
    encrypt(plaintext, key='cqmygyjhcfzx', type=1) {
        const keyLength = key.length;
        const keyMd5 = this.md5(key);
        const keyFixed = parseInt(keyMd5.substr(5,2) + keyMd5.substr(28,2), 16);
        plaintext = plaintext.split('');
        let ciphertext = '';
        const count = plaintext.length;
        for (let i = 0; i < count; i++) {
            let code;
            if (type === 1) {
                code = plaintext[i].charCodeAt() ^ keyFixed;
            } else {
                code = plaintext[i].charCodeAt() ^ key.charCodeAt(i % keyLength);
            }
            ciphertext += parseInt(code).toString(36) + ',';
        }
        return ciphertext.slice(0,-1);
    },
    decrypt(ciphertext, key='cqmygyjhcfzx', type=1) {
        const keyLength = key.length;
        const keyMd5 = this.md5(key);
        const keyFixed = parseInt(keyMd5.substr(5,2) + keyMd5.substr(28,2), 16);
        ciphertext = ciphertext.split(',');
        let plaintext = '';
        const count = ciphertext.length;
        for (let i = 0; i < count; i++) {
            let code = parseInt(ciphertext[i], 36);
            let chr;
            if (type === 1) {
                chr = code ^ keyFixed;
            } else {
                chr = code ^ key.charCodeAt(i % keyLength);
            }
            plaintext += String.fromCharCode(chr);
        }
        return plaintext;
    },
    md5(input) {
        return CryptoJS.MD5(input).toString();
    }
}