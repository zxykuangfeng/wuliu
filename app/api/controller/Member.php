<?php

namespace app\api\controller;

use app\BaseController;
use app\common\controller\JwtAuth;
use think\facade\Db;
use think\facade\Request;

class Member extends ApiBase
{
    public function editInfo()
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

    public function getDetail()
    {
        $user = gv('api_user');
        $member = Db::name('user')->field('id,name,mobile,idnum,img')->where('id',$user['id'])->find();
        if($member){
            $member['mobile'] = $member['mobile'] ? decData($member['mobile']) : '';
            $member['idnum'] = $member['idnum'] ? decData($member['idnum']) : '';
        }

        return successJson('获取成功',$member);
    }

    public function upload()
    {
        $file = Request::file('file');
        if (!$file) {
            return errorJson('请选择上传文件');
        }
        try{
            validate([
                'file' => [
                    'fileSize' => 1024 * 1024 * 10,     // 10MB
                    'fileExt'  => 'jpg,png,gif,jpeg',
                    'fileMime' => 'image/jpeg,image/png,image/gif'
                ]
            ])->check(['file' => $file]);
        }catch (\Exception $e){
            return errorJson($e->getMessage());
        }
        // 验证文件
        try {
            // 指定目录和文件名
            $savename = \think\facade\Filesystem::disk('public')
                ->putFile('headimg', $file);

            return successJson('上传成功',['url' => '/storage/' . $savename]);
        } catch (\Exception $e) {
            return errorJson('上传失败:'.$e->getMessage());
        }
    }

    /**
     * 检测当前用户是否已绑定身份证或手机号
     * 返回：bind = 1 已绑定 / 0 未绑定
     */
    public function checkBind()
    {
        $user = gv('api_user');
        if (empty($user) || empty($user['id'])) {
            return errorJson('未获取到用户信息');
        }

        $member = Db::name('user')
            ->field('id, mobile, idnum, flag')
            ->where('id', $user['id'])
            ->whereNull('delete_time')
            ->find();

        if (!$member) {
            return errorJson('用户不存在');
        }

        // 优先根据 flag 判断，兼容老数据再看 mobile / idnum
        $isBind = 0;
        if (
            intval($member['flag']) === 1 ||
            !empty($member['mobile']) ||
            !empty($member['idnum'])
        ) {
            $isBind = 1;
        }

        return successJson('获取成功', ['bind' => $isBind]);
    }



    public function changePassword()
    {
        $uid = gv('api_user.id');
        $old = input('old_password');
        $new = input('new_password');
        if (!$old || !$new) {
            return errorJson('请输入完整信息');
        }

        $user = Db::name('user')->where('id', $uid)->find();
        
        // 判断当前真实密码来源
        if (!empty($user['password'])) {
            // 用户已设置密码 → md5 校验
            $realPass = $user['password'];
            if (md5($old) !== $realPass) {
                return errorJson('原密码错误');
            }
        } else {
            // 首次登录 → 使用 person_no（明文）
            if ($old !== $user['person_no']) {
                return errorJson('原密码错误');
            }
        }

        // 保存新密码（MD5）
        Db::name('user')->where('id', $uid)->update([
            'password' => md5($new)
        ]);

        return successJson('密码修改成功');
    }
}
