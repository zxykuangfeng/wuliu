<?php
namespace app\controller;

namespace app\admin\validate;
use think\Validate;

class Admin extends Validate
{
    protected $rule =   [
        'site_id'  => 'require',
        'username'   => 'require',
        'role_ids' => 'require',
    ];

    protected $message  =   [
        'site_id.require' => '请选择站点',
        'username.require'     => '请输入用户名',
        'role_ids.require'     => '请选择角色',
    ];


}