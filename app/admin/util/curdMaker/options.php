<?php


use think\facade\Config;

return array(

    // 表单提交过来的值作为模板程序的公共变量，这个formData最终被用户的form替换，这里更多的是做表单结构示例说明作用。
    'formData'=>[
        'Rule'=>[ // 权限规则配置
            'module'=>'admin',
            'icon'=>'',
            'pid'=>0,// 必填，不应该为0
            'sort'=>1,
        ],
        'Controller'=>[
            'name'=>'',
            'nameAll'=>'XX管理',// 必填
            'controller'=>'',// 必填，类名，也是文件名
            'extendController'=>'AdminBaseController',
            'model'=>'',
            'modelVariable'=>'M',// 默认为 M
            'service'=>'',
            'serviceVariable'=>'S',// 默认为 S
            'view'=>'List',// 入口视图，默认为view里的List页
        ],
        'Model'=>[
            'model'=>'',// 类名，也是文件名，默认为controller类名，待更改，应默认为table名（转驼峰，首字母大写）
            'extendModel'=>'BaseModel',
            'table'=>''
        ],
        'Service'=>[
            'service'=>'',// 类名，也是文件名，默认为controller类名
            'extendService'=>'BaseService',
        ],
        'View'=>[
            'dirName'=>'',// 默认为controller类名,首字母小写
            'files'=>[
                'List'=>[
                    // List 这个不要改，生成权限规则要用到
                    'name'=>''// 默认为 controller类名+List,首字母小写
                ],
            ]
        ],
        'Public'=>[
            'date'=>date('Y/m/d'),// 不用提交传递，这里直接获取。
            'time'=>date('H:i:s'),// 不用提交传递，这里直接获取。
            'author'=>[// 需要提交传递，这里将被替换。
                'name'=>'',
                'blog'=>''
            ],
        ],
        'table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)'=>[
            'name'=>'',
            'fields'=>[
                'fieldName1'=>[
                    'name'=>'id',
                    'type'=>'int',
                    'length'=>11,
                    'decimal'=>0,
                    'required'=>0,
                    'default'=>'',
                    'key'=>0,
                    'note'=>''
                ]
            ]
        ]
    ],
    'formOptions'=>[
        'rules'=>[
            'Rule.pid'=>[['required'=> true, 'message'=> '请填写上级权限id', 'trigger'=> 'blur']],
            'Controller.nameAll'=>[['required'=> true, 'message'=> '请填写控制器中文名称', 'trigger'=> 'blur']],
            'Controller.controller'=>[['required'=> true, 'message'=> '请填写控制器名称', 'trigger'=> 'blur']],
        ]
    ],
    // 模板参数, value内逗号分割优先级
    'tpl'=>[
        'controller'=>[
            'replaceList'=>[
                'authorName'=>[
                    'value'=>'{{Public.author.name}},Jamy'
                ],
                'date'=>[
                    'value'=>'{{Public.date}}'
                ],
                'time'=>[
                    'value'=>'{{Public.time}}'
                ],
                'ControllerName'=>[
                    'value'=>'{{Controller.nameAll}},XX管理'
                ],
                'Controller'=>[
                    'value'=>'{{Controller.controller}}'
                ],
                'extendController'=>[
                    'value'=>'{{Controller.extendController}},AdminBaseController'
                ],
                'Model'=>[
                    'value'=>'{{Controller.model}},{{Model.model}},{{Controller.controller}}'
                ],
                'ModelVariable'=>[
                    'value'=>'{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}'
                ],
                'Service'=>[
                    'value'=>'{{Controller.service}},{{Service.service}},{{Controller.controller}}'
                ],
                'ServiceVariable'=>[
                    'value'=>'{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}'
                ]
            ],
            'methodList'=>[
                'getList'=>[
                    'name'=>'获取{{Controller.name}}列表',
                    'view'=>'' // 视图
                ],
                'addInfo'=>[
                    'name'=>'新增{{Controller.name}}信息',
                    'view'=>''
                ],
                'updateInfo'=>[
                    'name'=>'更新{{Controller.name}}信息',
                    'view'=>''
                ],
                'deleteInfo'=>[
                    'name'=>'删除{{Controller.name}}信息',
                    'view'=>''
                ],
                'getInfo'=>[
                    'name'=>'获取{{Controller.name}}信息',
                    'view'=>'' // 视图
                ],
            ],
            'view'=>'{{Controller.view}},List', // 入口视图，默认为view里的List页
        ],
        'model'=>[
            'replaceList'=>[
                'authorName'=>[
                    'value'=>'{{Public.author.name}},Jamy'
                ],
                'date'=>[
                    'value'=>'{{Public.date}}'
                ],
                'time'=>[
                    'value'=>'{{Public.time}}'
                ],
                'Model'=>[
                    'value'=>'{{Controller.model}},{{Model.model}},{{Controller.controller}}'
                ],
                'extendModel'=>[
                    'value'=>'{{Model.extendModel}},BaseModel'
                ],
                'table'=>[
                    'value'=>'{{Model.table}}'
                ]
            ]
        ],
        'service'=>[
            'replaceList'=>[
                'authorName'=>[
                    'value'=>'{{Public.author.name}},Jamy'
                ],
                'date'=>[
                    'value'=>'{{Public.date}}'
                ],
                'time'=>[
                    'value'=>'{{Public.time}}'
                ],
                'Service'=>[
                    'value'=>'{{Controller.service}},{{Service.service}},{{Controller.controller}}'
                ],
                'extendService'=>[
                    'value'=>'{{Service.extendService}},BaseService'
                ],
                'Model'=>[
                    'value'=>'{{Controller.model}},{{Model.model}},{{Controller.controller}}'
                ],
                'ModelVariable'=>[
                    'value'=>'{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}'
                ]
            ]
        ],
        'view'=>[
            'List'=>[
                // List 的 fileName 不要改，生成权限规则要用到
                'fileName'=>'{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html',// $parentKey 为 'List'
                'apiUrl'=>[
                    'getList'=>[
                        'value'=>'{{Rule.module}}/{{Controller.controller}}/getList'
                    ],
                    'addInfo'=>[
                        'value'=>'{{Rule.module}}/{{Controller.controller}}/addInfo'
                    ],
                    'updateInfo'=>[
                        'value'=>'{{Rule.module}}/{{Controller.controller}}/updateInfo'
                    ],
                    'deleteInfo'=>[
                        'value'=>'{{Rule.module}}/{{Controller.controller}}/deleteInfo'
                    ]
                ],
                'replaceList'=>[
                    'title'=>[
                        'value'=>'{{Controller.nameAll}}'
                    ],
                    'headerName'=>[
                        'value'=>'{{Controller.name}}列表'
                    ],
                    'tableNameEncrypt'=>[
                        'value'=>'{{Model.table_encrypt}}'
                    ],
                ]
            ]
        ],
        'sql'=>[
            'replaceList'=>[
                'table'=>[
                    'value'=>Config::get('database.connections.mysql.prefix').'{{Model.table}}'
                ],
                'tableName'=>[
                    'value'=>'{{Controller.name}}'
                ]
            ]
        ]
    ]
);