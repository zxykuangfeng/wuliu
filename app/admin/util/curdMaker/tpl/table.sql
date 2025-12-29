CREATE TABLE `_table_`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID|number|',
  `site_id` int(11) NOT NULL COMMENT '站点id|number|',
  `uid` int(11) NOT NULL COMMENT 'uid|number|',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称|text|',
  `pid` int(11) NULL DEFAULT 0 COMMENT '父级id|number|',
  `level` int(11) NULL DEFAULT 1 COMMENT '层级|number|',
  `sort` int(11) NULL DEFAULT 99 COMMENT '排序|number|',
  `flow_status` tinyint(2) NULL DEFAULT 0 COMMENT '流程结果|radio|{"0":"审核中","1":"通过","2":"未通过"}',
  `status` tinyint(2) NOT NULL DEFAULT 1 COMMENT '状态|switch|{"0":"已禁用","1":"已启用"}',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间|timestamp|',
  `update_time` int(11) NULL DEFAULT NULL COMMENT '更新时间|timestamp|',
  `delete_time` int(11) NULL DEFAULT NULL COMMENT '删除时间|timestamp|',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,
  INDEX `delete_time`(`delete_time`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '_tableName_表' ROW_FORMAT = Compact;