CREATE TABLE `_table_`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT 0,
  `level` int(11) NULL DEFAULT 1,
  `sort` int(11) NULL DEFAULT 99,
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,
  INDEX `delete_time`(`delete_time`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '_tableName_表' ROW_FORMAT = Compact;