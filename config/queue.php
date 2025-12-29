<?php
// +----------------------------------------------------------------------
// | ThinkPHP [ WE CAN DO IT JUST THINK IT ]
// +----------------------------------------------------------------------
// | Copyright (c) 2006-2016 http://thinkphp.cn All rights reserved.
// +----------------------------------------------------------------------
// | Licensed ( http://www.apache.org/licenses/LICENSE-2.0 )
// +----------------------------------------------------------------------
// | Author: yunwuxin <448901948@qq.com>
// +----------------------------------------------------------------------

return [
    'default'     => 'redis',
    'connections' => [
        'sync'     => [
            'type' => 'sync', // 在请求时执行，输出的内容会打印在请求响应中。
        ],
        'database' => [
            'type'       => 'database',
            'queue'      => 'default', // 默认的队列名称
            'table'      => 'queue_jobs',
            'connection' => null,
        ],
        'redis'    => [
            'type'       => 'redis',
            'queue'      => 'default', // 默认的队列名称
            'host'       => '116.62.105.12',
            'port'       => 62286,
            'username'   => 'r-uf6sl34fr71k7dokxm',
            'password'   => 'Lysoo889900',
            'select'     => 0,
            'timeout'    => 0,
            'persistent' => false,
        ],
    ],
    'failed'      => [
        'type'  => 'none',
        'table' => 'failed_jobs',
    ],
];
