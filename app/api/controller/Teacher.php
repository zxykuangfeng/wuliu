<?php

namespace app\api\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class Teacher extends ApiBase
{
    public function getInviteCode()
{

    // 当前登录用户（你项目里登录后都会有 api_user.id）
    $teacherId = gv('api_user.id');

    // 只允许 type=1(学生)、2(教师)
    $teacher = Db::name('user')->where('id', $teacherId)->find();
    if (!$teacher || !in_array($teacher['type'], [1,2,3])) {
        return errorJson('您不是学生或教职工，无法生成邀请码');
    }

    // 1. 查询是否已有邀请码
    $invite = Db::name('teacher_invite')->where('teacher_id', $teacherId)->find();

    if (!$invite) {
        // 2. 生成邀请码
        $invite_code = substr(md5('teacher_'.$teacherId.time()), 0, 12);

        Db::name('teacher_invite')->insert([
            'teacher_id' => $teacherId,
            'invite_code' => $invite_code,
            'qrcode_url' => '',
            'create_time' => time()
        ]);
    } else {
        $invite_code = $invite['invite_code'];
    }

    // 3. 请求微信 access_token
    $appid  = env('wx.appid');
    $secret = env('wx.appsecret');
    $tokenUrl = "https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential&appid={$appid}&secret={$secret}";
    $tokenRes = json_decode(file_get_contents($tokenUrl), true);

    if (!isset($tokenRes['access_token'])) {
        return errorJson('微信 access_token 获取失败');
    }

    $accessToken = $tokenRes['access_token'];

    // 4. 调用微信接口生成小程序码
    $api = "https://api.weixin.qq.com/wxa/getwxacodeunlimit?access_token={$accessToken}";

    $postData = [
        "scene" => "invite=" . $invite_code,
        "page"  => "app/pages/index/index",
        "width" => 300
    ];

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $api);
    curl_setopt($ch, CURLOPT_POST, 1);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($postData));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, ["Content-Type: application/json"]);

    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);
    $result = curl_exec($ch);

    if ($result === false) {
        return errorJson('curl错误：' . curl_error($ch));
    }
    curl_close($ch);
    // 返回的是图片二进制，需要保存
    $filename = 'invite/'.$invite_code.'.png';
    $savePath = public_path() . 'uploads/' . $filename;

    if (!is_dir(dirname($savePath))) {
        mkdir(dirname($savePath), 0777, true);
    }
    
    file_put_contents($savePath, $result);

    $qrcodeUrl = request()->domain() . '/uploads/' . $filename;

    // 5. 存储二维码地址
    Db::name('teacher_invite')->where('teacher_id', $teacherId)->update([
        'qrcode_url' => $qrcodeUrl
    ]);

    return successJson('获取成功', [
        'invite_code' => $invite_code,
        'qrcode_url'  => $qrcodeUrl
    ]);
}



    public function getInfo()
    {
        $user = gv('api_user');
        $member = Db::name('user')->field('id,name,mobile,idnum,img')->where('id',$user['id'])->find();
        if($member){
            $member['mobile'] = $member['mobile'] ? decData($member['mobile']) : '';
            $member['idnum'] = $member['idnum'] ? decData($member['idnum']) : '';
        }

        return successJson('获取成功',$member);
    }


public function saveInfo()
{
    $user = gv('api_user');
    $name = input('name');
    $mobile = input('mobile');
    $idnum = input('idnum');
    $img = input('img');
    if(!$name || !$mobile || !$idnum || !$img){
        return errorJson('请填写参数');
    }
    if(!validatePhone($mobile)){
        return errorJson('手机号验证失败');
    }
    if(!validateIdCard($idnum)){
        return errorJson('身份证验证失败');
    }
    $mobile = encData($mobile);
    $idnum = encData($idnum);
    $uid = $user['id'];
    $record = Db::name('user')->whereNull('delete_time')->where(function($query)use($mobile,$idnum){
        $query->where('mobile',$mobile)->whereOr('idnum',$idnum);
    })->where('id','<>',$uid)->find();
    if($record){
       return errorJson('该身份证或手机号已被绑定');
    }
    Db::name('user')->where('id',$uid)->update([
        'name' => $name,
        'mobile' => $mobile,
        'idnum' => $idnum,
        'img' => $img,
        'flag' => 1
    ]);

    return successJson('操作成功');
}


public function getVisitorRecords()
{
    $teacherId = gv('api_user.id'); // 当前登录的教职工 ID

    // teacherId 必须是老师（type=1,2,3 都算老师）
    $teacher = Db::name('user')->where('id', $teacherId)->find();
    if (!$teacher || !in_array($teacher['type'], [1, 2, 3])) {
        return errorJson('只有教职工可以查看访客记录');
    }

    // 查询被访人是当前教师的记录
    $records = Db::name('visit_record')
        ->alias('v')
        ->join('user u', 'u.id = v.uid')   // 访客信息
        ->field('
            v.id,
            v.stime,
            v.etime,
            v.reason,
            v.create_time,
            v.status,
            u.name AS visitor_name,
            u.mobile,
            u.idnum
        ')
        ->where('v.host_id', $teacherId)
        ->whereNull('v.delete_time')
        ->order('v.id DESC')
        ->select()
        ->toArray();

    // 格式化
    foreach ($records as &$v) {
        $v['stime'] = date('Y-m-d H:i:s', $v['stime']);
        $v['etime'] = date('Y-m-d H:i:s', $v['etime']);
        $v['create_time'] = date('Y-m-d H:i:s', $v['create_time']);

        // 解密手机号/身份证
        if ($v['mobile']) $v['mobile'] = decData($v['mobile']);
        if ($v['idnum']) $v['idnum'] = decData($v['idnum']);

        // 状态文本
        $v['status_text'] = [
            1 => '待审核',
            2 => '已审核',
            3 => '拒绝'
        ][$v['status']] ?? '未知';

        // 状态样式（前端直接用）
        $v['status_class'] = [
            1 => 'pending',
            2 => 'approved',
            3 => 'rejected'
        ][$v['status']] ?? 'pending';
    }

    return successJson('获取成功', $records);
}


}
