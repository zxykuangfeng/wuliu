/**
 * 先引入 aes256.js , 然后复制下面两个函数到公共js里
 */

/**
 * 加密
 * @param encryptString 要加密的字符串
 * @param key 秘钥
 * @returns {string} 加密后的字符串
 */
function aesEncrypt(encryptString, key) {
    return AES256.encrypt(encryptString, key);
}

/**
 * 解密
 * @param decryptString 要解密的字符串
 * @param key 秘钥
 * @returns {string} 解密后的字符串
 */
function aesDecrypt(decryptString, key) {
    return AES256.decrypt(decryptString, key)
}