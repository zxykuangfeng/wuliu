<?php
namespace app\controller;

namespace app\admin\validate;
use think\Validate;

class Psjb extends Validate
{
    protected $rule =   [
        'pssj' => 'require',
        'psnr' => 'require',
        'lwdw' => 'require',
        'sy' => 'require',
        'cfaj' => 'require|in:1,2',
        'cfxh' => 'requireIf:chaj,1',
        'lsdw' => 'require'
    ];

    protected $message  =   [
        'pssj.require' => '请选择批示时间',
        'psnr.require' => '请输入批示内容',
        'lwdw.require' => '请输入来文单位',
        'sy.require' => '请输入事由',
        'cfaj.require' => '请选择重复件案件',
        'cfxh.requireIf' => '请输入重复件序号',
        'lsdw.require' => '请选择责任单位',
    ];


}
