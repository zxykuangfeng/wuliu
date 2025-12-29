<?php
namespace app\controller;

namespace app\admin\validate;
use think\Validate;

class PsjbFeedback extends Validate
{
    protected $rule =   [
        'id' => 'require',
        'lsqk' => 'require',
        'xm' => 'require',
        'dh' => 'require'
    ];

    protected $message  =   [
        'id.require' => '无数据标识',
        'lsqk.require' => '请输入落实情况',
        'xm.require' => '请输入登记联络人姓名',
        'dh.require' => '请输入登记联络人短号',
    ];


}
