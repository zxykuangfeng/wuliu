<?php 

return [
	'default' => 'mysql',
	'connections' => [
		'mysql' => [
			// 数据库类型
			'type'=>'mysql',
			// 数据库地址
			'hostname'=>'127.0.0.1',
			// 数据库名称
			'database' => 'admin',
    // 用户名
    'username' => 'admin',
//    'username' => 'wrjjwrjj',
    // 密码
    'password' => 'JkXXbETtC',
			// 数据库端口号
			'hostport'=>'3306',
			// 数据库连接dsn信息
			'dsn'=>'',
			// 数据库连接参数
			'params'=>'',
			// 数据库编码
			'charset'=>'utf8',
			// 数据库的表前缀
			'prefix'=>'yc_',
			// 数据库部署方式:0 集中式(单一服务器),1 分布式(主从服务器)
			'deploy'=>'0',
			// 数据库读写是否分离 主从式有效
			'rw_separate'=>false,
			// 读写分离后 主服务器数量
			'master_num'=>'1',
			// 指定从服务器序号
			'slave_no'=>'',
			// 是否严格检查字段是否存在
			'fields_strict'=>true,
			// 自动写入时间戳字段
			'auto_timestamp'=>false,
			// 是否开启断线重连
			'break_reconnect'=>true,
			// 是否开启字段缓存
			'fields_cache'=>false,
			// 字段缓存目录
			'schema_cache_path'=>'',
			// 是否开启SQL监听（日志）
			'trigger_sql'=>true,
			// 指定查询对象
			'query'=>'think\db\Query',
		]

	]

];