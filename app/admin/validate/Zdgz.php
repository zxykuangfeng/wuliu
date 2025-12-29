<?php
namespace app\controller;

namespace app\admin\validate;
use think\Validate;

class Zdgz extends Validate
{
    protected $rule =   [
        'jbsj' => 'require',
        'ctgz' => 'require',
//        'dfqx' => 'require',
        'psnr' => 'require',
        'cfaj' => 'require|in:1,2',
        'cfxh' => 'requireIf:chaj,1',
        'lsdw' => 'require'
    ];

    protected $message  =   [
        'jbsj.require' => '请选择交办时间',
        'ctgz.require' => '请选择是否常态工作',
//        'dfqx.require' => '请选择答复时间',
        'psnr.require' => '请输入交办事项',
        'cfaj.require' => '请选择重复件案件',
        'cfxh.requireIf' => '请输入重复件序号',
        'lsdw.require' => '请选择责任单位',
    ];


}
