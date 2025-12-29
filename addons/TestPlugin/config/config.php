<?php
namespace addons\TestPlugin\config;

$addon_menus_json=file_get_contents(__DIR__.'/rules.json');

return [
    'info' => [
        'name' => 'TestPlugin',
        'version' => '1.0.0',
        'uuid' => '1f06809c-484d-0c5c-f4c9-a8b303f44a6f', // 可使用str_uuid()生成
        'author' => 'jamy',
        'introduce' => '测试插件',
    ],
    'composer'=>[
        'require'=>[

        ]
    ],
    'rules'=>json_decode($addon_menus_json,true)
];