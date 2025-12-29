-- ----------------------------
-- Table structure for a_area
-- ----------------------------
DROP TABLE IF EXISTS `a_area`;
CREATE TABLE `a_area`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `code` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `level` tinyint(2) NULL DEFAULT NULL,
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '0,1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3333 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '全国地区表' ROW_FORMAT = Compact;