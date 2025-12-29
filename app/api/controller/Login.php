<?php
namespace app\api\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use think\facade\Db;

class Login extends BaseController
{

    public function wxLogin() 
{
    $code = input('code');
    if(!$code){
        return errorJson('无授权code值');
    }

    // 微信小程序配置
    $appid = env('wx.appid');
    $secret = env('wx.appsecret');

    $url = "https://api.weixin.qq.com/sns/jscode2session?appid={$appid}&secret={$secret}&js_code={$code}&grant_type=authorization_code";
    $output = file_get_contents($url);

    $res = json_decode($output, true);
    if (!isset($res['openid'])) {
        return errorJson('微信授权失败');
    }

    $openid = $res['openid'];

    // 查询用户
    $user = Db::name('user')
        ->field('id,name,img,mobile,idnum,openid,flag,type')
        ->where('openid',$openid)
        ->find();

    if(!$user){
        // 新访客 → 默认 type=4
        $insertData = [
            'name' => '',
            'img' => '',
            'mobile' => '',
            'idnum' => '',
            'openid' => $openid,
            'create_time' => time(),
            'flag' => 0,
            'type' => 4
        ];

        $uid = Db::name('user')->insertGetId($insertData);
        if(!$uid){
            return errorJson('创建用户失败');
        }

        $insertData['id'] = $uid;
        $user = $insertData;
    }

    if (in_array($user['type'], [1, 2, 3])) {
         return errorJson('您是本校师生，请使用师生入口登录');
        $isTeacher = 1;  // 用于前端显示提示
    } else {
        $isTeacher = 0;  // 普通访客
    }

    // 生成 token
    $token = JwtAuth::getToken($user);
    if(!$token){
        return errorJson('生成token失败');
    }

    return successJson('登录成功', [
        'token' => $token,
        'member' => $user,
        'is_teacher' => $isTeacher   // ★ 新增字段
    ]);
}



    public function teacherLogin()
{
    $mobile = input('mobile');
    $code = input('code');

    if (!$mobile) {
        return errorJson('请输入手机号');
    }
    if (!$code) {
        return errorJson('请输入验证码');
    }

    // 校验手机号格式
    if (!validatePhone($mobile)) {
        return errorJson('手机号格式不正确');
    }

    // ❗ 验证码固定 123456
    if ($code !== '123456') {
        return errorJson('验证码错误');
    }

    // 手机号加密（如果你存储的是加密手机号）
    $encMobile = $mobile;
    
    // 查找用户
    $user = Db::name('user')
        ->field('id,name,mobile,idnum,openid,flag,type')
        ->whereNull('delete_time')
        ->where('mobile', $encMobile)
        ->find();
    // dd($user);
    // 用户不存在 → 直接提示（不创建数据）
    if (!$user) {
        return errorJson('该手机号未注册为学生或教职工');
    }

    // 用户存在但类型不是 1 或 2 → 不允许
    if (!in_array($user['type'], [1, 2,3])) {
        return errorJson('您不是学生或教职工，无法登录');
    }

    // 生成 token
    $token = JwtAuth::getToken($user);
    if (!$token) {
        return errorJson('生成token失败');
    }

    // 解密手机号用于返回
    $user['mobile'] = $mobile;

    return successJson('登录成功', [
        'token' => $token,
        'member' => $user
    ]);
}



public function passwordLogin()
{
    $account = input('account');   // 手机号
    $password = input('password'); // 用户输入的密码（明文）

    if (!$account) {
        return errorJson('请输入账号（手机号）');
    }
    if (!$password) {
        return errorJson('请输入密码');
    }

    // 校验手机号格式
    if (!validatePhone($account)) {
        return errorJson('手机号格式不正确');
    }

    // 查询用户
    $user = Db::name('user')
        ->field('id,name,mobile,idnum,openid,type,person_no,password')
        ->whereNull('delete_time')
        ->where('mobile', $account)
        ->find();

    if (!$user) {
        return errorJson('账号不存在，请联系管理员');
    }

    // 限制登录类型
    if (!in_array($user['type'], [1, 2, 3])) {
        return errorJson('您不是学生或教职工，无法登录');
    }

    // ============================
    // ⭐ 核心密码判断逻辑（最新要求）
    // ============================

    if (!empty($user['password'])) {
        // 用户已设置自定义密码 → md5 校验
        if (md5($password) !== $user['password']) {
            return errorJson('密码错误');
        }
    } else {
        // 用户首次登录 → 学工号明文比对
        if ($password !== $user['person_no']) {
            return errorJson('密码错误（初始密码为您的学工号）');
        }
    }

    // 生成 token
    $token = JwtAuth::getToken($user);
    if (!$token) {
        return errorJson('生成 token 失败');
    }

    // 返回
    return successJson('登录成功', [
        'token' => $token,
        'member' => $user
    ]);
}

}
