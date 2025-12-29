/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50651
 Source Host           : localhost:3306
 Source Schema         : jamyadmin_t_t

 Target Server Type    : MySQL
 Target Server Version : 50651
 File Encoding         : 65001

 Date: 03/08/2023 18:06:39
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for a_addons
-- ----------------------------
DROP TABLE IF EXISTS `a_addons`;
CREATE TABLE `a_addons`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID|number|',
  `site_id` int(11) NOT NULL COMMENT '站点id|number|',
  `uid` int(11) NOT NULL COMMENT 'uid|number|',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称|text|',
  `version` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '版本|text|',
  `author` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '作者|text|',
  `introduce` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '介绍|text|',
  `uuid` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'uuid|text|',
  `install_status` tinyint(2) NULL DEFAULT 0 COMMENT '安装状态|number|{\"0\":\"未安装\",\"1\":\"已安装\",\"2\":\"已卸载(保留信息)\"}',
  `pid` int(11) NULL DEFAULT 0 COMMENT '父级id|number|',
  `level` int(11) NULL DEFAULT 1 COMMENT '层级|number|',
  `sort` int(11) NULL DEFAULT 99 COMMENT '排序|number|',
  `flow_status` tinyint(2) NULL DEFAULT 0 COMMENT '流程结果|radio|{\"0\":\"审核中\",\"1\":\"通过\",\"2\":\"未通过\"}',
  `status` tinyint(2) NOT NULL DEFAULT 1 COMMENT '状态|switch|{\"0\":\"已禁用\",\"1\":\"已启用\"}',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间|timestamp|',
  `update_time` int(11) NULL DEFAULT NULL COMMENT '更新时间|timestamp|',
  `delete_time` int(11) NULL DEFAULT NULL COMMENT '删除时间|timestamp|',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,
  INDEX `delete_time`(`delete_time`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '插件列表表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_addons
-- ----------------------------
INSERT INTO `a_addons` VALUES (1, 1, 1, 'TestPlugin', NULL, NULL, NULL, NULL, 0, 0, 1, 99, 0, 1, 1690264793, 1690264793, NULL);
INSERT INTO `a_addons` VALUES (29, 1, 1, 'TestPlugin', '1.0.0', 'jamy', '测试插件', '1f06809c-484d-0c5c-f4c9-a8b303f44a6f', 1, 0, 1, 99, 0, 1, 1691056767, 1691056767, NULL);

-- ----------------------------
-- Table structure for a_addons_rule
-- ----------------------------
DROP TABLE IF EXISTS `a_addons_rule`;
CREATE TABLE `a_addons_rule`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `addon_id` int(11) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `type` tinyint(2) NULL DEFAULT 1 COMMENT '1:menu;2:rule;',
  `level` tinyint(3) NULL DEFAULT 1,
  `pid` int(11) NULL DEFAULT NULL,
  `status` tinyint(2) NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '插件菜单（权限）' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_addons_rule
-- ----------------------------
INSERT INTO `a_addons_rule` VALUES (1, 29, '投票管理系统', '', 1, 1, 0, 1);
INSERT INTO `a_addons_rule` VALUES (2, 29, '投票管理', '', 1, 2, 1, 1);
INSERT INTO `a_addons_rule` VALUES (3, 29, '人员管理', 'addons/hello/admin/index.html', 1, 3, 2, 1);
INSERT INTO `a_addons_rule` VALUES (4, 29, '获取人员列表', 'admin/user/getList', 2, 4, 3, 1);
INSERT INTO `a_addons_rule` VALUES (5, 29, '排名', 'addons/hello/admin/rank.html', 1, 3, 2, 1);

-- ----------------------------
-- Table structure for a_admin
-- ----------------------------
DROP TABLE IF EXISTS `a_admin`;
CREATE TABLE `a_admin`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NOT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `dept_id` int(11) NULL DEFAULT 0 COMMENT '部门id',
  `salt` varchar(4) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `nickname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `mobile` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `role_ids` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '此字段只做参考作用，实际关联请看关联表',
  `group_ids` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `headimg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '/static/adminStatic/images/default_headimg.jpg',
  `pid` int(11) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT 1,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '后台用户表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_admin
-- ----------------------------
INSERT INTO `a_admin` VALUES (1, 1, 'superadmin', '766f123cfc62fe9cf2401ec26993a0a0', 1, 'a8h9', '超级管理员', NULL, '1', '1', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1681234567, NULL, NULL);
INSERT INTO `a_admin` VALUES (2, 2, 'admin', 'f3b6608adfa0e56cae09e623e65bf486', 2, 'wI9u', '管理员', '15869698888', '3', '', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1633573410, 1662195613, NULL);
INSERT INTO `a_admin` VALUES (3, 1, '123456', 'ec3960e46554cc65978c044234e8c013', 0, 'hgsu', '111222', NULL, '2', '', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 0, 1633574187, 1640270439, NULL);
INSERT INTO `a_admin` VALUES (4, 1, 'admin2', 'f3b6608adfa0e56cae09e623e65bf486', 3, 'wI9u', 'aaa', NULL, '5,2', '1', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1634961864, 1662196601, NULL);
INSERT INTO `a_admin` VALUES (5, 1, 'testaa', '4985afc63c108f7679ba810a73ce5bce', 0, '8XRp', NULL, NULL, '4', '', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 0, 1640049597, 1640306628, NULL);
INSERT INTO `a_admin` VALUES (6, 2, 'adminc2', '98ebf7e06a97adfd504275fd416c435e', 4, 'H8SJ', 'adminc2', NULL, '3,9', '', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1640080320, 1662196960, NULL);
INSERT INTO `a_admin` VALUES (7, 2, 'admincc', '151bb62f2cce488bc3e88c8ab57014b8', 4, 'DDOQ', 'admincc', NULL, '3', '1', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1640082123, 1662196974, NULL);
INSERT INTO `a_admin` VALUES (8, 2, 'test123', '0b30aa0e0422376ec3db07511ecd8b93', 3, 'TGg3', 'test123', NULL, '4,3', '', '/static/adminStatic/images/default_headimg.jpg', NULL, 1, 1, 1640159791, 1661589756, NULL);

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

-- ----------------------------
-- Records of a_area
-- ----------------------------
INSERT INTO `a_area` VALUES (1, '北京市', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2, '市辖区', '110100000000', 1, '0,1', 2, 1);
INSERT INTO `a_area` VALUES (3, '东城区', '110101000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (4, '西城区', '110102000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (5, '朝阳区', '110105000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (6, '丰台区', '110106000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (7, '石景山区', '110107000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (8, '海淀区', '110108000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (9, '门头沟区', '110109000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (10, '房山区', '110111000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (11, '通州区', '110112000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (12, '顺义区', '110113000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (13, '昌平区', '110114000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (14, '大兴区', '110115000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (15, '怀柔区', '110116000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (16, '平谷区', '110117000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (17, '密云区', '110118000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (18, '延庆区', '110119000000', 2, '0,1,2', 3, 1);
INSERT INTO `a_area` VALUES (19, '天津市', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (20, '市辖区', '120100000000', 19, '0,19', 2, 1);
INSERT INTO `a_area` VALUES (21, '和平区', '120101000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (22, '河东区', '120102000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (23, '河西区', '120103000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (24, '南开区', '120104000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (25, '河北区', '120105000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (26, '红桥区', '120106000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (27, '东丽区', '120110000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (28, '西青区', '120111000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (29, '津南区', '120112000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (30, '北辰区', '120113000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (31, '武清区', '120114000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (32, '宝坻区', '120115000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (33, '滨海新区', '120116000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (34, '宁河区', '120117000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (35, '静海区', '120118000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (36, '蓟州区', '120119000000', 20, '0,19,20', 3, 1);
INSERT INTO `a_area` VALUES (37, '河北省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (38, '石家庄市', '130100000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (39, '长安区', '130102000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (40, '桥西区', '130104000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (41, '新华区', '130105000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (42, '井陉矿区', '130107000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (43, '裕华区', '130108000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (44, '藁城区', '130109000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (45, '鹿泉区', '130110000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (46, '栾城区', '130111000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (47, '井陉县', '130121000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (48, '正定县', '130123000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (49, '行唐县', '130125000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (50, '灵寿县', '130126000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (51, '高邑县', '130127000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (52, '深泽县', '130128000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (53, '赞皇县', '130129000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (54, '无极县', '130130000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (55, '平山县', '130131000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (56, '元氏县', '130132000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (57, '赵县', '130133000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (58, '石家庄高新技术产业开发区', '130171000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (59, '石家庄循环化工园区', '130172000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (60, '辛集市', '130181000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (61, '晋州市', '130183000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (62, '新乐市', '130184000000', 38, '0,37,38', 3, 1);
INSERT INTO `a_area` VALUES (63, '唐山市', '130200000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (64, '路南区', '130202000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (65, '路北区', '130203000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (66, '古冶区', '130204000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (67, '开平区', '130205000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (68, '丰南区', '130207000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (69, '丰润区', '130208000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (70, '曹妃甸区', '130209000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (71, '滦南县', '130224000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (72, '乐亭县', '130225000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (73, '迁西县', '130227000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (74, '玉田县', '130229000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (75, '河北唐山芦台经济开发区', '130271000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (76, '唐山市汉沽管理区', '130272000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (77, '唐山高新技术产业开发区', '130273000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (78, '河北唐山海港经济开发区', '130274000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (79, '遵化市', '130281000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (80, '迁安市', '130283000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (81, '滦州市', '130284000000', 63, '0,37,63', 3, 1);
INSERT INTO `a_area` VALUES (82, '秦皇岛市', '130300000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (83, '海港区', '130302000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (84, '山海关区', '130303000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (85, '北戴河区', '130304000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (86, '抚宁区', '130306000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (87, '青龙满族自治县', '130321000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (88, '昌黎县', '130322000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (89, '卢龙县', '130324000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (90, '秦皇岛市经济技术开发区', '130371000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (91, '北戴河新区', '130372000000', 82, '0,37,82', 3, 1);
INSERT INTO `a_area` VALUES (92, '邯郸市', '130400000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (93, '邯山区', '130402000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (94, '丛台区', '130403000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (95, '复兴区', '130404000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (96, '峰峰矿区', '130406000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (97, '肥乡区', '130407000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (98, '永年区', '130408000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (99, '临漳县', '130423000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (100, '成安县', '130424000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (101, '大名县', '130425000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (102, '涉县', '130426000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (103, '磁县', '130427000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (104, '邱县', '130430000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (105, '鸡泽县', '130431000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (106, '广平县', '130432000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (107, '馆陶县', '130433000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (108, '魏县', '130434000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (109, '曲周县', '130435000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (110, '邯郸经济技术开发区', '130471000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (111, '邯郸冀南新区', '130473000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (112, '武安市', '130481000000', 92, '0,37,92', 3, 1);
INSERT INTO `a_area` VALUES (113, '邢台市', '130500000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (114, '襄都区', '130502000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (115, '信都区', '130503000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (116, '任泽区', '130505000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (117, '南和区', '130506000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (118, '临城县', '130522000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (119, '内丘县', '130523000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (120, '柏乡县', '130524000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (121, '隆尧县', '130525000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (122, '宁晋县', '130528000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (123, '巨鹿县', '130529000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (124, '新河县', '130530000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (125, '广宗县', '130531000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (126, '平乡县', '130532000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (127, '威县', '130533000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (128, '清河县', '130534000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (129, '临西县', '130535000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (130, '河北邢台经济开发区', '130571000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (131, '南宫市', '130581000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (132, '沙河市', '130582000000', 113, '0,37,113', 3, 1);
INSERT INTO `a_area` VALUES (133, '保定市', '130600000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (134, '竞秀区', '130602000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (135, '莲池区', '130606000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (136, '满城区', '130607000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (137, '清苑区', '130608000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (138, '徐水区', '130609000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (139, '涞水县', '130623000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (140, '阜平县', '130624000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (141, '定兴县', '130626000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (142, '唐县', '130627000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (143, '高阳县', '130628000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (144, '容城县', '130629000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (145, '涞源县', '130630000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (146, '望都县', '130631000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (147, '安新县', '130632000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (148, '易县', '130633000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (149, '曲阳县', '130634000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (150, '蠡县', '130635000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (151, '顺平县', '130636000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (152, '博野县', '130637000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (153, '雄县', '130638000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (154, '保定高新技术产业开发区', '130671000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (155, '保定白沟新城', '130672000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (156, '涿州市', '130681000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (157, '定州市', '130682000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (158, '安国市', '130683000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (159, '高碑店市', '130684000000', 133, '0,37,133', 3, 1);
INSERT INTO `a_area` VALUES (160, '张家口市', '130700000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (161, '桥东区', '130702000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (162, '桥西区', '130703000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (163, '宣化区', '130705000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (164, '下花园区', '130706000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (165, '万全区', '130708000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (166, '崇礼区', '130709000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (167, '张北县', '130722000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (168, '康保县', '130723000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (169, '沽源县', '130724000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (170, '尚义县', '130725000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (171, '蔚县', '130726000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (172, '阳原县', '130727000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (173, '怀安县', '130728000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (174, '怀来县', '130730000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (175, '涿鹿县', '130731000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (176, '赤城县', '130732000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (177, '张家口经济开发区', '130771000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (178, '张家口市察北管理区', '130772000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (179, '张家口市塞北管理区', '130773000000', 160, '0,37,160', 3, 1);
INSERT INTO `a_area` VALUES (180, '承德市', '130800000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (181, '双桥区', '130802000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (182, '双滦区', '130803000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (183, '鹰手营子矿区', '130804000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (184, '承德县', '130821000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (185, '兴隆县', '130822000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (186, '滦平县', '130824000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (187, '隆化县', '130825000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (188, '丰宁满族自治县', '130826000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (189, '宽城满族自治县', '130827000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (190, '围场满族蒙古族自治县', '130828000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (191, '承德高新技术产业开发区', '130871000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (192, '平泉市', '130881000000', 180, '0,37,180', 3, 1);
INSERT INTO `a_area` VALUES (193, '沧州市', '130900000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (194, '新华区', '130902000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (195, '运河区', '130903000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (196, '沧县', '130921000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (197, '青县', '130922000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (198, '东光县', '130923000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (199, '海兴县', '130924000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (200, '盐山县', '130925000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (201, '肃宁县', '130926000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (202, '南皮县', '130927000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (203, '吴桥县', '130928000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (204, '献县', '130929000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (205, '孟村回族自治县', '130930000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (206, '河北沧州经济开发区', '130971000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (207, '沧州高新技术产业开发区', '130972000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (208, '沧州渤海新区', '130973000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (209, '泊头市', '130981000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (210, '任丘市', '130982000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (211, '黄骅市', '130983000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (212, '河间市', '130984000000', 193, '0,37,193', 3, 1);
INSERT INTO `a_area` VALUES (213, '廊坊市', '131000000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (214, '安次区', '131002000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (215, '广阳区', '131003000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (216, '固安县', '131022000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (217, '永清县', '131023000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (218, '香河县', '131024000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (219, '大城县', '131025000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (220, '文安县', '131026000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (221, '大厂回族自治县', '131028000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (222, '廊坊经济技术开发区', '131071000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (223, '霸州市', '131081000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (224, '三河市', '131082000000', 213, '0,37,213', 3, 1);
INSERT INTO `a_area` VALUES (225, '衡水市', '131100000000', 37, '0,37', 2, 1);
INSERT INTO `a_area` VALUES (226, '桃城区', '131102000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (227, '冀州区', '131103000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (228, '枣强县', '131121000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (229, '武邑县', '131122000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (230, '武强县', '131123000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (231, '饶阳县', '131124000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (232, '安平县', '131125000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (233, '故城县', '131126000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (234, '景县', '131127000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (235, '阜城县', '131128000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (236, '河北衡水高新技术产业开发区', '131171000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (237, '衡水滨湖新区', '131172000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (238, '深州市', '131182000000', 225, '0,37,225', 3, 1);
INSERT INTO `a_area` VALUES (239, '山西省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (240, '太原市', '140100000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (241, '小店区', '140105000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (242, '迎泽区', '140106000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (243, '杏花岭区', '140107000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (244, '尖草坪区', '140108000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (245, '万柏林区', '140109000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (246, '晋源区', '140110000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (247, '清徐县', '140121000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (248, '阳曲县', '140122000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (249, '娄烦县', '140123000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (250, '山西转型综合改革示范区', '140171000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (251, '古交市', '140181000000', 240, '0,239,240', 3, 1);
INSERT INTO `a_area` VALUES (252, '大同市', '140200000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (253, '新荣区', '140212000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (254, '平城区', '140213000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (255, '云冈区', '140214000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (256, '云州区', '140215000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (257, '阳高县', '140221000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (258, '天镇县', '140222000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (259, '广灵县', '140223000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (260, '灵丘县', '140224000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (261, '浑源县', '140225000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (262, '左云县', '140226000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (263, '山西大同经济开发区', '140271000000', 252, '0,239,252', 3, 1);
INSERT INTO `a_area` VALUES (264, '阳泉市', '140300000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (265, '城区', '140302000000', 264, '0,239,264', 3, 1);
INSERT INTO `a_area` VALUES (266, '矿区', '140303000000', 264, '0,239,264', 3, 1);
INSERT INTO `a_area` VALUES (267, '郊区', '140311000000', 264, '0,239,264', 3, 1);
INSERT INTO `a_area` VALUES (268, '平定县', '140321000000', 264, '0,239,264', 3, 1);
INSERT INTO `a_area` VALUES (269, '盂县', '140322000000', 264, '0,239,264', 3, 1);
INSERT INTO `a_area` VALUES (270, '长治市', '140400000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (271, '潞州区', '140403000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (272, '上党区', '140404000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (273, '屯留区', '140405000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (274, '潞城区', '140406000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (275, '襄垣县', '140423000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (276, '平顺县', '140425000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (277, '黎城县', '140426000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (278, '壶关县', '140427000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (279, '长子县', '140428000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (280, '武乡县', '140429000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (281, '沁县', '140430000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (282, '沁源县', '140431000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (283, '山西长治高新技术产业园区', '140471000000', 270, '0,239,270', 3, 1);
INSERT INTO `a_area` VALUES (284, '晋城市', '140500000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (285, '城区', '140502000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (286, '沁水县', '140521000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (287, '阳城县', '140522000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (288, '陵川县', '140524000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (289, '泽州县', '140525000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (290, '高平市', '140581000000', 284, '0,239,284', 3, 1);
INSERT INTO `a_area` VALUES (291, '朔州市', '140600000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (292, '朔城区', '140602000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (293, '平鲁区', '140603000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (294, '山阴县', '140621000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (295, '应县', '140622000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (296, '右玉县', '140623000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (297, '山西朔州经济开发区', '140671000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (298, '怀仁市', '140681000000', 291, '0,239,291', 3, 1);
INSERT INTO `a_area` VALUES (299, '晋中市', '140700000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (300, '榆次区', '140702000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (301, '太谷区', '140703000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (302, '榆社县', '140721000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (303, '左权县', '140722000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (304, '和顺县', '140723000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (305, '昔阳县', '140724000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (306, '寿阳县', '140725000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (307, '祁县', '140727000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (308, '平遥县', '140728000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (309, '灵石县', '140729000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (310, '介休市', '140781000000', 299, '0,239,299', 3, 1);
INSERT INTO `a_area` VALUES (311, '运城市', '140800000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (312, '盐湖区', '140802000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (313, '临猗县', '140821000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (314, '万荣县', '140822000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (315, '闻喜县', '140823000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (316, '稷山县', '140824000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (317, '新绛县', '140825000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (318, '绛县', '140826000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (319, '垣曲县', '140827000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (320, '夏县', '140828000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (321, '平陆县', '140829000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (322, '芮城县', '140830000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (323, '永济市', '140881000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (324, '河津市', '140882000000', 311, '0,239,311', 3, 1);
INSERT INTO `a_area` VALUES (325, '忻州市', '140900000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (326, '忻府区', '140902000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (327, '定襄县', '140921000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (328, '五台县', '140922000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (329, '代县', '140923000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (330, '繁峙县', '140924000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (331, '宁武县', '140925000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (332, '静乐县', '140926000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (333, '神池县', '140927000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (334, '五寨县', '140928000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (335, '岢岚县', '140929000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (336, '河曲县', '140930000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (337, '保德县', '140931000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (338, '偏关县', '140932000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (339, '五台山风景名胜区', '140971000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (340, '原平市', '140981000000', 325, '0,239,325', 3, 1);
INSERT INTO `a_area` VALUES (341, '临汾市', '141000000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (342, '尧都区', '141002000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (343, '曲沃县', '141021000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (344, '翼城县', '141022000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (345, '襄汾县', '141023000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (346, '洪洞县', '141024000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (347, '古县', '141025000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (348, '安泽县', '141026000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (349, '浮山县', '141027000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (350, '吉县', '141028000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (351, '乡宁县', '141029000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (352, '大宁县', '141030000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (353, '隰县', '141031000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (354, '永和县', '141032000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (355, '蒲县', '141033000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (356, '汾西县', '141034000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (357, '侯马市', '141081000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (358, '霍州市', '141082000000', 341, '0,239,341', 3, 1);
INSERT INTO `a_area` VALUES (359, '吕梁市', '141100000000', 239, '0,239', 2, 1);
INSERT INTO `a_area` VALUES (360, '离石区', '141102000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (361, '文水县', '141121000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (362, '交城县', '141122000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (363, '兴县', '141123000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (364, '临县', '141124000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (365, '柳林县', '141125000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (366, '石楼县', '141126000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (367, '岚县', '141127000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (368, '方山县', '141128000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (369, '中阳县', '141129000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (370, '交口县', '141130000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (371, '孝义市', '141181000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (372, '汾阳市', '141182000000', 359, '0,239,359', 3, 1);
INSERT INTO `a_area` VALUES (373, '内蒙古自治区', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (374, '呼和浩特市', '150100000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (375, '新城区', '150102000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (376, '回民区', '150103000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (377, '玉泉区', '150104000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (378, '赛罕区', '150105000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (379, '土默特左旗', '150121000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (380, '托克托县', '150122000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (381, '和林格尔县', '150123000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (382, '清水河县', '150124000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (383, '武川县', '150125000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (384, '呼和浩特经济技术开发区', '150172000000', 374, '0,373,374', 3, 1);
INSERT INTO `a_area` VALUES (385, '包头市', '150200000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (386, '东河区', '150202000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (387, '昆都仑区', '150203000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (388, '青山区', '150204000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (389, '石拐区', '150205000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (390, '白云鄂博矿区', '150206000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (391, '九原区', '150207000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (392, '土默特右旗', '150221000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (393, '固阳县', '150222000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (394, '达尔罕茂明安联合旗', '150223000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (395, '包头稀土高新技术产业开发区', '150271000000', 385, '0,373,385', 3, 1);
INSERT INTO `a_area` VALUES (396, '乌海市', '150300000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (397, '海勃湾区', '150302000000', 396, '0,373,396', 3, 1);
INSERT INTO `a_area` VALUES (398, '海南区', '150303000000', 396, '0,373,396', 3, 1);
INSERT INTO `a_area` VALUES (399, '乌达区', '150304000000', 396, '0,373,396', 3, 1);
INSERT INTO `a_area` VALUES (400, '赤峰市', '150400000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (401, '红山区', '150402000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (402, '元宝山区', '150403000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (403, '松山区', '150404000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (404, '阿鲁科尔沁旗', '150421000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (405, '巴林左旗', '150422000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (406, '巴林右旗', '150423000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (407, '林西县', '150424000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (408, '克什克腾旗', '150425000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (409, '翁牛特旗', '150426000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (410, '喀喇沁旗', '150428000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (411, '宁城县', '150429000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (412, '敖汉旗', '150430000000', 400, '0,373,400', 3, 1);
INSERT INTO `a_area` VALUES (413, '通辽市', '150500000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (414, '科尔沁区', '150502000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (415, '科尔沁左翼中旗', '150521000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (416, '科尔沁左翼后旗', '150522000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (417, '开鲁县', '150523000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (418, '库伦旗', '150524000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (419, '奈曼旗', '150525000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (420, '扎鲁特旗', '150526000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (421, '通辽经济技术开发区', '150571000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (422, '霍林郭勒市', '150581000000', 413, '0,373,413', 3, 1);
INSERT INTO `a_area` VALUES (423, '鄂尔多斯市', '150600000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (424, '东胜区', '150602000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (425, '康巴什区', '150603000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (426, '达拉特旗', '150621000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (427, '准格尔旗', '150622000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (428, '鄂托克前旗', '150623000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (429, '鄂托克旗', '150624000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (430, '杭锦旗', '150625000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (431, '乌审旗', '150626000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (432, '伊金霍洛旗', '150627000000', 423, '0,373,423', 3, 1);
INSERT INTO `a_area` VALUES (433, '呼伦贝尔市', '150700000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (434, '海拉尔区', '150702000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (435, '扎赉诺尔区', '150703000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (436, '阿荣旗', '150721000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (437, '莫力达瓦达斡尔族自治旗', '150722000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (438, '鄂伦春自治旗', '150723000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (439, '鄂温克族自治旗', '150724000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (440, '陈巴尔虎旗', '150725000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (441, '新巴尔虎左旗', '150726000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (442, '新巴尔虎右旗', '150727000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (443, '满洲里市', '150781000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (444, '牙克石市', '150782000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (445, '扎兰屯市', '150783000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (446, '额尔古纳市', '150784000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (447, '根河市', '150785000000', 433, '0,373,433', 3, 1);
INSERT INTO `a_area` VALUES (448, '巴彦淖尔市', '150800000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (449, '临河区', '150802000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (450, '五原县', '150821000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (451, '磴口县', '150822000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (452, '乌拉特前旗', '150823000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (453, '乌拉特中旗', '150824000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (454, '乌拉特后旗', '150825000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (455, '杭锦后旗', '150826000000', 448, '0,373,448', 3, 1);
INSERT INTO `a_area` VALUES (456, '乌兰察布市', '150900000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (457, '集宁区', '150902000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (458, '卓资县', '150921000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (459, '化德县', '150922000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (460, '商都县', '150923000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (461, '兴和县', '150924000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (462, '凉城县', '150925000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (463, '察哈尔右翼前旗', '150926000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (464, '察哈尔右翼中旗', '150927000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (465, '察哈尔右翼后旗', '150928000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (466, '四子王旗', '150929000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (467, '丰镇市', '150981000000', 456, '0,373,456', 3, 1);
INSERT INTO `a_area` VALUES (468, '兴安盟', '152200000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (469, '乌兰浩特市', '152201000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (470, '阿尔山市', '152202000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (471, '科尔沁右翼前旗', '152221000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (472, '科尔沁右翼中旗', '152222000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (473, '扎赉特旗', '152223000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (474, '突泉县', '152224000000', 468, '0,373,468', 3, 1);
INSERT INTO `a_area` VALUES (475, '锡林郭勒盟', '152500000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (476, '二连浩特市', '152501000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (477, '锡林浩特市', '152502000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (478, '阿巴嘎旗', '152522000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (479, '苏尼特左旗', '152523000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (480, '苏尼特右旗', '152524000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (481, '东乌珠穆沁旗', '152525000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (482, '西乌珠穆沁旗', '152526000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (483, '太仆寺旗', '152527000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (484, '镶黄旗', '152528000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (485, '正镶白旗', '152529000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (486, '正蓝旗', '152530000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (487, '多伦县', '152531000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (488, '乌拉盖管委会', '152571000000', 475, '0,373,475', 3, 1);
INSERT INTO `a_area` VALUES (489, '阿拉善盟', '152900000000', 373, '0,373', 2, 1);
INSERT INTO `a_area` VALUES (490, '阿拉善左旗', '152921000000', 489, '0,373,489', 3, 1);
INSERT INTO `a_area` VALUES (491, '阿拉善右旗', '152922000000', 489, '0,373,489', 3, 1);
INSERT INTO `a_area` VALUES (492, '额济纳旗', '152923000000', 489, '0,373,489', 3, 1);
INSERT INTO `a_area` VALUES (493, '内蒙古阿拉善经济开发区', '152971000000', 489, '0,373,489', 3, 1);
INSERT INTO `a_area` VALUES (494, '辽宁省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (495, '沈阳市', '210100000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (496, '和平区', '210102000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (497, '沈河区', '210103000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (498, '大东区', '210104000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (499, '皇姑区', '210105000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (500, '铁西区', '210106000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (501, '苏家屯区', '210111000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (502, '浑南区', '210112000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (503, '沈北新区', '210113000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (504, '于洪区', '210114000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (505, '辽中区', '210115000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (506, '康平县', '210123000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (507, '法库县', '210124000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (508, '新民市', '210181000000', 495, '0,494,495', 3, 1);
INSERT INTO `a_area` VALUES (509, '大连市', '210200000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (510, '中山区', '210202000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (511, '西岗区', '210203000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (512, '沙河口区', '210204000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (513, '甘井子区', '210211000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (514, '旅顺口区', '210212000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (515, '金州区', '210213000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (516, '普兰店区', '210214000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (517, '长海县', '210224000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (518, '瓦房店市', '210281000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (519, '庄河市', '210283000000', 509, '0,494,509', 3, 1);
INSERT INTO `a_area` VALUES (520, '鞍山市', '210300000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (521, '铁东区', '210302000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (522, '铁西区', '210303000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (523, '立山区', '210304000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (524, '千山区', '210311000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (525, '台安县', '210321000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (526, '岫岩满族自治县', '210323000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (527, '海城市', '210381000000', 520, '0,494,520', 3, 1);
INSERT INTO `a_area` VALUES (528, '抚顺市', '210400000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (529, '新抚区', '210402000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (530, '东洲区', '210403000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (531, '望花区', '210404000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (532, '顺城区', '210411000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (533, '抚顺县', '210421000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (534, '新宾满族自治县', '210422000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (535, '清原满族自治县', '210423000000', 528, '0,494,528', 3, 1);
INSERT INTO `a_area` VALUES (536, '本溪市', '210500000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (537, '平山区', '210502000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (538, '溪湖区', '210503000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (539, '明山区', '210504000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (540, '南芬区', '210505000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (541, '本溪满族自治县', '210521000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (542, '桓仁满族自治县', '210522000000', 536, '0,494,536', 3, 1);
INSERT INTO `a_area` VALUES (543, '丹东市', '210600000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (544, '元宝区', '210602000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (545, '振兴区', '210603000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (546, '振安区', '210604000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (547, '宽甸满族自治县', '210624000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (548, '东港市', '210681000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (549, '凤城市', '210682000000', 543, '0,494,543', 3, 1);
INSERT INTO `a_area` VALUES (550, '锦州市', '210700000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (551, '古塔区', '210702000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (552, '凌河区', '210703000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (553, '太和区', '210711000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (554, '黑山县', '210726000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (555, '义县', '210727000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (556, '凌海市', '210781000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (557, '北镇市', '210782000000', 550, '0,494,550', 3, 1);
INSERT INTO `a_area` VALUES (558, '营口市', '210800000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (559, '站前区', '210802000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (560, '西市区', '210803000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (561, '鲅鱼圈区', '210804000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (562, '老边区', '210811000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (563, '盖州市', '210881000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (564, '大石桥市', '210882000000', 558, '0,494,558', 3, 1);
INSERT INTO `a_area` VALUES (565, '阜新市', '210900000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (566, '海州区', '210902000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (567, '新邱区', '210903000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (568, '太平区', '210904000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (569, '清河门区', '210905000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (570, '细河区', '210911000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (571, '阜新蒙古族自治县', '210921000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (572, '彰武县', '210922000000', 565, '0,494,565', 3, 1);
INSERT INTO `a_area` VALUES (573, '辽阳市', '211000000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (574, '白塔区', '211002000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (575, '文圣区', '211003000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (576, '宏伟区', '211004000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (577, '弓长岭区', '211005000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (578, '太子河区', '211011000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (579, '辽阳县', '211021000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (580, '灯塔市', '211081000000', 573, '0,494,573', 3, 1);
INSERT INTO `a_area` VALUES (581, '盘锦市', '211100000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (582, '双台子区', '211102000000', 581, '0,494,581', 3, 1);
INSERT INTO `a_area` VALUES (583, '兴隆台区', '211103000000', 581, '0,494,581', 3, 1);
INSERT INTO `a_area` VALUES (584, '大洼区', '211104000000', 581, '0,494,581', 3, 1);
INSERT INTO `a_area` VALUES (585, '盘山县', '211122000000', 581, '0,494,581', 3, 1);
INSERT INTO `a_area` VALUES (586, '铁岭市', '211200000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (587, '银州区', '211202000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (588, '清河区', '211204000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (589, '铁岭县', '211221000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (590, '西丰县', '211223000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (591, '昌图县', '211224000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (592, '调兵山市', '211281000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (593, '开原市', '211282000000', 586, '0,494,586', 3, 1);
INSERT INTO `a_area` VALUES (594, '朝阳市', '211300000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (595, '双塔区', '211302000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (596, '龙城区', '211303000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (597, '朝阳县', '211321000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (598, '建平县', '211322000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (599, '喀喇沁左翼蒙古族自治县', '211324000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (600, '北票市', '211381000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (601, '凌源市', '211382000000', 594, '0,494,594', 3, 1);
INSERT INTO `a_area` VALUES (602, '葫芦岛市', '211400000000', 494, '0,494', 2, 1);
INSERT INTO `a_area` VALUES (603, '连山区', '211402000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (604, '龙港区', '211403000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (605, '南票区', '211404000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (606, '绥中县', '211421000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (607, '建昌县', '211422000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (608, '兴城市', '211481000000', 602, '0,494,602', 3, 1);
INSERT INTO `a_area` VALUES (609, '吉林省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (610, '长春市', '220100000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (611, '南关区', '220102000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (612, '宽城区', '220103000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (613, '朝阳区', '220104000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (614, '二道区', '220105000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (615, '绿园区', '220106000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (616, '双阳区', '220112000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (617, '九台区', '220113000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (618, '农安县', '220122000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (619, '长春经济技术开发区', '220171000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (620, '长春净月高新技术产业开发区', '220172000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (621, '长春高新技术产业开发区', '220173000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (622, '长春汽车经济技术开发区', '220174000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (623, '榆树市', '220182000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (624, '德惠市', '220183000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (625, '公主岭市', '220184000000', 610, '0,609,610', 3, 1);
INSERT INTO `a_area` VALUES (626, '吉林市', '220200000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (627, '昌邑区', '220202000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (628, '龙潭区', '220203000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (629, '船营区', '220204000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (630, '丰满区', '220211000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (631, '永吉县', '220221000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (632, '吉林经济开发区', '220271000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (633, '吉林高新技术产业开发区', '220272000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (634, '吉林中国新加坡食品区', '220273000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (635, '蛟河市', '220281000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (636, '桦甸市', '220282000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (637, '舒兰市', '220283000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (638, '磐石市', '220284000000', 626, '0,609,626', 3, 1);
INSERT INTO `a_area` VALUES (639, '四平市', '220300000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (640, '铁西区', '220302000000', 639, '0,609,639', 3, 1);
INSERT INTO `a_area` VALUES (641, '铁东区', '220303000000', 639, '0,609,639', 3, 1);
INSERT INTO `a_area` VALUES (642, '梨树县', '220322000000', 639, '0,609,639', 3, 1);
INSERT INTO `a_area` VALUES (643, '伊通满族自治县', '220323000000', 639, '0,609,639', 3, 1);
INSERT INTO `a_area` VALUES (644, '双辽市', '220382000000', 639, '0,609,639', 3, 1);
INSERT INTO `a_area` VALUES (645, '辽源市', '220400000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (646, '龙山区', '220402000000', 645, '0,609,645', 3, 1);
INSERT INTO `a_area` VALUES (647, '西安区', '220403000000', 645, '0,609,645', 3, 1);
INSERT INTO `a_area` VALUES (648, '东丰县', '220421000000', 645, '0,609,645', 3, 1);
INSERT INTO `a_area` VALUES (649, '东辽县', '220422000000', 645, '0,609,645', 3, 1);
INSERT INTO `a_area` VALUES (650, '通化市', '220500000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (651, '东昌区', '220502000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (652, '二道江区', '220503000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (653, '通化县', '220521000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (654, '辉南县', '220523000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (655, '柳河县', '220524000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (656, '梅河口市', '220581000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (657, '集安市', '220582000000', 650, '0,609,650', 3, 1);
INSERT INTO `a_area` VALUES (658, '白山市', '220600000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (659, '浑江区', '220602000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (660, '江源区', '220605000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (661, '抚松县', '220621000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (662, '靖宇县', '220622000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (663, '长白朝鲜族自治县', '220623000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (664, '临江市', '220681000000', 658, '0,609,658', 3, 1);
INSERT INTO `a_area` VALUES (665, '松原市', '220700000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (666, '宁江区', '220702000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (667, '前郭尔罗斯蒙古族自治县', '220721000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (668, '长岭县', '220722000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (669, '乾安县', '220723000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (670, '吉林松原经济开发区', '220771000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (671, '扶余市', '220781000000', 665, '0,609,665', 3, 1);
INSERT INTO `a_area` VALUES (672, '白城市', '220800000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (673, '洮北区', '220802000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (674, '镇赉县', '220821000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (675, '通榆县', '220822000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (676, '吉林白城经济开发区', '220871000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (677, '洮南市', '220881000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (678, '大安市', '220882000000', 672, '0,609,672', 3, 1);
INSERT INTO `a_area` VALUES (679, '延边朝鲜族自治州', '222400000000', 609, '0,609', 2, 1);
INSERT INTO `a_area` VALUES (680, '延吉市', '222401000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (681, '图们市', '222402000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (682, '敦化市', '222403000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (683, '珲春市', '222404000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (684, '龙井市', '222405000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (685, '和龙市', '222406000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (686, '汪清县', '222424000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (687, '安图县', '222426000000', 679, '0,609,679', 3, 1);
INSERT INTO `a_area` VALUES (688, '黑龙江省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (689, '哈尔滨市', '230100000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (690, '道里区', '230102000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (691, '南岗区', '230103000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (692, '道外区', '230104000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (693, '平房区', '230108000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (694, '松北区', '230109000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (695, '香坊区', '230110000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (696, '呼兰区', '230111000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (697, '阿城区', '230112000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (698, '双城区', '230113000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (699, '依兰县', '230123000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (700, '方正县', '230124000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (701, '宾县', '230125000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (702, '巴彦县', '230126000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (703, '木兰县', '230127000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (704, '通河县', '230128000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (705, '延寿县', '230129000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (706, '尚志市', '230183000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (707, '五常市', '230184000000', 689, '0,688,689', 3, 1);
INSERT INTO `a_area` VALUES (708, '齐齐哈尔市', '230200000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (709, '龙沙区', '230202000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (710, '建华区', '230203000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (711, '铁锋区', '230204000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (712, '昂昂溪区', '230205000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (713, '富拉尔基区', '230206000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (714, '碾子山区', '230207000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (715, '梅里斯达斡尔族区', '230208000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (716, '龙江县', '230221000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (717, '依安县', '230223000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (718, '泰来县', '230224000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (719, '甘南县', '230225000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (720, '富裕县', '230227000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (721, '克山县', '230229000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (722, '克东县', '230230000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (723, '拜泉县', '230231000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (724, '讷河市', '230281000000', 708, '0,688,708', 3, 1);
INSERT INTO `a_area` VALUES (725, '鸡西市', '230300000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (726, '鸡冠区', '230302000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (727, '恒山区', '230303000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (728, '滴道区', '230304000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (729, '梨树区', '230305000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (730, '城子河区', '230306000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (731, '麻山区', '230307000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (732, '鸡东县', '230321000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (733, '虎林市', '230381000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (734, '密山市', '230382000000', 725, '0,688,725', 3, 1);
INSERT INTO `a_area` VALUES (735, '鹤岗市', '230400000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (736, '向阳区', '230402000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (737, '工农区', '230403000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (738, '南山区', '230404000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (739, '兴安区', '230405000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (740, '东山区', '230406000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (741, '兴山区', '230407000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (742, '萝北县', '230421000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (743, '绥滨县', '230422000000', 735, '0,688,735', 3, 1);
INSERT INTO `a_area` VALUES (744, '双鸭山市', '230500000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (745, '尖山区', '230502000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (746, '岭东区', '230503000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (747, '四方台区', '230505000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (748, '宝山区', '230506000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (749, '集贤县', '230521000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (750, '友谊县', '230522000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (751, '宝清县', '230523000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (752, '饶河县', '230524000000', 744, '0,688,744', 3, 1);
INSERT INTO `a_area` VALUES (753, '大庆市', '230600000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (754, '萨尔图区', '230602000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (755, '龙凤区', '230603000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (756, '让胡路区', '230604000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (757, '红岗区', '230605000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (758, '大同区', '230606000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (759, '肇州县', '230621000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (760, '肇源县', '230622000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (761, '林甸县', '230623000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (762, '杜尔伯特蒙古族自治县', '230624000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (763, '大庆高新技术产业开发区', '230671000000', 753, '0,688,753', 3, 1);
INSERT INTO `a_area` VALUES (764, '伊春市', '230700000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (765, '伊美区', '230717000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (766, '乌翠区', '230718000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (767, '友好区', '230719000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (768, '嘉荫县', '230722000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (769, '汤旺县', '230723000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (770, '丰林县', '230724000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (771, '大箐山县', '230725000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (772, '南岔县', '230726000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (773, '金林区', '230751000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (774, '铁力市', '230781000000', 764, '0,688,764', 3, 1);
INSERT INTO `a_area` VALUES (775, '佳木斯市', '230800000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (776, '向阳区', '230803000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (777, '前进区', '230804000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (778, '东风区', '230805000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (779, '郊区', '230811000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (780, '桦南县', '230822000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (781, '桦川县', '230826000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (782, '汤原县', '230828000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (783, '同江市', '230881000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (784, '富锦市', '230882000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (785, '抚远市', '230883000000', 775, '0,688,775', 3, 1);
INSERT INTO `a_area` VALUES (786, '七台河市', '230900000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (787, '新兴区', '230902000000', 786, '0,688,786', 3, 1);
INSERT INTO `a_area` VALUES (788, '桃山区', '230903000000', 786, '0,688,786', 3, 1);
INSERT INTO `a_area` VALUES (789, '茄子河区', '230904000000', 786, '0,688,786', 3, 1);
INSERT INTO `a_area` VALUES (790, '勃利县', '230921000000', 786, '0,688,786', 3, 1);
INSERT INTO `a_area` VALUES (791, '牡丹江市', '231000000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (792, '东安区', '231002000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (793, '阳明区', '231003000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (794, '爱民区', '231004000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (795, '西安区', '231005000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (796, '林口县', '231025000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (797, '牡丹江经济技术开发区', '231071000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (798, '绥芬河市', '231081000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (799, '海林市', '231083000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (800, '宁安市', '231084000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (801, '穆棱市', '231085000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (802, '东宁市', '231086000000', 791, '0,688,791', 3, 1);
INSERT INTO `a_area` VALUES (803, '黑河市', '231100000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (804, '爱辉区', '231102000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (805, '逊克县', '231123000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (806, '孙吴县', '231124000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (807, '北安市', '231181000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (808, '五大连池市', '231182000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (809, '嫩江市', '231183000000', 803, '0,688,803', 3, 1);
INSERT INTO `a_area` VALUES (810, '绥化市', '231200000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (811, '北林区', '231202000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (812, '望奎县', '231221000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (813, '兰西县', '231222000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (814, '青冈县', '231223000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (815, '庆安县', '231224000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (816, '明水县', '231225000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (817, '绥棱县', '231226000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (818, '安达市', '231281000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (819, '肇东市', '231282000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (820, '海伦市', '231283000000', 810, '0,688,810', 3, 1);
INSERT INTO `a_area` VALUES (821, '大兴安岭地区', '232700000000', 688, '0,688', 2, 1);
INSERT INTO `a_area` VALUES (822, '漠河市', '232701000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (823, '呼玛县', '232721000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (824, '塔河县', '232722000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (825, '加格达奇区', '232761000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (826, '松岭区', '232762000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (827, '新林区', '232763000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (828, '呼中区', '232764000000', 821, '0,688,821', 3, 1);
INSERT INTO `a_area` VALUES (829, '上海市', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (830, '市辖区', '310100000000', 829, '0,829', 2, 1);
INSERT INTO `a_area` VALUES (831, '黄浦区', '310101000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (832, '徐汇区', '310104000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (833, '长宁区', '310105000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (834, '静安区', '310106000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (835, '普陀区', '310107000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (836, '虹口区', '310109000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (837, '杨浦区', '310110000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (838, '闵行区', '310112000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (839, '宝山区', '310113000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (840, '嘉定区', '310114000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (841, '浦东新区', '310115000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (842, '金山区', '310116000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (843, '松江区', '310117000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (844, '青浦区', '310118000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (845, '奉贤区', '310120000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (846, '崇明区', '310151000000', 830, '0,829,830', 3, 1);
INSERT INTO `a_area` VALUES (847, '江苏省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (848, '南京市', '320100000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (849, '玄武区', '320102000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (850, '秦淮区', '320104000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (851, '建邺区', '320105000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (852, '鼓楼区', '320106000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (853, '浦口区', '320111000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (854, '栖霞区', '320113000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (855, '雨花台区', '320114000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (856, '江宁区', '320115000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (857, '六合区', '320116000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (858, '溧水区', '320117000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (859, '高淳区', '320118000000', 848, '0,847,848', 3, 1);
INSERT INTO `a_area` VALUES (860, '无锡市', '320200000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (861, '锡山区', '320205000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (862, '惠山区', '320206000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (863, '滨湖区', '320211000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (864, '梁溪区', '320213000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (865, '新吴区', '320214000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (866, '江阴市', '320281000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (867, '宜兴市', '320282000000', 860, '0,847,860', 3, 1);
INSERT INTO `a_area` VALUES (868, '徐州市', '320300000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (869, '鼓楼区', '320302000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (870, '云龙区', '320303000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (871, '贾汪区', '320305000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (872, '泉山区', '320311000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (873, '铜山区', '320312000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (874, '丰县', '320321000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (875, '沛县', '320322000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (876, '睢宁县', '320324000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (877, '徐州经济技术开发区', '320371000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (878, '新沂市', '320381000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (879, '邳州市', '320382000000', 868, '0,847,868', 3, 1);
INSERT INTO `a_area` VALUES (880, '常州市', '320400000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (881, '天宁区', '320402000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (882, '钟楼区', '320404000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (883, '新北区', '320411000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (884, '武进区', '320412000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (885, '金坛区', '320413000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (886, '溧阳市', '320481000000', 880, '0,847,880', 3, 1);
INSERT INTO `a_area` VALUES (887, '苏州市', '320500000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (888, '虎丘区', '320505000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (889, '吴中区', '320506000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (890, '相城区', '320507000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (891, '姑苏区', '320508000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (892, '吴江区', '320509000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (893, '苏州工业园区', '320571000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (894, '常熟市', '320581000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (895, '张家港市', '320582000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (896, '昆山市', '320583000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (897, '太仓市', '320585000000', 887, '0,847,887', 3, 1);
INSERT INTO `a_area` VALUES (898, '南通市', '320600000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (899, '崇川区', '320602000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (900, '港闸区', '320611000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (901, '通州区', '320612000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (902, '如东县', '320623000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (903, '南通经济技术开发区', '320671000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (904, '启东市', '320681000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (905, '如皋市', '320682000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (906, '海门市', '320684000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (907, '海安市', '320685000000', 898, '0,847,898', 3, 1);
INSERT INTO `a_area` VALUES (908, '连云港市', '320700000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (909, '连云区', '320703000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (910, '海州区', '320706000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (911, '赣榆区', '320707000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (912, '东海县', '320722000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (913, '灌云县', '320723000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (914, '灌南县', '320724000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (915, '连云港经济技术开发区', '320771000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (916, '连云港高新技术产业开发区', '320772000000', 908, '0,847,908', 3, 1);
INSERT INTO `a_area` VALUES (917, '淮安市', '320800000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (918, '淮安区', '320803000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (919, '淮阴区', '320804000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (920, '清江浦区', '320812000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (921, '洪泽区', '320813000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (922, '涟水县', '320826000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (923, '盱眙县', '320830000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (924, '金湖县', '320831000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (925, '淮安经济技术开发区', '320871000000', 917, '0,847,917', 3, 1);
INSERT INTO `a_area` VALUES (926, '盐城市', '320900000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (927, '亭湖区', '320902000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (928, '盐都区', '320903000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (929, '大丰区', '320904000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (930, '响水县', '320921000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (931, '滨海县', '320922000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (932, '阜宁县', '320923000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (933, '射阳县', '320924000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (934, '建湖县', '320925000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (935, '盐城经济技术开发区', '320971000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (936, '东台市', '320981000000', 926, '0,847,926', 3, 1);
INSERT INTO `a_area` VALUES (937, '扬州市', '321000000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (938, '广陵区', '321002000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (939, '邗江区', '321003000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (940, '江都区', '321012000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (941, '宝应县', '321023000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (942, '扬州经济技术开发区', '321071000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (943, '仪征市', '321081000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (944, '高邮市', '321084000000', 937, '0,847,937', 3, 1);
INSERT INTO `a_area` VALUES (945, '镇江市', '321100000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (946, '京口区', '321102000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (947, '润州区', '321111000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (948, '丹徒区', '321112000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (949, '镇江新区', '321171000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (950, '丹阳市', '321181000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (951, '扬中市', '321182000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (952, '句容市', '321183000000', 945, '0,847,945', 3, 1);
INSERT INTO `a_area` VALUES (953, '泰州市', '321200000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (954, '海陵区', '321202000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (955, '高港区', '321203000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (956, '姜堰区', '321204000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (957, '泰州医药高新技术产业开发区', '321271000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (958, '兴化市', '321281000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (959, '靖江市', '321282000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (960, '泰兴市', '321283000000', 953, '0,847,953', 3, 1);
INSERT INTO `a_area` VALUES (961, '宿迁市', '321300000000', 847, '0,847', 2, 1);
INSERT INTO `a_area` VALUES (962, '宿城区', '321302000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (963, '宿豫区', '321311000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (964, '沭阳县', '321322000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (965, '泗阳县', '321323000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (966, '泗洪县', '321324000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (967, '宿迁经济技术开发区', '321371000000', 961, '0,847,961', 3, 1);
INSERT INTO `a_area` VALUES (968, '浙江省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (969, '杭州市', '330100000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (970, '上城区', '330102000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (971, '下城区', '330103000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (972, '江干区', '330104000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (973, '拱墅区', '330105000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (974, '西湖区', '330106000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (975, '滨江区', '330108000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (976, '萧山区', '330109000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (977, '余杭区', '330110000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (978, '富阳区', '330111000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (979, '临安区', '330112000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (980, '桐庐县', '330122000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (981, '淳安县', '330127000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (982, '建德市', '330182000000', 969, '0,968,969', 3, 1);
INSERT INTO `a_area` VALUES (983, '宁波市', '330200000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (984, '海曙区', '330203000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (985, '江北区', '330205000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (986, '北仑区', '330206000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (987, '镇海区', '330211000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (988, '鄞州区', '330212000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (989, '奉化区', '330213000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (990, '象山县', '330225000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (991, '宁海县', '330226000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (992, '余姚市', '330281000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (993, '慈溪市', '330282000000', 983, '0,968,983', 3, 1);
INSERT INTO `a_area` VALUES (994, '温州市', '330300000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (995, '鹿城区', '330302000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (996, '龙湾区', '330303000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (997, '瓯海区', '330304000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (998, '洞头区', '330305000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (999, '永嘉县', '330324000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1000, '平阳县', '330326000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1001, '苍南县', '330327000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1002, '文成县', '330328000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1003, '泰顺县', '330329000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1004, '温州经济技术开发区', '330371000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1005, '瑞安市', '330381000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1006, '乐清市', '330382000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1007, '龙港市', '330383000000', 994, '0,968,994', 3, 1);
INSERT INTO `a_area` VALUES (1008, '嘉兴市', '330400000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1009, '南湖区', '330402000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1010, '秀洲区', '330411000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1011, '嘉善县', '330421000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1012, '海盐县', '330424000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1013, '海宁市', '330481000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1014, '平湖市', '330482000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1015, '桐乡市', '330483000000', 1008, '0,968,1008', 3, 1);
INSERT INTO `a_area` VALUES (1016, '湖州市', '330500000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1017, '吴兴区', '330502000000', 1016, '0,968,1016', 3, 1);
INSERT INTO `a_area` VALUES (1018, '南浔区', '330503000000', 1016, '0,968,1016', 3, 1);
INSERT INTO `a_area` VALUES (1019, '德清县', '330521000000', 1016, '0,968,1016', 3, 1);
INSERT INTO `a_area` VALUES (1020, '长兴县', '330522000000', 1016, '0,968,1016', 3, 1);
INSERT INTO `a_area` VALUES (1021, '安吉县', '330523000000', 1016, '0,968,1016', 3, 1);
INSERT INTO `a_area` VALUES (1022, '绍兴市', '330600000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1023, '越城区', '330602000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1024, '柯桥区', '330603000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1025, '上虞区', '330604000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1026, '新昌县', '330624000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1027, '诸暨市', '330681000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1028, '嵊州市', '330683000000', 1022, '0,968,1022', 3, 1);
INSERT INTO `a_area` VALUES (1029, '金华市', '330700000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1030, '婺城区', '330702000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1031, '金东区', '330703000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1032, '武义县', '330723000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1033, '浦江县', '330726000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1034, '磐安县', '330727000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1035, '兰溪市', '330781000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1036, '义乌市', '330782000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1037, '东阳市', '330783000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1038, '永康市', '330784000000', 1029, '0,968,1029', 3, 1);
INSERT INTO `a_area` VALUES (1039, '衢州市', '330800000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1040, '柯城区', '330802000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1041, '衢江区', '330803000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1042, '常山县', '330822000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1043, '开化县', '330824000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1044, '龙游县', '330825000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1045, '江山市', '330881000000', 1039, '0,968,1039', 3, 1);
INSERT INTO `a_area` VALUES (1046, '舟山市', '330900000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1047, '定海区', '330902000000', 1046, '0,968,1046', 3, 1);
INSERT INTO `a_area` VALUES (1048, '普陀区', '330903000000', 1046, '0,968,1046', 3, 1);
INSERT INTO `a_area` VALUES (1049, '岱山县', '330921000000', 1046, '0,968,1046', 3, 1);
INSERT INTO `a_area` VALUES (1050, '嵊泗县', '330922000000', 1046, '0,968,1046', 3, 1);
INSERT INTO `a_area` VALUES (1051, '台州市', '331000000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1052, '椒江区', '331002000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1053, '黄岩区', '331003000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1054, '路桥区', '331004000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1055, '三门县', '331022000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1056, '天台县', '331023000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1057, '仙居县', '331024000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1058, '温岭市', '331081000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1059, '临海市', '331082000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1060, '玉环市', '331083000000', 1051, '0,968,1051', 3, 1);
INSERT INTO `a_area` VALUES (1061, '丽水市', '331100000000', 968, '0,968', 2, 1);
INSERT INTO `a_area` VALUES (1062, '莲都区', '331102000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1063, '青田县', '331121000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1064, '缙云县', '331122000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1065, '遂昌县', '331123000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1066, '松阳县', '331124000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1067, '云和县', '331125000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1068, '庆元县', '331126000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1069, '景宁畲族自治县', '331127000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1070, '龙泉市', '331181000000', 1061, '0,968,1061', 3, 1);
INSERT INTO `a_area` VALUES (1071, '安徽省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1072, '合肥市', '340100000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1073, '瑶海区', '340102000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1074, '庐阳区', '340103000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1075, '蜀山区', '340104000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1076, '包河区', '340111000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1077, '长丰县', '340121000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1078, '肥东县', '340122000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1079, '肥西县', '340123000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1080, '庐江县', '340124000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1081, '合肥高新技术产业开发区', '340171000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1082, '合肥经济技术开发区', '340172000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1083, '合肥新站高新技术产业开发区', '340173000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1084, '巢湖市', '340181000000', 1072, '0,1071,1072', 3, 1);
INSERT INTO `a_area` VALUES (1085, '芜湖市', '340200000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1086, '镜湖区', '340202000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1087, '弋江区', '340203000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1088, '鸠江区', '340207000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1089, '三山区', '340208000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1090, '芜湖县', '340221000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1091, '繁昌县', '340222000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1092, '南陵县', '340223000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1093, '芜湖经济技术开发区', '340271000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1094, '安徽芜湖长江大桥经济开发区', '340272000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1095, '无为市', '340281000000', 1085, '0,1071,1085', 3, 1);
INSERT INTO `a_area` VALUES (1096, '蚌埠市', '340300000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1097, '龙子湖区', '340302000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1098, '蚌山区', '340303000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1099, '禹会区', '340304000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1100, '淮上区', '340311000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1101, '怀远县', '340321000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1102, '五河县', '340322000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1103, '固镇县', '340323000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1104, '蚌埠市高新技术开发区', '340371000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1105, '蚌埠市经济开发区', '340372000000', 1096, '0,1071,1096', 3, 1);
INSERT INTO `a_area` VALUES (1106, '淮南市', '340400000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1107, '大通区', '340402000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1108, '田家庵区', '340403000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1109, '谢家集区', '340404000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1110, '八公山区', '340405000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1111, '潘集区', '340406000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1112, '凤台县', '340421000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1113, '寿县', '340422000000', 1106, '0,1071,1106', 3, 1);
INSERT INTO `a_area` VALUES (1114, '马鞍山市', '340500000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1115, '花山区', '340503000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1116, '雨山区', '340504000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1117, '博望区', '340506000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1118, '当涂县', '340521000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1119, '含山县', '340522000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1120, '和县', '340523000000', 1114, '0,1071,1114', 3, 1);
INSERT INTO `a_area` VALUES (1121, '淮北市', '340600000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1122, '杜集区', '340602000000', 1121, '0,1071,1121', 3, 1);
INSERT INTO `a_area` VALUES (1123, '相山区', '340603000000', 1121, '0,1071,1121', 3, 1);
INSERT INTO `a_area` VALUES (1124, '烈山区', '340604000000', 1121, '0,1071,1121', 3, 1);
INSERT INTO `a_area` VALUES (1125, '濉溪县', '340621000000', 1121, '0,1071,1121', 3, 1);
INSERT INTO `a_area` VALUES (1126, '铜陵市', '340700000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1127, '铜官区', '340705000000', 1126, '0,1071,1126', 3, 1);
INSERT INTO `a_area` VALUES (1128, '义安区', '340706000000', 1126, '0,1071,1126', 3, 1);
INSERT INTO `a_area` VALUES (1129, '郊区', '340711000000', 1126, '0,1071,1126', 3, 1);
INSERT INTO `a_area` VALUES (1130, '枞阳县', '340722000000', 1126, '0,1071,1126', 3, 1);
INSERT INTO `a_area` VALUES (1131, '安庆市', '340800000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1132, '迎江区', '340802000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1133, '大观区', '340803000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1134, '宜秀区', '340811000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1135, '怀宁县', '340822000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1136, '太湖县', '340825000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1137, '宿松县', '340826000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1138, '望江县', '340827000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1139, '岳西县', '340828000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1140, '安徽安庆经济开发区', '340871000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1141, '桐城市', '340881000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1142, '潜山市', '340882000000', 1131, '0,1071,1131', 3, 1);
INSERT INTO `a_area` VALUES (1143, '黄山市', '341000000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1144, '屯溪区', '341002000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1145, '黄山区', '341003000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1146, '徽州区', '341004000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1147, '歙县', '341021000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1148, '休宁县', '341022000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1149, '黟县', '341023000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1150, '祁门县', '341024000000', 1143, '0,1071,1143', 3, 1);
INSERT INTO `a_area` VALUES (1151, '滁州市', '341100000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1152, '琅琊区', '341102000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1153, '南谯区', '341103000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1154, '来安县', '341122000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1155, '全椒县', '341124000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1156, '定远县', '341125000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1157, '凤阳县', '341126000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1158, '苏滁现代产业园', '341171000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1159, '滁州经济技术开发区', '341172000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1160, '天长市', '341181000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1161, '明光市', '341182000000', 1151, '0,1071,1151', 3, 1);
INSERT INTO `a_area` VALUES (1162, '阜阳市', '341200000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1163, '颍州区', '341202000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1164, '颍东区', '341203000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1165, '颍泉区', '341204000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1166, '临泉县', '341221000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1167, '太和县', '341222000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1168, '阜南县', '341225000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1169, '颍上县', '341226000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1170, '阜阳合肥现代产业园区', '341271000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1171, '阜阳经济技术开发区', '341272000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1172, '界首市', '341282000000', 1162, '0,1071,1162', 3, 1);
INSERT INTO `a_area` VALUES (1173, '宿州市', '341300000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1174, '六安市', '341500000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1175, '金安区', '341502000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1176, '裕安区', '341503000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1177, '叶集区', '341504000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1178, '霍邱县', '341522000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1179, '舒城县', '341523000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1180, '金寨县', '341524000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1181, '霍山县', '341525000000', 1174, '0,1071,1174', 3, 1);
INSERT INTO `a_area` VALUES (1182, '亳州市', '341600000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1183, '谯城区', '341602000000', 1182, '0,1071,1182', 3, 1);
INSERT INTO `a_area` VALUES (1184, '涡阳县', '341621000000', 1182, '0,1071,1182', 3, 1);
INSERT INTO `a_area` VALUES (1185, '蒙城县', '341622000000', 1182, '0,1071,1182', 3, 1);
INSERT INTO `a_area` VALUES (1186, '利辛县', '341623000000', 1182, '0,1071,1182', 3, 1);
INSERT INTO `a_area` VALUES (1187, '池州市', '341700000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1188, '贵池区', '341702000000', 1187, '0,1071,1187', 3, 1);
INSERT INTO `a_area` VALUES (1189, '东至县', '341721000000', 1187, '0,1071,1187', 3, 1);
INSERT INTO `a_area` VALUES (1190, '石台县', '341722000000', 1187, '0,1071,1187', 3, 1);
INSERT INTO `a_area` VALUES (1191, '青阳县', '341723000000', 1187, '0,1071,1187', 3, 1);
INSERT INTO `a_area` VALUES (1192, '宣城市', '341800000000', 1071, '0,1071', 2, 1);
INSERT INTO `a_area` VALUES (1193, '宣州区', '341802000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1194, '郎溪县', '341821000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1195, '泾县', '341823000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1196, '绩溪县', '341824000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1197, '旌德县', '341825000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1198, '宣城市经济开发区', '341871000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1199, '宁国市', '341881000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1200, '广德市', '341882000000', 1192, '0,1071,1192', 3, 1);
INSERT INTO `a_area` VALUES (1201, '福建省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1202, '福州市', '350100000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1203, '鼓楼区', '350102000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1204, '台江区', '350103000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1205, '仓山区', '350104000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1206, '马尾区', '350105000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1207, '晋安区', '350111000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1208, '长乐区', '350112000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1209, '闽侯县', '350121000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1210, '连江县', '350122000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1211, '罗源县', '350123000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1212, '闽清县', '350124000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1213, '永泰县', '350125000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1214, '平潭县', '350128000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1215, '福清市', '350181000000', 1202, '0,1201,1202', 3, 1);
INSERT INTO `a_area` VALUES (1216, '厦门市', '350200000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1217, '思明区', '350203000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1218, '海沧区', '350205000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1219, '湖里区', '350206000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1220, '集美区', '350211000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1221, '同安区', '350212000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1222, '翔安区', '350213000000', 1216, '0,1201,1216', 3, 1);
INSERT INTO `a_area` VALUES (1223, '莆田市', '350300000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1224, '城厢区', '350302000000', 1223, '0,1201,1223', 3, 1);
INSERT INTO `a_area` VALUES (1225, '涵江区', '350303000000', 1223, '0,1201,1223', 3, 1);
INSERT INTO `a_area` VALUES (1226, '荔城区', '350304000000', 1223, '0,1201,1223', 3, 1);
INSERT INTO `a_area` VALUES (1227, '秀屿区', '350305000000', 1223, '0,1201,1223', 3, 1);
INSERT INTO `a_area` VALUES (1228, '仙游县', '350322000000', 1223, '0,1201,1223', 3, 1);
INSERT INTO `a_area` VALUES (1229, '三明市', '350400000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1230, '梅列区', '350402000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1231, '三元区', '350403000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1232, '明溪县', '350421000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1233, '清流县', '350423000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1234, '宁化县', '350424000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1235, '大田县', '350425000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1236, '尤溪县', '350426000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1237, '沙县', '350427000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1238, '将乐县', '350428000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1239, '泰宁县', '350429000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1240, '建宁县', '350430000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1241, '永安市', '350481000000', 1229, '0,1201,1229', 3, 1);
INSERT INTO `a_area` VALUES (1242, '泉州市', '350500000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1243, '鲤城区', '350502000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1244, '丰泽区', '350503000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1245, '洛江区', '350504000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1246, '泉港区', '350505000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1247, '惠安县', '350521000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1248, '安溪县', '350524000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1249, '永春县', '350525000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1250, '德化县', '350526000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1251, '石狮市', '350581000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1252, '晋江市', '350582000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1253, '南安市', '350583000000', 1242, '0,1201,1242', 3, 1);
INSERT INTO `a_area` VALUES (1254, '漳州市', '350600000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1255, '芗城区', '350602000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1256, '龙文区', '350603000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1257, '云霄县', '350622000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1258, '漳浦县', '350623000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1259, '诏安县', '350624000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1260, '长泰县', '350625000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1261, '东山县', '350626000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1262, '南靖县', '350627000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1263, '平和县', '350628000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1264, '华安县', '350629000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1265, '龙海市', '350681000000', 1254, '0,1201,1254', 3, 1);
INSERT INTO `a_area` VALUES (1266, '南平市', '350700000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1267, '延平区', '350702000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1268, '建阳区', '350703000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1269, '顺昌县', '350721000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1270, '浦城县', '350722000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1271, '光泽县', '350723000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1272, '松溪县', '350724000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1273, '政和县', '350725000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1274, '邵武市', '350781000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1275, '武夷山市', '350782000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1276, '建瓯市', '350783000000', 1266, '0,1201,1266', 3, 1);
INSERT INTO `a_area` VALUES (1277, '龙岩市', '350800000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1278, '新罗区', '350802000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1279, '永定区', '350803000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1280, '长汀县', '350821000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1281, '上杭县', '350823000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1282, '武平县', '350824000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1283, '连城县', '350825000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1284, '漳平市', '350881000000', 1277, '0,1201,1277', 3, 1);
INSERT INTO `a_area` VALUES (1285, '宁德市', '350900000000', 1201, '0,1201', 2, 1);
INSERT INTO `a_area` VALUES (1286, '蕉城区', '350902000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1287, '霞浦县', '350921000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1288, '古田县', '350922000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1289, '屏南县', '350923000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1290, '寿宁县', '350924000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1291, '周宁县', '350925000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1292, '柘荣县', '350926000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1293, '福安市', '350981000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1294, '福鼎市', '350982000000', 1285, '0,1201,1285', 3, 1);
INSERT INTO `a_area` VALUES (1295, '江西省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1296, '南昌市', '360100000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1297, '东湖区', '360102000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1298, '西湖区', '360103000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1299, '青云谱区', '360104000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1300, '青山湖区', '360111000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1301, '新建区', '360112000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1302, '红谷滩区', '360113000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1303, '南昌县', '360121000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1304, '安义县', '360123000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1305, '进贤县', '360124000000', 1296, '0,1295,1296', 3, 1);
INSERT INTO `a_area` VALUES (1306, '景德镇市', '360200000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1307, '昌江区', '360202000000', 1306, '0,1295,1306', 3, 1);
INSERT INTO `a_area` VALUES (1308, '珠山区', '360203000000', 1306, '0,1295,1306', 3, 1);
INSERT INTO `a_area` VALUES (1309, '浮梁县', '360222000000', 1306, '0,1295,1306', 3, 1);
INSERT INTO `a_area` VALUES (1310, '乐平市', '360281000000', 1306, '0,1295,1306', 3, 1);
INSERT INTO `a_area` VALUES (1311, '萍乡市', '360300000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1312, '安源区', '360302000000', 1311, '0,1295,1311', 3, 1);
INSERT INTO `a_area` VALUES (1313, '湘东区', '360313000000', 1311, '0,1295,1311', 3, 1);
INSERT INTO `a_area` VALUES (1314, '莲花县', '360321000000', 1311, '0,1295,1311', 3, 1);
INSERT INTO `a_area` VALUES (1315, '上栗县', '360322000000', 1311, '0,1295,1311', 3, 1);
INSERT INTO `a_area` VALUES (1316, '芦溪县', '360323000000', 1311, '0,1295,1311', 3, 1);
INSERT INTO `a_area` VALUES (1317, '九江市', '360400000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1318, '濂溪区', '360402000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1319, '浔阳区', '360403000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1320, '柴桑区', '360404000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1321, '武宁县', '360423000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1322, '修水县', '360424000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1323, '永修县', '360425000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1324, '德安县', '360426000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1325, '都昌县', '360428000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1326, '湖口县', '360429000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1327, '彭泽县', '360430000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1328, '瑞昌市', '360481000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1329, '共青城市', '360482000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1330, '庐山市', '360483000000', 1317, '0,1295,1317', 3, 1);
INSERT INTO `a_area` VALUES (1331, '新余市', '360500000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1332, '渝水区', '360502000000', 1331, '0,1295,1331', 3, 1);
INSERT INTO `a_area` VALUES (1333, '分宜县', '360521000000', 1331, '0,1295,1331', 3, 1);
INSERT INTO `a_area` VALUES (1334, '鹰潭市', '360600000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1335, '月湖区', '360602000000', 1334, '0,1295,1334', 3, 1);
INSERT INTO `a_area` VALUES (1336, '余江区', '360603000000', 1334, '0,1295,1334', 3, 1);
INSERT INTO `a_area` VALUES (1337, '贵溪市', '360681000000', 1334, '0,1295,1334', 3, 1);
INSERT INTO `a_area` VALUES (1338, '赣州市', '360700000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1339, '章贡区', '360702000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1340, '南康区', '360703000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1341, '赣县区', '360704000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1342, '信丰县', '360722000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1343, '大余县', '360723000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1344, '上犹县', '360724000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1345, '崇义县', '360725000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1346, '安远县', '360726000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1347, '定南县', '360728000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1348, '全南县', '360729000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1349, '宁都县', '360730000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1350, '于都县', '360731000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1351, '兴国县', '360732000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1352, '会昌县', '360733000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1353, '寻乌县', '360734000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1354, '石城县', '360735000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1355, '瑞金市', '360781000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1356, '龙南市', '360783000000', 1338, '0,1295,1338', 3, 1);
INSERT INTO `a_area` VALUES (1357, '吉安市', '360800000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1358, '吉州区', '360802000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1359, '青原区', '360803000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1360, '吉安县', '360821000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1361, '吉水县', '360822000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1362, '峡江县', '360823000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1363, '新干县', '360824000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1364, '永丰县', '360825000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1365, '泰和县', '360826000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1366, '遂川县', '360827000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1367, '万安县', '360828000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1368, '安福县', '360829000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1369, '永新县', '360830000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1370, '井冈山市', '360881000000', 1357, '0,1295,1357', 3, 1);
INSERT INTO `a_area` VALUES (1371, '宜春市', '360900000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1372, '袁州区', '360902000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1373, '奉新县', '360921000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1374, '万载县', '360922000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1375, '上高县', '360923000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1376, '宜丰县', '360924000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1377, '靖安县', '360925000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1378, '铜鼓县', '360926000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1379, '丰城市', '360981000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1380, '樟树市', '360982000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1381, '高安市', '360983000000', 1371, '0,1295,1371', 3, 1);
INSERT INTO `a_area` VALUES (1382, '抚州市', '361000000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1383, '临川区', '361002000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1384, '东乡区', '361003000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1385, '南城县', '361021000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1386, '黎川县', '361022000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1387, '南丰县', '361023000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1388, '崇仁县', '361024000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1389, '乐安县', '361025000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1390, '宜黄县', '361026000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1391, '金溪县', '361027000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1392, '资溪县', '361028000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1393, '广昌县', '361030000000', 1382, '0,1295,1382', 3, 1);
INSERT INTO `a_area` VALUES (1394, '上饶市', '361100000000', 1295, '0,1295', 2, 1);
INSERT INTO `a_area` VALUES (1395, '信州区', '361102000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1396, '广丰区', '361103000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1397, '广信区', '361104000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1398, '玉山县', '361123000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1399, '铅山县', '361124000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1400, '横峰县', '361125000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1401, '弋阳县', '361126000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1402, '余干县', '361127000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1403, '鄱阳县', '361128000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1404, '万年县', '361129000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1405, '婺源县', '361130000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1406, '德兴市', '361181000000', 1394, '0,1295,1394', 3, 1);
INSERT INTO `a_area` VALUES (1407, '山东省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1408, '济南市', '370100000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1409, '历下区', '370102000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1410, '市中区', '370103000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1411, '槐荫区', '370104000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1412, '天桥区', '370105000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1413, '历城区', '370112000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1414, '长清区', '370113000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1415, '章丘区', '370114000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1416, '济阳区', '370115000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1417, '莱芜区', '370116000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1418, '钢城区', '370117000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1419, '平阴县', '370124000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1420, '商河县', '370126000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1421, '济南高新技术产业开发区', '370171000000', 1408, '0,1407,1408', 3, 1);
INSERT INTO `a_area` VALUES (1422, '青岛市', '370200000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1423, '市南区', '370202000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1424, '市北区', '370203000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1425, '黄岛区', '370211000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1426, '崂山区', '370212000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1427, '李沧区', '370213000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1428, '城阳区', '370214000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1429, '即墨区', '370215000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1430, '青岛高新技术产业开发区', '370271000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1431, '胶州市', '370281000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1432, '平度市', '370283000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1433, '莱西市', '370285000000', 1422, '0,1407,1422', 3, 1);
INSERT INTO `a_area` VALUES (1434, '淄博市', '370300000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1435, '淄川区', '370302000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1436, '张店区', '370303000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1437, '博山区', '370304000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1438, '临淄区', '370305000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1439, '周村区', '370306000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1440, '桓台县', '370321000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1441, '高青县', '370322000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1442, '沂源县', '370323000000', 1434, '0,1407,1434', 3, 1);
INSERT INTO `a_area` VALUES (1443, '枣庄市', '370400000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1444, '市中区', '370402000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1445, '薛城区', '370403000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1446, '峄城区', '370404000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1447, '台儿庄区', '370405000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1448, '山亭区', '370406000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1449, '滕州市', '370481000000', 1443, '0,1407,1443', 3, 1);
INSERT INTO `a_area` VALUES (1450, '东营市', '370500000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1451, '东营区', '370502000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1452, '河口区', '370503000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1453, '垦利区', '370505000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1454, '利津县', '370522000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1455, '广饶县', '370523000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1456, '东营经济技术开发区', '370571000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1457, '东营港经济开发区', '370572000000', 1450, '0,1407,1450', 3, 1);
INSERT INTO `a_area` VALUES (1458, '烟台市', '370600000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1459, '芝罘区', '370602000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1460, '福山区', '370611000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1461, '牟平区', '370612000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1462, '莱山区', '370613000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1463, '蓬莱区', '370614000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1464, '烟台高新技术产业开发区', '370671000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1465, '烟台经济技术开发区', '370672000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1466, '龙口市', '370681000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1467, '莱阳市', '370682000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1468, '莱州市', '370683000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1469, '招远市', '370685000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1470, '栖霞市', '370686000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1471, '海阳市', '370687000000', 1458, '0,1407,1458', 3, 1);
INSERT INTO `a_area` VALUES (1472, '潍坊市', '370700000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1473, '潍城区', '370702000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1474, '寒亭区', '370703000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1475, '坊子区', '370704000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1476, '奎文区', '370705000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1477, '临朐县', '370724000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1478, '昌乐县', '370725000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1479, '潍坊滨海经济技术开发区', '370772000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1480, '青州市', '370781000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1481, '诸城市', '370782000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1482, '寿光市', '370783000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1483, '安丘市', '370784000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1484, '高密市', '370785000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1485, '昌邑市', '370786000000', 1472, '0,1407,1472', 3, 1);
INSERT INTO `a_area` VALUES (1486, '济宁市', '370800000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1487, '任城区', '370811000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1488, '兖州区', '370812000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1489, '微山县', '370826000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1490, '鱼台县', '370827000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1491, '金乡县', '370828000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1492, '嘉祥县', '370829000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1493, '汶上县', '370830000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1494, '泗水县', '370831000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1495, '梁山县', '370832000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1496, '济宁高新技术产业开发区', '370871000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1497, '曲阜市', '370881000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1498, '邹城市', '370883000000', 1486, '0,1407,1486', 3, 1);
INSERT INTO `a_area` VALUES (1499, '泰安市', '370900000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1500, '泰山区', '370902000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1501, '岱岳区', '370911000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1502, '宁阳县', '370921000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1503, '东平县', '370923000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1504, '新泰市', '370982000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1505, '肥城市', '370983000000', 1499, '0,1407,1499', 3, 1);
INSERT INTO `a_area` VALUES (1506, '威海市', '371000000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1507, '环翠区', '371002000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1508, '文登区', '371003000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1509, '威海火炬高技术产业开发区', '371071000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1510, '威海经济技术开发区', '371072000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1511, '威海临港经济技术开发区', '371073000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1512, '荣成市', '371082000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1513, '乳山市', '371083000000', 1506, '0,1407,1506', 3, 1);
INSERT INTO `a_area` VALUES (1514, '日照市', '371100000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1515, '东港区', '371102000000', 1514, '0,1407,1514', 3, 1);
INSERT INTO `a_area` VALUES (1516, '岚山区', '371103000000', 1514, '0,1407,1514', 3, 1);
INSERT INTO `a_area` VALUES (1517, '五莲县', '371121000000', 1514, '0,1407,1514', 3, 1);
INSERT INTO `a_area` VALUES (1518, '莒县', '371122000000', 1514, '0,1407,1514', 3, 1);
INSERT INTO `a_area` VALUES (1519, '日照经济技术开发区', '371171000000', 1514, '0,1407,1514', 3, 1);
INSERT INTO `a_area` VALUES (1520, '临沂市', '371300000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1521, '兰山区', '371302000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1522, '罗庄区', '371311000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1523, '河东区', '371312000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1524, '沂南县', '371321000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1525, '郯城县', '371322000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1526, '沂水县', '371323000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1527, '兰陵县', '371324000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1528, '费县', '371325000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1529, '平邑县', '371326000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1530, '莒南县', '371327000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1531, '蒙阴县', '371328000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1532, '临沭县', '371329000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1533, '临沂高新技术产业开发区', '371371000000', 1520, '0,1407,1520', 3, 1);
INSERT INTO `a_area` VALUES (1534, '德州市', '371400000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1535, '德城区', '371402000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1536, '陵城区', '371403000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1537, '宁津县', '371422000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1538, '庆云县', '371423000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1539, '临邑县', '371424000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1540, '齐河县', '371425000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1541, '平原县', '371426000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1542, '夏津县', '371427000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1543, '武城县', '371428000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1544, '德州经济技术开发区', '371471000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1545, '德州运河经济开发区', '371472000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1546, '乐陵市', '371481000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1547, '禹城市', '371482000000', 1534, '0,1407,1534', 3, 1);
INSERT INTO `a_area` VALUES (1548, '聊城市', '371500000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1549, '东昌府区', '371502000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1550, '茌平区', '371503000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1551, '阳谷县', '371521000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1552, '莘县', '371522000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1553, '东阿县', '371524000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1554, '冠县', '371525000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1555, '高唐县', '371526000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1556, '临清市', '371581000000', 1548, '0,1407,1548', 3, 1);
INSERT INTO `a_area` VALUES (1557, '滨州市', '371600000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1558, '滨城区', '371602000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1559, '沾化区', '371603000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1560, '惠民县', '371621000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1561, '阳信县', '371622000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1562, '无棣县', '371623000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1563, '博兴县', '371625000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1564, '邹平市', '371681000000', 1557, '0,1407,1557', 3, 1);
INSERT INTO `a_area` VALUES (1565, '菏泽市', '371700000000', 1407, '0,1407', 2, 1);
INSERT INTO `a_area` VALUES (1566, '牡丹区', '371702000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1567, '定陶区', '371703000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1568, '曹县', '371721000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1569, '单县', '371722000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1570, '成武县', '371723000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1571, '巨野县', '371724000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1572, '郓城县', '371725000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1573, '鄄城县', '371726000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1574, '东明县', '371728000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1575, '菏泽经济技术开发区', '371771000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1576, '菏泽高新技术开发区', '371772000000', 1565, '0,1407,1565', 3, 1);
INSERT INTO `a_area` VALUES (1577, '河南省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1578, '郑州市', '410100000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1579, '中原区', '410102000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1580, '二七区', '410103000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1581, '管城回族区', '410104000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1582, '金水区', '410105000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1583, '上街区', '410106000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1584, '惠济区', '410108000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1585, '中牟县', '410122000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1586, '郑州经济技术开发区', '410171000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1587, '郑州高新技术产业开发区', '410172000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1588, '郑州航空港经济综合实验区', '410173000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1589, '巩义市', '410181000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1590, '荥阳市', '410182000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1591, '新密市', '410183000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1592, '新郑市', '410184000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1593, '登封市', '410185000000', 1578, '0,1577,1578', 3, 1);
INSERT INTO `a_area` VALUES (1594, '开封市', '410200000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1595, '龙亭区', '410202000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1596, '顺河回族区', '410203000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1597, '鼓楼区', '410204000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1598, '禹王台区', '410205000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1599, '祥符区', '410212000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1600, '杞县', '410221000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1601, '通许县', '410222000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1602, '尉氏县', '410223000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1603, '兰考县', '410225000000', 1594, '0,1577,1594', 3, 1);
INSERT INTO `a_area` VALUES (1604, '洛阳市', '410300000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1605, '平顶山市', '410400000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1606, '新华区', '410402000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1607, '卫东区', '410403000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1608, '石龙区', '410404000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1609, '湛河区', '410411000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1610, '宝丰县', '410421000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1611, '叶县', '410422000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1612, '鲁山县', '410423000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1613, '郏县', '410425000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1614, '平顶山高新技术产业开发区', '410471000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1615, '平顶山市城乡一体化示范区', '410472000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1616, '舞钢市', '410481000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1617, '汝州市', '410482000000', 1605, '0,1577,1605', 3, 1);
INSERT INTO `a_area` VALUES (1618, '安阳市', '410500000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1619, '文峰区', '410502000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1620, '北关区', '410503000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1621, '殷都区', '410505000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1622, '龙安区', '410506000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1623, '安阳县', '410522000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1624, '汤阴县', '410523000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1625, '滑县', '410526000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1626, '内黄县', '410527000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1627, '安阳高新技术产业开发区', '410571000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1628, '林州市', '410581000000', 1618, '0,1577,1618', 3, 1);
INSERT INTO `a_area` VALUES (1629, '鹤壁市', '410600000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1630, '鹤山区', '410602000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1631, '山城区', '410603000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1632, '淇滨区', '410611000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1633, '浚县', '410621000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1634, '淇县', '410622000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1635, '鹤壁经济技术开发区', '410671000000', 1629, '0,1577,1629', 3, 1);
INSERT INTO `a_area` VALUES (1636, '新乡市', '410700000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1637, '红旗区', '410702000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1638, '卫滨区', '410703000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1639, '凤泉区', '410704000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1640, '牧野区', '410711000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1641, '新乡县', '410721000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1642, '获嘉县', '410724000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1643, '原阳县', '410725000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1644, '延津县', '410726000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1645, '封丘县', '410727000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1646, '新乡高新技术产业开发区', '410771000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1647, '新乡经济技术开发区', '410772000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1648, '新乡市平原城乡一体化示范区', '410773000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1649, '卫辉市', '410781000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1650, '辉县市', '410782000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1651, '长垣市', '410783000000', 1636, '0,1577,1636', 3, 1);
INSERT INTO `a_area` VALUES (1652, '焦作市', '410800000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1653, '解放区', '410802000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1654, '中站区', '410803000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1655, '马村区', '410804000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1656, '山阳区', '410811000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1657, '修武县', '410821000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1658, '博爱县', '410822000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1659, '武陟县', '410823000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1660, '温县', '410825000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1661, '焦作城乡一体化示范区', '410871000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1662, '沁阳市', '410882000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1663, '孟州市', '410883000000', 1652, '0,1577,1652', 3, 1);
INSERT INTO `a_area` VALUES (1664, '濮阳市', '410900000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1665, '华龙区', '410902000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1666, '清丰县', '410922000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1667, '南乐县', '410923000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1668, '范县', '410926000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1669, '台前县', '410927000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1670, '濮阳县', '410928000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1671, '河南濮阳工业园区', '410971000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1672, '濮阳经济技术开发区', '410972000000', 1664, '0,1577,1664', 3, 1);
INSERT INTO `a_area` VALUES (1673, '许昌市', '411000000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1674, '魏都区', '411002000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1675, '建安区', '411003000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1676, '鄢陵县', '411024000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1677, '襄城县', '411025000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1678, '许昌经济技术开发区', '411071000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1679, '禹州市', '411081000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1680, '长葛市', '411082000000', 1673, '0,1577,1673', 3, 1);
INSERT INTO `a_area` VALUES (1681, '漯河市', '411100000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1682, '源汇区', '411102000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1683, '郾城区', '411103000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1684, '召陵区', '411104000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1685, '舞阳县', '411121000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1686, '临颍县', '411122000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1687, '漯河经济技术开发区', '411171000000', 1681, '0,1577,1681', 3, 1);
INSERT INTO `a_area` VALUES (1688, '三门峡市', '411200000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1689, '湖滨区', '411202000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1690, '陕州区', '411203000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1691, '渑池县', '411221000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1692, '卢氏县', '411224000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1693, '河南三门峡经济开发区', '411271000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1694, '义马市', '411281000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1695, '灵宝市', '411282000000', 1688, '0,1577,1688', 3, 1);
INSERT INTO `a_area` VALUES (1696, '南阳市', '411300000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1697, '宛城区', '411302000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1698, '卧龙区', '411303000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1699, '南召县', '411321000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1700, '方城县', '411322000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1701, '西峡县', '411323000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1702, '镇平县', '411324000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1703, '内乡县', '411325000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1704, '淅川县', '411326000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1705, '社旗县', '411327000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1706, '唐河县', '411328000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1707, '新野县', '411329000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1708, '桐柏县', '411330000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1709, '南阳高新技术产业开发区', '411371000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1710, '南阳市城乡一体化示范区', '411372000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1711, '邓州市', '411381000000', 1696, '0,1577,1696', 3, 1);
INSERT INTO `a_area` VALUES (1712, '商丘市', '411400000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1713, '梁园区', '411402000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1714, '睢阳区', '411403000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1715, '民权县', '411421000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1716, '睢县', '411422000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1717, '宁陵县', '411423000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1718, '柘城县', '411424000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1719, '虞城县', '411425000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1720, '夏邑县', '411426000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1721, '豫东综合物流产业聚集区', '411471000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1722, '河南商丘经济开发区', '411472000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1723, '永城市', '411481000000', 1712, '0,1577,1712', 3, 1);
INSERT INTO `a_area` VALUES (1724, '信阳市', '411500000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1725, '周口市', '411600000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1726, '川汇区', '411602000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1727, '淮阳区', '411603000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1728, '扶沟县', '411621000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1729, '西华县', '411622000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1730, '商水县', '411623000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1731, '沈丘县', '411624000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1732, '郸城县', '411625000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1733, '太康县', '411627000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1734, '鹿邑县', '411628000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1735, '河南周口经济开发区', '411671000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1736, '项城市', '411681000000', 1725, '0,1577,1725', 3, 1);
INSERT INTO `a_area` VALUES (1737, '驻马店市', '411700000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1738, '驿城区', '411702000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1739, '西平县', '411721000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1740, '上蔡县', '411722000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1741, '平舆县', '411723000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1742, '正阳县', '411724000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1743, '确山县', '411725000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1744, '泌阳县', '411726000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1745, '汝南县', '411727000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1746, '遂平县', '411728000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1747, '新蔡县', '411729000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1748, '河南驻马店经济开发区', '411771000000', 1737, '0,1577,1737', 3, 1);
INSERT INTO `a_area` VALUES (1749, '省直辖县级行政区划', '419000000000', 1577, '0,1577', 2, 1);
INSERT INTO `a_area` VALUES (1750, '济源市', '419001000000', 1749, '0,1577,1749', 3, 1);
INSERT INTO `a_area` VALUES (1751, '湖北省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1752, '武汉市', '420100000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1753, '黄石市', '420200000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1754, '黄石港区', '420202000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1755, '西塞山区', '420203000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1756, '下陆区', '420204000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1757, '铁山区', '420205000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1758, '阳新县', '420222000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1759, '大冶市', '420281000000', 1753, '0,1751,1753', 3, 1);
INSERT INTO `a_area` VALUES (1760, '十堰市', '420300000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1761, '茅箭区', '420302000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1762, '张湾区', '420303000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1763, '郧阳区', '420304000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1764, '郧西县', '420322000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1765, '竹山县', '420323000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1766, '竹溪县', '420324000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1767, '房县', '420325000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1768, '丹江口市', '420381000000', 1760, '0,1751,1760', 3, 1);
INSERT INTO `a_area` VALUES (1769, '宜昌市', '420500000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1770, '襄阳市', '420600000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1771, '襄城区', '420602000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1772, '樊城区', '420606000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1773, '襄州区', '420607000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1774, '南漳县', '420624000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1775, '谷城县', '420625000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1776, '保康县', '420626000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1777, '老河口市', '420682000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1778, '枣阳市', '420683000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1779, '宜城市', '420684000000', 1770, '0,1751,1770', 3, 1);
INSERT INTO `a_area` VALUES (1780, '鄂州市', '420700000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1781, '梁子湖区', '420702000000', 1780, '0,1751,1780', 3, 1);
INSERT INTO `a_area` VALUES (1782, '华容区', '420703000000', 1780, '0,1751,1780', 3, 1);
INSERT INTO `a_area` VALUES (1783, '鄂城区', '420704000000', 1780, '0,1751,1780', 3, 1);
INSERT INTO `a_area` VALUES (1784, '荆门市', '420800000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1785, '东宝区', '420802000000', 1784, '0,1751,1784', 3, 1);
INSERT INTO `a_area` VALUES (1786, '掇刀区', '420804000000', 1784, '0,1751,1784', 3, 1);
INSERT INTO `a_area` VALUES (1787, '沙洋县', '420822000000', 1784, '0,1751,1784', 3, 1);
INSERT INTO `a_area` VALUES (1788, '钟祥市', '420881000000', 1784, '0,1751,1784', 3, 1);
INSERT INTO `a_area` VALUES (1789, '京山市', '420882000000', 1784, '0,1751,1784', 3, 1);
INSERT INTO `a_area` VALUES (1790, '孝感市', '420900000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1791, '孝南区', '420902000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1792, '孝昌县', '420921000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1793, '大悟县', '420922000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1794, '云梦县', '420923000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1795, '应城市', '420981000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1796, '安陆市', '420982000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1797, '汉川市', '420984000000', 1790, '0,1751,1790', 3, 1);
INSERT INTO `a_area` VALUES (1798, '荆州市', '421000000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1799, '沙市区', '421002000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1800, '荆州区', '421003000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1801, '公安县', '421022000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1802, '监利县', '421023000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1803, '江陵县', '421024000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1804, '荆州经济技术开发区', '421071000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1805, '石首市', '421081000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1806, '洪湖市', '421083000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1807, '松滋市', '421087000000', 1798, '0,1751,1798', 3, 1);
INSERT INTO `a_area` VALUES (1808, '黄冈市', '421100000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1809, '黄州区', '421102000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1810, '团风县', '421121000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1811, '红安县', '421122000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1812, '罗田县', '421123000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1813, '英山县', '421124000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1814, '浠水县', '421125000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1815, '蕲春县', '421126000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1816, '黄梅县', '421127000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1817, '龙感湖管理区', '421171000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1818, '麻城市', '421181000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1819, '武穴市', '421182000000', 1808, '0,1751,1808', 3, 1);
INSERT INTO `a_area` VALUES (1820, '咸宁市', '421200000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1821, '咸安区', '421202000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1822, '嘉鱼县', '421221000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1823, '通城县', '421222000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1824, '崇阳县', '421223000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1825, '通山县', '421224000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1826, '赤壁市', '421281000000', 1820, '0,1751,1820', 3, 1);
INSERT INTO `a_area` VALUES (1827, '随州市', '421300000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1828, '曾都区', '421303000000', 1827, '0,1751,1827', 3, 1);
INSERT INTO `a_area` VALUES (1829, '随县', '421321000000', 1827, '0,1751,1827', 3, 1);
INSERT INTO `a_area` VALUES (1830, '广水市', '421381000000', 1827, '0,1751,1827', 3, 1);
INSERT INTO `a_area` VALUES (1831, '恩施土家族苗族自治州', '422800000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1832, '恩施市', '422801000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1833, '利川市', '422802000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1834, '建始县', '422822000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1835, '巴东县', '422823000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1836, '宣恩县', '422825000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1837, '咸丰县', '422826000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1838, '来凤县', '422827000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1839, '鹤峰县', '422828000000', 1831, '0,1751,1831', 3, 1);
INSERT INTO `a_area` VALUES (1840, '省直辖县级行政区划', '429000000000', 1751, '0,1751', 2, 1);
INSERT INTO `a_area` VALUES (1841, '仙桃市', '429004000000', 1840, '0,1751,1840', 3, 1);
INSERT INTO `a_area` VALUES (1842, '潜江市', '429005000000', 1840, '0,1751,1840', 3, 1);
INSERT INTO `a_area` VALUES (1843, '天门市', '429006000000', 1840, '0,1751,1840', 3, 1);
INSERT INTO `a_area` VALUES (1844, '神农架林区', '429021000000', 1840, '0,1751,1840', 3, 1);
INSERT INTO `a_area` VALUES (1845, '湖南省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1846, '长沙市', '430100000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1847, '芙蓉区', '430102000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1848, '天心区', '430103000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1849, '岳麓区', '430104000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1850, '开福区', '430105000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1851, '雨花区', '430111000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1852, '望城区', '430112000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1853, '长沙县', '430121000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1854, '浏阳市', '430181000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1855, '宁乡市', '430182000000', 1846, '0,1845,1846', 3, 1);
INSERT INTO `a_area` VALUES (1856, '株洲市', '430200000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1857, '荷塘区', '430202000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1858, '芦淞区', '430203000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1859, '石峰区', '430204000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1860, '天元区', '430211000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1861, '渌口区', '430212000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1862, '攸县', '430223000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1863, '茶陵县', '430224000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1864, '炎陵县', '430225000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1865, '云龙示范区', '430271000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1866, '醴陵市', '430281000000', 1856, '0,1845,1856', 3, 1);
INSERT INTO `a_area` VALUES (1867, '湘潭市', '430300000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1868, '雨湖区', '430302000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1869, '岳塘区', '430304000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1870, '湘潭县', '430321000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1871, '湖南湘潭高新技术产业园区', '430371000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1872, '湘潭昭山示范区', '430372000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1873, '湘潭九华示范区', '430373000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1874, '湘乡市', '430381000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1875, '韶山市', '430382000000', 1867, '0,1845,1867', 3, 1);
INSERT INTO `a_area` VALUES (1876, '衡阳市', '430400000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1877, '珠晖区', '430405000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1878, '雁峰区', '430406000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1879, '石鼓区', '430407000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1880, '蒸湘区', '430408000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1881, '南岳区', '430412000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1882, '衡阳县', '430421000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1883, '衡南县', '430422000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1884, '衡山县', '430423000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1885, '衡东县', '430424000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1886, '祁东县', '430426000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1887, '衡阳综合保税区', '430471000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1888, '湖南衡阳高新技术产业园区', '430472000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1889, '湖南衡阳松木经济开发区', '430473000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1890, '耒阳市', '430481000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1891, '常宁市', '430482000000', 1876, '0,1845,1876', 3, 1);
INSERT INTO `a_area` VALUES (1892, '邵阳市', '430500000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1893, '双清区', '430502000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1894, '大祥区', '430503000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1895, '北塔区', '430511000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1896, '新邵县', '430522000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1897, '邵阳县', '430523000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1898, '隆回县', '430524000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1899, '洞口县', '430525000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1900, '绥宁县', '430527000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1901, '新宁县', '430528000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1902, '城步苗族自治县', '430529000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1903, '武冈市', '430581000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1904, '邵东市', '430582000000', 1892, '0,1845,1892', 3, 1);
INSERT INTO `a_area` VALUES (1905, '岳阳市', '430600000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1906, '岳阳楼区', '430602000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1907, '云溪区', '430603000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1908, '君山区', '430611000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1909, '岳阳县', '430621000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1910, '华容县', '430623000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1911, '湘阴县', '430624000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1912, '平江县', '430626000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1913, '岳阳市屈原管理区', '430671000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1914, '汨罗市', '430681000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1915, '临湘市', '430682000000', 1905, '0,1845,1905', 3, 1);
INSERT INTO `a_area` VALUES (1916, '常德市', '430700000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1917, '武陵区', '430702000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1918, '鼎城区', '430703000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1919, '安乡县', '430721000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1920, '汉寿县', '430722000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1921, '澧县', '430723000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1922, '临澧县', '430724000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1923, '桃源县', '430725000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1924, '石门县', '430726000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1925, '常德市西洞庭管理区', '430771000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1926, '津市市', '430781000000', 1916, '0,1845,1916', 3, 1);
INSERT INTO `a_area` VALUES (1927, '张家界市', '430800000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1928, '永定区', '430802000000', 1927, '0,1845,1927', 3, 1);
INSERT INTO `a_area` VALUES (1929, '武陵源区', '430811000000', 1927, '0,1845,1927', 3, 1);
INSERT INTO `a_area` VALUES (1930, '慈利县', '430821000000', 1927, '0,1845,1927', 3, 1);
INSERT INTO `a_area` VALUES (1931, '桑植县', '430822000000', 1927, '0,1845,1927', 3, 1);
INSERT INTO `a_area` VALUES (1932, '益阳市', '430900000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1933, '资阳区', '430902000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1934, '赫山区', '430903000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1935, '南县', '430921000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1936, '桃江县', '430922000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1937, '安化县', '430923000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1938, '益阳市大通湖管理区', '430971000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1939, '湖南益阳高新技术产业园区', '430972000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1940, '沅江市', '430981000000', 1932, '0,1845,1932', 3, 1);
INSERT INTO `a_area` VALUES (1941, '郴州市', '431000000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1942, '北湖区', '431002000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1943, '苏仙区', '431003000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1944, '桂阳县', '431021000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1945, '宜章县', '431022000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1946, '永兴县', '431023000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1947, '嘉禾县', '431024000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1948, '临武县', '431025000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1949, '汝城县', '431026000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1950, '桂东县', '431027000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1951, '安仁县', '431028000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1952, '资兴市', '431081000000', 1941, '0,1845,1941', 3, 1);
INSERT INTO `a_area` VALUES (1953, '永州市', '431100000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1954, '零陵区', '431102000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1955, '冷水滩区', '431103000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1956, '祁阳县', '431121000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1957, '东安县', '431122000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1958, '双牌县', '431123000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1959, '道县', '431124000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1960, '江永县', '431125000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1961, '宁远县', '431126000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1962, '蓝山县', '431127000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1963, '新田县', '431128000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1964, '江华瑶族自治县', '431129000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1965, '永州经济技术开发区', '431171000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1966, '永州市金洞管理区', '431172000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1967, '永州市回龙圩管理区', '431173000000', 1953, '0,1845,1953', 3, 1);
INSERT INTO `a_area` VALUES (1968, '怀化市', '431200000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1969, '鹤城区', '431202000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1970, '中方县', '431221000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1971, '沅陵县', '431222000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1972, '辰溪县', '431223000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1973, '溆浦县', '431224000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1974, '会同县', '431225000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1975, '麻阳苗族自治县', '431226000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1976, '新晃侗族自治县', '431227000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1977, '芷江侗族自治县', '431228000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1978, '靖州苗族侗族自治县', '431229000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1979, '通道侗族自治县', '431230000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1980, '怀化市洪江管理区', '431271000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1981, '洪江市', '431281000000', 1968, '0,1845,1968', 3, 1);
INSERT INTO `a_area` VALUES (1982, '娄底市', '431300000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1983, '娄星区', '431302000000', 1982, '0,1845,1982', 3, 1);
INSERT INTO `a_area` VALUES (1984, '双峰县', '431321000000', 1982, '0,1845,1982', 3, 1);
INSERT INTO `a_area` VALUES (1985, '新化县', '431322000000', 1982, '0,1845,1982', 3, 1);
INSERT INTO `a_area` VALUES (1986, '冷水江市', '431381000000', 1982, '0,1845,1982', 3, 1);
INSERT INTO `a_area` VALUES (1987, '涟源市', '431382000000', 1982, '0,1845,1982', 3, 1);
INSERT INTO `a_area` VALUES (1988, '湘西土家族苗族自治州', '433100000000', 1845, '0,1845', 2, 1);
INSERT INTO `a_area` VALUES (1989, '吉首市', '433101000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1990, '泸溪县', '433122000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1991, '凤凰县', '433123000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1992, '花垣县', '433124000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1993, '保靖县', '433125000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1994, '古丈县', '433126000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1995, '永顺县', '433127000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1996, '龙山县', '433130000000', 1988, '0,1845,1988', 3, 1);
INSERT INTO `a_area` VALUES (1997, '广东省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (1998, '广州市', '440100000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (1999, '荔湾区', '440103000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2000, '越秀区', '440104000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2001, '海珠区', '440105000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2002, '天河区', '440106000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2003, '白云区', '440111000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2004, '黄埔区', '440112000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2005, '番禺区', '440113000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2006, '花都区', '440114000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2007, '南沙区', '440115000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2008, '从化区', '440117000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2009, '增城区', '440118000000', 1998, '0,1997,1998', 3, 1);
INSERT INTO `a_area` VALUES (2010, '韶关市', '440200000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2011, '武江区', '440203000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2012, '浈江区', '440204000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2013, '曲江区', '440205000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2014, '始兴县', '440222000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2015, '仁化县', '440224000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2016, '翁源县', '440229000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2017, '乳源瑶族自治县', '440232000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2018, '新丰县', '440233000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2019, '乐昌市', '440281000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2020, '南雄市', '440282000000', 2010, '0,1997,2010', 3, 1);
INSERT INTO `a_area` VALUES (2021, '深圳市', '440300000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2022, '罗湖区', '440303000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2023, '福田区', '440304000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2024, '南山区', '440305000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2025, '宝安区', '440306000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2026, '龙岗区', '440307000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2027, '盐田区', '440308000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2028, '龙华区', '440309000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2029, '坪山区', '440310000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2030, '光明区', '440311000000', 2021, '0,1997,2021', 3, 1);
INSERT INTO `a_area` VALUES (2031, '珠海市', '440400000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2032, '香洲区', '440402000000', 2031, '0,1997,2031', 3, 1);
INSERT INTO `a_area` VALUES (2033, '斗门区', '440403000000', 2031, '0,1997,2031', 3, 1);
INSERT INTO `a_area` VALUES (2034, '金湾区', '440404000000', 2031, '0,1997,2031', 3, 1);
INSERT INTO `a_area` VALUES (2035, '汕头市', '440500000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2036, '龙湖区', '440507000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2037, '金平区', '440511000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2038, '濠江区', '440512000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2039, '潮阳区', '440513000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2040, '潮南区', '440514000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2041, '澄海区', '440515000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2042, '南澳县', '440523000000', 2035, '0,1997,2035', 3, 1);
INSERT INTO `a_area` VALUES (2043, '佛山市', '440600000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2044, '禅城区', '440604000000', 2043, '0,1997,2043', 3, 1);
INSERT INTO `a_area` VALUES (2045, '南海区', '440605000000', 2043, '0,1997,2043', 3, 1);
INSERT INTO `a_area` VALUES (2046, '顺德区', '440606000000', 2043, '0,1997,2043', 3, 1);
INSERT INTO `a_area` VALUES (2047, '三水区', '440607000000', 2043, '0,1997,2043', 3, 1);
INSERT INTO `a_area` VALUES (2048, '高明区', '440608000000', 2043, '0,1997,2043', 3, 1);
INSERT INTO `a_area` VALUES (2049, '江门市', '440700000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2050, '蓬江区', '440703000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2051, '江海区', '440704000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2052, '新会区', '440705000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2053, '台山市', '440781000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2054, '开平市', '440783000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2055, '鹤山市', '440784000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2056, '恩平市', '440785000000', 2049, '0,1997,2049', 3, 1);
INSERT INTO `a_area` VALUES (2057, '湛江市', '440800000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2058, '赤坎区', '440802000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2059, '霞山区', '440803000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2060, '坡头区', '440804000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2061, '麻章区', '440811000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2062, '遂溪县', '440823000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2063, '徐闻县', '440825000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2064, '廉江市', '440881000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2065, '雷州市', '440882000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2066, '吴川市', '440883000000', 2057, '0,1997,2057', 3, 1);
INSERT INTO `a_area` VALUES (2067, '茂名市', '440900000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2068, '茂南区', '440902000000', 2067, '0,1997,2067', 3, 1);
INSERT INTO `a_area` VALUES (2069, '电白区', '440904000000', 2067, '0,1997,2067', 3, 1);
INSERT INTO `a_area` VALUES (2070, '高州市', '440981000000', 2067, '0,1997,2067', 3, 1);
INSERT INTO `a_area` VALUES (2071, '化州市', '440982000000', 2067, '0,1997,2067', 3, 1);
INSERT INTO `a_area` VALUES (2072, '信宜市', '440983000000', 2067, '0,1997,2067', 3, 1);
INSERT INTO `a_area` VALUES (2073, '肇庆市', '441200000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2074, '端州区', '441202000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2075, '鼎湖区', '441203000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2076, '高要区', '441204000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2077, '广宁县', '441223000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2078, '怀集县', '441224000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2079, '封开县', '441225000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2080, '德庆县', '441226000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2081, '四会市', '441284000000', 2073, '0,1997,2073', 3, 1);
INSERT INTO `a_area` VALUES (2082, '惠州市', '441300000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2083, '惠城区', '441302000000', 2082, '0,1997,2082', 3, 1);
INSERT INTO `a_area` VALUES (2084, '惠阳区', '441303000000', 2082, '0,1997,2082', 3, 1);
INSERT INTO `a_area` VALUES (2085, '博罗县', '441322000000', 2082, '0,1997,2082', 3, 1);
INSERT INTO `a_area` VALUES (2086, '惠东县', '441323000000', 2082, '0,1997,2082', 3, 1);
INSERT INTO `a_area` VALUES (2087, '龙门县', '441324000000', 2082, '0,1997,2082', 3, 1);
INSERT INTO `a_area` VALUES (2088, '梅州市', '441400000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2089, '梅江区', '441402000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2090, '梅县区', '441403000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2091, '大埔县', '441422000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2092, '丰顺县', '441423000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2093, '五华县', '441424000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2094, '平远县', '441426000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2095, '蕉岭县', '441427000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2096, '兴宁市', '441481000000', 2088, '0,1997,2088', 3, 1);
INSERT INTO `a_area` VALUES (2097, '汕尾市', '441500000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2098, '城区', '441502000000', 2097, '0,1997,2097', 3, 1);
INSERT INTO `a_area` VALUES (2099, '海丰县', '441521000000', 2097, '0,1997,2097', 3, 1);
INSERT INTO `a_area` VALUES (2100, '陆河县', '441523000000', 2097, '0,1997,2097', 3, 1);
INSERT INTO `a_area` VALUES (2101, '陆丰市', '441581000000', 2097, '0,1997,2097', 3, 1);
INSERT INTO `a_area` VALUES (2102, '河源市', '441600000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2103, '源城区', '441602000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2104, '紫金县', '441621000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2105, '龙川县', '441622000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2106, '连平县', '441623000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2107, '和平县', '441624000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2108, '东源县', '441625000000', 2102, '0,1997,2102', 3, 1);
INSERT INTO `a_area` VALUES (2109, '阳江市', '441700000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2110, '江城区', '441702000000', 2109, '0,1997,2109', 3, 1);
INSERT INTO `a_area` VALUES (2111, '阳东区', '441704000000', 2109, '0,1997,2109', 3, 1);
INSERT INTO `a_area` VALUES (2112, '阳西县', '441721000000', 2109, '0,1997,2109', 3, 1);
INSERT INTO `a_area` VALUES (2113, '阳春市', '441781000000', 2109, '0,1997,2109', 3, 1);
INSERT INTO `a_area` VALUES (2114, '清远市', '441800000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2115, '清城区', '441802000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2116, '清新区', '441803000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2117, '佛冈县', '441821000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2118, '阳山县', '441823000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2119, '连山壮族瑶族自治县', '441825000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2120, '连南瑶族自治县', '441826000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2121, '英德市', '441881000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2122, '连州市', '441882000000', 2114, '0,1997,2114', 3, 1);
INSERT INTO `a_area` VALUES (2123, '东莞市', '441900000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2124, '中山市', '442000000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2125, '石岐街道', '442000001000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2126, '东区街道', '442000002000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2127, '中山港街道', '442000003000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2128, '西区街道', '442000004000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2129, '南区街道', '442000005000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2130, '五桂山街道', '442000006000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2131, '小榄镇', '442000100000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2132, '黄圃镇', '442000101000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2133, '民众镇', '442000102000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2134, '东凤镇', '442000103000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2135, '东升镇', '442000104000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2136, '古镇镇', '442000105000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2137, '沙溪镇', '442000106000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2138, '坦洲镇', '442000107000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2139, '港口镇', '442000108000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2140, '三角镇', '442000109000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2141, '横栏镇', '442000110000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2142, '南头镇', '442000111000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2143, '阜沙镇', '442000112000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2144, '南朗镇', '442000113000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2145, '三乡镇', '442000114000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2146, '板芙镇', '442000115000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2147, '大涌镇', '442000116000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2148, '神湾镇', '442000117000', 2124, '0,1997,2124', 3, 1);
INSERT INTO `a_area` VALUES (2149, '潮州市', '445100000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2150, '湘桥区', '445102000000', 2149, '0,1997,2149', 3, 1);
INSERT INTO `a_area` VALUES (2151, '潮安区', '445103000000', 2149, '0,1997,2149', 3, 1);
INSERT INTO `a_area` VALUES (2152, '饶平县', '445122000000', 2149, '0,1997,2149', 3, 1);
INSERT INTO `a_area` VALUES (2153, '揭阳市', '445200000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2154, '榕城区', '445202000000', 2153, '0,1997,2153', 3, 1);
INSERT INTO `a_area` VALUES (2155, '揭东区', '445203000000', 2153, '0,1997,2153', 3, 1);
INSERT INTO `a_area` VALUES (2156, '揭西县', '445222000000', 2153, '0,1997,2153', 3, 1);
INSERT INTO `a_area` VALUES (2157, '惠来县', '445224000000', 2153, '0,1997,2153', 3, 1);
INSERT INTO `a_area` VALUES (2158, '普宁市', '445281000000', 2153, '0,1997,2153', 3, 1);
INSERT INTO `a_area` VALUES (2159, '云浮市', '445300000000', 1997, '0,1997', 2, 1);
INSERT INTO `a_area` VALUES (2160, '云城区', '445302000000', 2159, '0,1997,2159', 3, 1);
INSERT INTO `a_area` VALUES (2161, '云安区', '445303000000', 2159, '0,1997,2159', 3, 1);
INSERT INTO `a_area` VALUES (2162, '新兴县', '445321000000', 2159, '0,1997,2159', 3, 1);
INSERT INTO `a_area` VALUES (2163, '郁南县', '445322000000', 2159, '0,1997,2159', 3, 1);
INSERT INTO `a_area` VALUES (2164, '罗定市', '445381000000', 2159, '0,1997,2159', 3, 1);
INSERT INTO `a_area` VALUES (2165, '广西壮族自治区', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2166, '南宁市', '450100000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2167, '兴宁区', '450102000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2168, '青秀区', '450103000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2169, '江南区', '450105000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2170, '西乡塘区', '450107000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2171, '良庆区', '450108000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2172, '邕宁区', '450109000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2173, '武鸣区', '450110000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2174, '隆安县', '450123000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2175, '马山县', '450124000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2176, '上林县', '450125000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2177, '宾阳县', '450126000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2178, '横县', '450127000000', 2166, '0,2165,2166', 3, 1);
INSERT INTO `a_area` VALUES (2179, '柳州市', '450200000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2180, '城中区', '450202000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2181, '鱼峰区', '450203000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2182, '柳南区', '450204000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2183, '柳北区', '450205000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2184, '柳江区', '450206000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2185, '柳城县', '450222000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2186, '鹿寨县', '450223000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2187, '融安县', '450224000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2188, '融水苗族自治县', '450225000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2189, '三江侗族自治县', '450226000000', 2179, '0,2165,2179', 3, 1);
INSERT INTO `a_area` VALUES (2190, '桂林市', '450300000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2191, '秀峰区', '450302000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2192, '叠彩区', '450303000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2193, '象山区', '450304000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2194, '七星区', '450305000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2195, '雁山区', '450311000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2196, '临桂区', '450312000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2197, '阳朔县', '450321000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2198, '灵川县', '450323000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2199, '全州县', '450324000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2200, '兴安县', '450325000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2201, '永福县', '450326000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2202, '灌阳县', '450327000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2203, '龙胜各族自治县', '450328000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2204, '资源县', '450329000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2205, '平乐县', '450330000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2206, '恭城瑶族自治县', '450332000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2207, '荔浦市', '450381000000', 2190, '0,2165,2190', 3, 1);
INSERT INTO `a_area` VALUES (2208, '梧州市', '450400000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2209, '万秀区', '450403000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2210, '长洲区', '450405000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2211, '龙圩区', '450406000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2212, '苍梧县', '450421000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2213, '藤县', '450422000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2214, '蒙山县', '450423000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2215, '岑溪市', '450481000000', 2208, '0,2165,2208', 3, 1);
INSERT INTO `a_area` VALUES (2216, '北海市', '450500000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2217, '海城区', '450502000000', 2216, '0,2165,2216', 3, 1);
INSERT INTO `a_area` VALUES (2218, '银海区', '450503000000', 2216, '0,2165,2216', 3, 1);
INSERT INTO `a_area` VALUES (2219, '铁山港区', '450512000000', 2216, '0,2165,2216', 3, 1);
INSERT INTO `a_area` VALUES (2220, '合浦县', '450521000000', 2216, '0,2165,2216', 3, 1);
INSERT INTO `a_area` VALUES (2221, '防城港市', '450600000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2222, '港口区', '450602000000', 2221, '0,2165,2221', 3, 1);
INSERT INTO `a_area` VALUES (2223, '防城区', '450603000000', 2221, '0,2165,2221', 3, 1);
INSERT INTO `a_area` VALUES (2224, '上思县', '450621000000', 2221, '0,2165,2221', 3, 1);
INSERT INTO `a_area` VALUES (2225, '东兴市', '450681000000', 2221, '0,2165,2221', 3, 1);
INSERT INTO `a_area` VALUES (2226, '钦州市', '450700000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2227, '钦南区', '450702000000', 2226, '0,2165,2226', 3, 1);
INSERT INTO `a_area` VALUES (2228, '钦北区', '450703000000', 2226, '0,2165,2226', 3, 1);
INSERT INTO `a_area` VALUES (2229, '灵山县', '450721000000', 2226, '0,2165,2226', 3, 1);
INSERT INTO `a_area` VALUES (2230, '浦北县', '450722000000', 2226, '0,2165,2226', 3, 1);
INSERT INTO `a_area` VALUES (2231, '贵港市', '450800000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2232, '港北区', '450802000000', 2231, '0,2165,2231', 3, 1);
INSERT INTO `a_area` VALUES (2233, '港南区', '450803000000', 2231, '0,2165,2231', 3, 1);
INSERT INTO `a_area` VALUES (2234, '覃塘区', '450804000000', 2231, '0,2165,2231', 3, 1);
INSERT INTO `a_area` VALUES (2235, '平南县', '450821000000', 2231, '0,2165,2231', 3, 1);
INSERT INTO `a_area` VALUES (2236, '桂平市', '450881000000', 2231, '0,2165,2231', 3, 1);
INSERT INTO `a_area` VALUES (2237, '玉林市', '450900000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2238, '玉州区', '450902000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2239, '福绵区', '450903000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2240, '容县', '450921000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2241, '陆川县', '450922000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2242, '博白县', '450923000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2243, '兴业县', '450924000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2244, '北流市', '450981000000', 2237, '0,2165,2237', 3, 1);
INSERT INTO `a_area` VALUES (2245, '百色市', '451000000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2246, '右江区', '451002000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2247, '田阳区', '451003000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2248, '田东县', '451022000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2249, '德保县', '451024000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2250, '那坡县', '451026000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2251, '凌云县', '451027000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2252, '乐业县', '451028000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2253, '田林县', '451029000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2254, '西林县', '451030000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2255, '隆林各族自治县', '451031000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2256, '靖西市', '451081000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2257, '平果市', '451082000000', 2245, '0,2165,2245', 3, 1);
INSERT INTO `a_area` VALUES (2258, '贺州市', '451100000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2259, '八步区', '451102000000', 2258, '0,2165,2258', 3, 1);
INSERT INTO `a_area` VALUES (2260, '平桂区', '451103000000', 2258, '0,2165,2258', 3, 1);
INSERT INTO `a_area` VALUES (2261, '昭平县', '451121000000', 2258, '0,2165,2258', 3, 1);
INSERT INTO `a_area` VALUES (2262, '钟山县', '451122000000', 2258, '0,2165,2258', 3, 1);
INSERT INTO `a_area` VALUES (2263, '富川瑶族自治县', '451123000000', 2258, '0,2165,2258', 3, 1);
INSERT INTO `a_area` VALUES (2264, '河池市', '451200000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2265, '金城江区', '451202000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2266, '宜州区', '451203000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2267, '南丹县', '451221000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2268, '天峨县', '451222000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2269, '凤山县', '451223000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2270, '东兰县', '451224000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2271, '罗城仫佬族自治县', '451225000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2272, '环江毛南族自治县', '451226000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2273, '巴马瑶族自治县', '451227000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2274, '都安瑶族自治县', '451228000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2275, '大化瑶族自治县', '451229000000', 2264, '0,2165,2264', 3, 1);
INSERT INTO `a_area` VALUES (2276, '来宾市', '451300000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2277, '兴宾区', '451302000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2278, '忻城县', '451321000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2279, '象州县', '451322000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2280, '武宣县', '451323000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2281, '金秀瑶族自治县', '451324000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2282, '合山市', '451381000000', 2276, '0,2165,2276', 3, 1);
INSERT INTO `a_area` VALUES (2283, '崇左市', '451400000000', 2165, '0,2165', 2, 1);
INSERT INTO `a_area` VALUES (2284, '江州区', '451402000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2285, '扶绥县', '451421000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2286, '宁明县', '451422000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2287, '龙州县', '451423000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2288, '大新县', '451424000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2289, '天等县', '451425000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2290, '凭祥市', '451481000000', 2283, '0,2165,2283', 3, 1);
INSERT INTO `a_area` VALUES (2291, '海南省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2292, '海口市', '460100000000', 2291, '0,2291', 2, 1);
INSERT INTO `a_area` VALUES (2293, '秀英区', '460105000000', 2292, '0,2291,2292', 3, 1);
INSERT INTO `a_area` VALUES (2294, '龙华区', '460106000000', 2292, '0,2291,2292', 3, 1);
INSERT INTO `a_area` VALUES (2295, '琼山区', '460107000000', 2292, '0,2291,2292', 3, 1);
INSERT INTO `a_area` VALUES (2296, '美兰区', '460108000000', 2292, '0,2291,2292', 3, 1);
INSERT INTO `a_area` VALUES (2297, '三亚市', '460200000000', 2291, '0,2291', 2, 1);
INSERT INTO `a_area` VALUES (2298, '海棠区', '460202000000', 2297, '0,2291,2297', 3, 1);
INSERT INTO `a_area` VALUES (2299, '吉阳区', '460203000000', 2297, '0,2291,2297', 3, 1);
INSERT INTO `a_area` VALUES (2300, '天涯区', '460204000000', 2297, '0,2291,2297', 3, 1);
INSERT INTO `a_area` VALUES (2301, '崖州区', '460205000000', 2297, '0,2291,2297', 3, 1);
INSERT INTO `a_area` VALUES (2302, '三沙市', '460300000000', 2291, '0,2291', 2, 1);
INSERT INTO `a_area` VALUES (2303, '西沙群岛', '460321000000', 2302, '0,2291,2302', 3, 1);
INSERT INTO `a_area` VALUES (2304, '南沙群岛', '460322000000', 2302, '0,2291,2302', 3, 1);
INSERT INTO `a_area` VALUES (2305, '中沙群岛的岛礁及其海域', '460323000000', 2302, '0,2291,2302', 3, 1);
INSERT INTO `a_area` VALUES (2306, '儋州市', '460400000000', 2291, '0,2291', 2, 1);
INSERT INTO `a_area` VALUES (2307, '那大镇', '460400100000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2308, '和庆镇', '460400101000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2309, '南丰镇', '460400102000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2310, '大成镇', '460400103000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2311, '雅星镇', '460400104000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2312, '兰洋镇', '460400105000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2313, '光村镇', '460400106000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2314, '木棠镇', '460400107000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2315, '海头镇', '460400108000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2316, '峨蔓镇', '460400109000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2317, '王五镇', '460400111000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2318, '白马井镇', '460400112000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2319, '中和镇', '460400113000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2320, '排浦镇', '460400114000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2321, '东成镇', '460400115000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2322, '新州镇', '460400116000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2323, '洋浦经济开发区', '460400499000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2324, '华南热作学院', '460400500000', 2306, '0,2291,2306', 3, 1);
INSERT INTO `a_area` VALUES (2325, '省直辖县级行政区划', '469000000000', 2291, '0,2291', 2, 1);
INSERT INTO `a_area` VALUES (2326, '五指山市', '469001000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2327, '琼海市', '469002000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2328, '文昌市', '469005000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2329, '万宁市', '469006000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2330, '东方市', '469007000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2331, '定安县', '469021000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2332, '屯昌县', '469022000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2333, '澄迈县', '469023000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2334, '临高县', '469024000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2335, '白沙黎族自治县', '469025000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2336, '昌江黎族自治县', '469026000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2337, '乐东黎族自治县', '469027000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2338, '陵水黎族自治县', '469028000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2339, '保亭黎族苗族自治县', '469029000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2340, '琼中黎族苗族自治县', '469030000000', 2325, '0,2291,2325', 3, 1);
INSERT INTO `a_area` VALUES (2341, '重庆市', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2342, '市辖区', '500100000000', 2341, '0,2341', 2, 1);
INSERT INTO `a_area` VALUES (2343, '万州区', '500101000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2344, '涪陵区', '500102000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2345, '渝中区', '500103000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2346, '大渡口区', '500104000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2347, '江北区', '500105000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2348, '沙坪坝区', '500106000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2349, '九龙坡区', '500107000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2350, '南岸区', '500108000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2351, '北碚区', '500109000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2352, '綦江区', '500110000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2353, '大足区', '500111000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2354, '渝北区', '500112000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2355, '巴南区', '500113000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2356, '黔江区', '500114000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2357, '长寿区', '500115000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2358, '江津区', '500116000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2359, '合川区', '500117000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2360, '永川区', '500118000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2361, '南川区', '500119000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2362, '璧山区', '500120000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2363, '铜梁区', '500151000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2364, '潼南区', '500152000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2365, '荣昌区', '500153000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2366, '开州区', '500154000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2367, '梁平区', '500155000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2368, '武隆区', '500156000000', 2342, '0,2341,2342', 3, 1);
INSERT INTO `a_area` VALUES (2369, '县', '500200000000', 2341, '0,2341', 2, 1);
INSERT INTO `a_area` VALUES (2370, '城口县', '500229000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2371, '丰都县', '500230000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2372, '垫江县', '500231000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2373, '忠县', '500233000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2374, '云阳县', '500235000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2375, '奉节县', '500236000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2376, '巫山县', '500237000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2377, '巫溪县', '500238000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2378, '石柱土家族自治县', '500240000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2379, '秀山土家族苗族自治县', '500241000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2380, '酉阳土家族苗族自治县', '500242000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2381, '彭水苗族土家族自治县', '500243000000', 2369, '0,2341,2369', 3, 1);
INSERT INTO `a_area` VALUES (2382, '四川省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2383, '成都市', '510100000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2384, '锦江区', '510104000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2385, '青羊区', '510105000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2386, '金牛区', '510106000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2387, '武侯区', '510107000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2388, '成华区', '510108000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2389, '龙泉驿区', '510112000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2390, '青白江区', '510113000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2391, '新都区', '510114000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2392, '温江区', '510115000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2393, '双流区', '510116000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2394, '郫都区', '510117000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2395, '新津区', '510118000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2396, '金堂县', '510121000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2397, '大邑县', '510129000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2398, '蒲江县', '510131000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2399, '都江堰市', '510181000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2400, '彭州市', '510182000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2401, '邛崃市', '510183000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2402, '崇州市', '510184000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2403, '简阳市', '510185000000', 2383, '0,2382,2383', 3, 1);
INSERT INTO `a_area` VALUES (2404, '自贡市', '510300000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2405, '自流井区', '510302000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2406, '贡井区', '510303000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2407, '大安区', '510304000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2408, '沿滩区', '510311000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2409, '荣县', '510321000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2410, '富顺县', '510322000000', 2404, '0,2382,2404', 3, 1);
INSERT INTO `a_area` VALUES (2411, '攀枝花市', '510400000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2412, '东区', '510402000000', 2411, '0,2382,2411', 3, 1);
INSERT INTO `a_area` VALUES (2413, '西区', '510403000000', 2411, '0,2382,2411', 3, 1);
INSERT INTO `a_area` VALUES (2414, '仁和区', '510411000000', 2411, '0,2382,2411', 3, 1);
INSERT INTO `a_area` VALUES (2415, '米易县', '510421000000', 2411, '0,2382,2411', 3, 1);
INSERT INTO `a_area` VALUES (2416, '盐边县', '510422000000', 2411, '0,2382,2411', 3, 1);
INSERT INTO `a_area` VALUES (2417, '泸州市', '510500000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2418, '江阳区', '510502000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2419, '纳溪区', '510503000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2420, '龙马潭区', '510504000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2421, '泸县', '510521000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2422, '合江县', '510522000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2423, '叙永县', '510524000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2424, '古蔺县', '510525000000', 2417, '0,2382,2417', 3, 1);
INSERT INTO `a_area` VALUES (2425, '德阳市', '510600000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2426, '旌阳区', '510603000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2427, '罗江区', '510604000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2428, '中江县', '510623000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2429, '广汉市', '510681000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2430, '什邡市', '510682000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2431, '绵竹市', '510683000000', 2425, '0,2382,2425', 3, 1);
INSERT INTO `a_area` VALUES (2432, '绵阳市', '510700000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2433, '涪城区', '510703000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2434, '游仙区', '510704000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2435, '安州区', '510705000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2436, '三台县', '510722000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2437, '盐亭县', '510723000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2438, '梓潼县', '510725000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2439, '北川羌族自治县', '510726000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2440, '平武县', '510727000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2441, '江油市', '510781000000', 2432, '0,2382,2432', 3, 1);
INSERT INTO `a_area` VALUES (2442, '广元市', '510800000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2443, '利州区', '510802000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2444, '昭化区', '510811000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2445, '朝天区', '510812000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2446, '旺苍县', '510821000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2447, '青川县', '510822000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2448, '剑阁县', '510823000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2449, '苍溪县', '510824000000', 2442, '0,2382,2442', 3, 1);
INSERT INTO `a_area` VALUES (2450, '遂宁市', '510900000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2451, '船山区', '510903000000', 2450, '0,2382,2450', 3, 1);
INSERT INTO `a_area` VALUES (2452, '安居区', '510904000000', 2450, '0,2382,2450', 3, 1);
INSERT INTO `a_area` VALUES (2453, '蓬溪县', '510921000000', 2450, '0,2382,2450', 3, 1);
INSERT INTO `a_area` VALUES (2454, '大英县', '510923000000', 2450, '0,2382,2450', 3, 1);
INSERT INTO `a_area` VALUES (2455, '射洪市', '510981000000', 2450, '0,2382,2450', 3, 1);
INSERT INTO `a_area` VALUES (2456, '内江市', '511000000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2457, '市中区', '511002000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2458, '东兴区', '511011000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2459, '威远县', '511024000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2460, '资中县', '511025000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2461, '内江经济开发区', '511071000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2462, '隆昌市', '511083000000', 2456, '0,2382,2456', 3, 1);
INSERT INTO `a_area` VALUES (2463, '乐山市', '511100000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2464, '市中区', '511102000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2465, '沙湾区', '511111000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2466, '五通桥区', '511112000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2467, '金口河区', '511113000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2468, '犍为县', '511123000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2469, '井研县', '511124000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2470, '夹江县', '511126000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2471, '沐川县', '511129000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2472, '峨边彝族自治县', '511132000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2473, '马边彝族自治县', '511133000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2474, '峨眉山市', '511181000000', 2463, '0,2382,2463', 3, 1);
INSERT INTO `a_area` VALUES (2475, '南充市', '511300000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2476, '顺庆区', '511302000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2477, '高坪区', '511303000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2478, '嘉陵区', '511304000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2479, '南部县', '511321000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2480, '营山县', '511322000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2481, '蓬安县', '511323000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2482, '仪陇县', '511324000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2483, '西充县', '511325000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2484, '阆中市', '511381000000', 2475, '0,2382,2475', 3, 1);
INSERT INTO `a_area` VALUES (2485, '眉山市', '511400000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2486, '东坡区', '511402000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2487, '彭山区', '511403000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2488, '仁寿县', '511421000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2489, '洪雅县', '511423000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2490, '丹棱县', '511424000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2491, '青神县', '511425000000', 2485, '0,2382,2485', 3, 1);
INSERT INTO `a_area` VALUES (2492, '宜宾市', '511500000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2493, '翠屏区', '511502000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2494, '南溪区', '511503000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2495, '叙州区', '511504000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2496, '江安县', '511523000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2497, '长宁县', '511524000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2498, '高县', '511525000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2499, '珙县', '511526000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2500, '筠连县', '511527000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2501, '兴文县', '511528000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2502, '屏山县', '511529000000', 2492, '0,2382,2492', 3, 1);
INSERT INTO `a_area` VALUES (2503, '广安市', '511600000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2504, '广安区', '511602000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2505, '前锋区', '511603000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2506, '岳池县', '511621000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2507, '武胜县', '511622000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2508, '邻水县', '511623000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2509, '华蓥市', '511681000000', 2503, '0,2382,2503', 3, 1);
INSERT INTO `a_area` VALUES (2510, '达州市', '511700000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2511, '通川区', '511702000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2512, '达川区', '511703000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2513, '宣汉县', '511722000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2514, '开江县', '511723000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2515, '大竹县', '511724000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2516, '渠县', '511725000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2517, '达州经济开发区', '511771000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2518, '万源市', '511781000000', 2510, '0,2382,2510', 3, 1);
INSERT INTO `a_area` VALUES (2519, '雅安市', '511800000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2520, '雨城区', '511802000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2521, '名山区', '511803000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2522, '荥经县', '511822000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2523, '汉源县', '511823000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2524, '石棉县', '511824000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2525, '天全县', '511825000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2526, '芦山县', '511826000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2527, '宝兴县', '511827000000', 2519, '0,2382,2519', 3, 1);
INSERT INTO `a_area` VALUES (2528, '巴中市', '511900000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2529, '巴州区', '511902000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2530, '恩阳区', '511903000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2531, '通江县', '511921000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2532, '南江县', '511922000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2533, '平昌县', '511923000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2534, '巴中经济开发区', '511971000000', 2528, '0,2382,2528', 3, 1);
INSERT INTO `a_area` VALUES (2535, '资阳市', '512000000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2536, '雁江区', '512002000000', 2535, '0,2382,2535', 3, 1);
INSERT INTO `a_area` VALUES (2537, '安岳县', '512021000000', 2535, '0,2382,2535', 3, 1);
INSERT INTO `a_area` VALUES (2538, '乐至县', '512022000000', 2535, '0,2382,2535', 3, 1);
INSERT INTO `a_area` VALUES (2539, '阿坝藏族羌族自治州', '513200000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2540, '马尔康市', '513201000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2541, '汶川县', '513221000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2542, '理县', '513222000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2543, '茂县', '513223000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2544, '松潘县', '513224000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2545, '九寨沟县', '513225000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2546, '金川县', '513226000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2547, '小金县', '513227000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2548, '黑水县', '513228000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2549, '壤塘县', '513230000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2550, '阿坝县', '513231000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2551, '若尔盖县', '513232000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2552, '红原县', '513233000000', 2539, '0,2382,2539', 3, 1);
INSERT INTO `a_area` VALUES (2553, '甘孜藏族自治州', '513300000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2554, '康定市', '513301000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2555, '泸定县', '513322000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2556, '丹巴县', '513323000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2557, '九龙县', '513324000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2558, '雅江县', '513325000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2559, '道孚县', '513326000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2560, '炉霍县', '513327000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2561, '甘孜县', '513328000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2562, '新龙县', '513329000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2563, '德格县', '513330000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2564, '白玉县', '513331000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2565, '石渠县', '513332000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2566, '色达县', '513333000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2567, '理塘县', '513334000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2568, '巴塘县', '513335000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2569, '乡城县', '513336000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2570, '稻城县', '513337000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2571, '得荣县', '513338000000', 2553, '0,2382,2553', 3, 1);
INSERT INTO `a_area` VALUES (2572, '凉山彝族自治州', '513400000000', 2382, '0,2382', 2, 1);
INSERT INTO `a_area` VALUES (2573, '西昌市', '513401000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2574, '木里藏族自治县', '513422000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2575, '盐源县', '513423000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2576, '德昌县', '513424000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2577, '会理县', '513425000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2578, '会东县', '513426000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2579, '宁南县', '513427000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2580, '普格县', '513428000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2581, '布拖县', '513429000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2582, '金阳县', '513430000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2583, '昭觉县', '513431000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2584, '喜德县', '513432000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2585, '冕宁县', '513433000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2586, '越西县', '513434000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2587, '甘洛县', '513435000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2588, '美姑县', '513436000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2589, '雷波县', '513437000000', 2572, '0,2382,2572', 3, 1);
INSERT INTO `a_area` VALUES (2590, '贵州省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2591, '贵阳市', '520100000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2592, '南明区', '520102000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2593, '云岩区', '520103000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2594, '花溪区', '520111000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2595, '乌当区', '520112000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2596, '白云区', '520113000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2597, '观山湖区', '520115000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2598, '开阳县', '520121000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2599, '息烽县', '520122000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2600, '修文县', '520123000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2601, '清镇市', '520181000000', 2591, '0,2590,2591', 3, 1);
INSERT INTO `a_area` VALUES (2602, '六盘水市', '520200000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2603, '钟山区', '520201000000', 2602, '0,2590,2602', 3, 1);
INSERT INTO `a_area` VALUES (2604, '六枝特区', '520203000000', 2602, '0,2590,2602', 3, 1);
INSERT INTO `a_area` VALUES (2605, '水城县', '520221000000', 2602, '0,2590,2602', 3, 1);
INSERT INTO `a_area` VALUES (2606, '盘州市', '520281000000', 2602, '0,2590,2602', 3, 1);
INSERT INTO `a_area` VALUES (2607, '遵义市', '520300000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2608, '红花岗区', '520302000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2609, '汇川区', '520303000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2610, '播州区', '520304000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2611, '桐梓县', '520322000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2612, '绥阳县', '520323000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2613, '正安县', '520324000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2614, '道真仡佬族苗族自治县', '520325000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2615, '务川仡佬族苗族自治县', '520326000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2616, '凤冈县', '520327000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2617, '湄潭县', '520328000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2618, '余庆县', '520329000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2619, '习水县', '520330000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2620, '赤水市', '520381000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2621, '仁怀市', '520382000000', 2607, '0,2590,2607', 3, 1);
INSERT INTO `a_area` VALUES (2622, '安顺市', '520400000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2623, '西秀区', '520402000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2624, '平坝区', '520403000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2625, '普定县', '520422000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2626, '镇宁布依族苗族自治县', '520423000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2627, '关岭布依族苗族自治县', '520424000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2628, '紫云苗族布依族自治县', '520425000000', 2622, '0,2590,2622', 3, 1);
INSERT INTO `a_area` VALUES (2629, '毕节市', '520500000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2630, '七星关区', '520502000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2631, '大方县', '520521000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2632, '黔西县', '520522000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2633, '金沙县', '520523000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2634, '织金县', '520524000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2635, '纳雍县', '520525000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2636, '威宁彝族回族苗族自治县', '520526000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2637, '赫章县', '520527000000', 2629, '0,2590,2629', 3, 1);
INSERT INTO `a_area` VALUES (2638, '铜仁市', '520600000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2639, '碧江区', '520602000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2640, '万山区', '520603000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2641, '江口县', '520621000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2642, '玉屏侗族自治县', '520622000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2643, '石阡县', '520623000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2644, '思南县', '520624000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2645, '印江土家族苗族自治县', '520625000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2646, '德江县', '520626000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2647, '沿河土家族自治县', '520627000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2648, '松桃苗族自治县', '520628000000', 2638, '0,2590,2638', 3, 1);
INSERT INTO `a_area` VALUES (2649, '黔西南布依族苗族自治州', '522300000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2650, '兴义市', '522301000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2651, '兴仁市', '522302000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2652, '普安县', '522323000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2653, '晴隆县', '522324000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2654, '贞丰县', '522325000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2655, '望谟县', '522326000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2656, '册亨县', '522327000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2657, '安龙县', '522328000000', 2649, '0,2590,2649', 3, 1);
INSERT INTO `a_area` VALUES (2658, '黔东南苗族侗族自治州', '522600000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2659, '凯里市', '522601000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2660, '黄平县', '522622000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2661, '施秉县', '522623000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2662, '三穗县', '522624000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2663, '镇远县', '522625000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2664, '岑巩县', '522626000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2665, '天柱县', '522627000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2666, '锦屏县', '522628000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2667, '剑河县', '522629000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2668, '台江县', '522630000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2669, '黎平县', '522631000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2670, '榕江县', '522632000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2671, '从江县', '522633000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2672, '雷山县', '522634000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2673, '麻江县', '522635000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2674, '丹寨县', '522636000000', 2658, '0,2590,2658', 3, 1);
INSERT INTO `a_area` VALUES (2675, '黔南布依族苗族自治州', '522700000000', 2590, '0,2590', 2, 1);
INSERT INTO `a_area` VALUES (2676, '都匀市', '522701000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2677, '福泉市', '522702000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2678, '荔波县', '522722000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2679, '贵定县', '522723000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2680, '瓮安县', '522725000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2681, '独山县', '522726000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2682, '平塘县', '522727000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2683, '罗甸县', '522728000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2684, '长顺县', '522729000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2685, '龙里县', '522730000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2686, '惠水县', '522731000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2687, '三都水族自治县', '522732000000', 2675, '0,2590,2675', 3, 1);
INSERT INTO `a_area` VALUES (2688, '云南省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2689, '昆明市', '530100000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2690, '五华区', '530102000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2691, '盘龙区', '530103000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2692, '官渡区', '530111000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2693, '西山区', '530112000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2694, '东川区', '530113000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2695, '呈贡区', '530114000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2696, '晋宁区', '530115000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2697, '富民县', '530124000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2698, '宜良县', '530125000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2699, '石林彝族自治县', '530126000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2700, '嵩明县', '530127000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2701, '禄劝彝族苗族自治县', '530128000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2702, '寻甸回族彝族自治县', '530129000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2703, '安宁市', '530181000000', 2689, '0,2688,2689', 3, 1);
INSERT INTO `a_area` VALUES (2704, '曲靖市', '530300000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2705, '麒麟区', '530302000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2706, '沾益区', '530303000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2707, '马龙区', '530304000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2708, '陆良县', '530322000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2709, '师宗县', '530323000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2710, '罗平县', '530324000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2711, '富源县', '530325000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2712, '会泽县', '530326000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2713, '宣威市', '530381000000', 2704, '0,2688,2704', 3, 1);
INSERT INTO `a_area` VALUES (2714, '玉溪市', '530400000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2715, '红塔区', '530402000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2716, '江川区', '530403000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2717, '通海县', '530423000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2718, '华宁县', '530424000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2719, '易门县', '530425000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2720, '峨山彝族自治县', '530426000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2721, '新平彝族傣族自治县', '530427000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2722, '元江哈尼族彝族傣族自治县', '530428000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2723, '澄江市', '530481000000', 2714, '0,2688,2714', 3, 1);
INSERT INTO `a_area` VALUES (2724, '保山市', '530500000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2725, '隆阳区', '530502000000', 2724, '0,2688,2724', 3, 1);
INSERT INTO `a_area` VALUES (2726, '施甸县', '530521000000', 2724, '0,2688,2724', 3, 1);
INSERT INTO `a_area` VALUES (2727, '龙陵县', '530523000000', 2724, '0,2688,2724', 3, 1);
INSERT INTO `a_area` VALUES (2728, '昌宁县', '530524000000', 2724, '0,2688,2724', 3, 1);
INSERT INTO `a_area` VALUES (2729, '腾冲市', '530581000000', 2724, '0,2688,2724', 3, 1);
INSERT INTO `a_area` VALUES (2730, '昭通市', '530600000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2731, '昭阳区', '530602000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2732, '鲁甸县', '530621000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2733, '巧家县', '530622000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2734, '盐津县', '530623000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2735, '大关县', '530624000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2736, '永善县', '530625000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2737, '绥江县', '530626000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2738, '镇雄县', '530627000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2739, '彝良县', '530628000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2740, '威信县', '530629000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2741, '水富市', '530681000000', 2730, '0,2688,2730', 3, 1);
INSERT INTO `a_area` VALUES (2742, '丽江市', '530700000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2743, '古城区', '530702000000', 2742, '0,2688,2742', 3, 1);
INSERT INTO `a_area` VALUES (2744, '玉龙纳西族自治县', '530721000000', 2742, '0,2688,2742', 3, 1);
INSERT INTO `a_area` VALUES (2745, '永胜县', '530722000000', 2742, '0,2688,2742', 3, 1);
INSERT INTO `a_area` VALUES (2746, '华坪县', '530723000000', 2742, '0,2688,2742', 3, 1);
INSERT INTO `a_area` VALUES (2747, '宁蒗彝族自治县', '530724000000', 2742, '0,2688,2742', 3, 1);
INSERT INTO `a_area` VALUES (2748, '普洱市', '530800000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2749, '思茅区', '530802000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2750, '宁洱哈尼族彝族自治县', '530821000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2751, '墨江哈尼族自治县', '530822000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2752, '景东彝族自治县', '530823000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2753, '景谷傣族彝族自治县', '530824000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2754, '镇沅彝族哈尼族拉祜族自治县', '530825000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2755, '江城哈尼族彝族自治县', '530826000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2756, '孟连傣族拉祜族佤族自治县', '530827000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2757, '澜沧拉祜族自治县', '530828000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2758, '西盟佤族自治县', '530829000000', 2748, '0,2688,2748', 3, 1);
INSERT INTO `a_area` VALUES (2759, '临沧市', '530900000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2760, '临翔区', '530902000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2761, '凤庆县', '530921000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2762, '云县', '530922000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2763, '永德县', '530923000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2764, '镇康县', '530924000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2765, '双江拉祜族佤族布朗族傣族自治县', '530925000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2766, '耿马傣族佤族自治县', '530926000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2767, '沧源佤族自治县', '530927000000', 2759, '0,2688,2759', 3, 1);
INSERT INTO `a_area` VALUES (2768, '楚雄彝族自治州', '532300000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2769, '楚雄市', '532301000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2770, '双柏县', '532322000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2771, '牟定县', '532323000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2772, '南华县', '532324000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2773, '姚安县', '532325000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2774, '大姚县', '532326000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2775, '永仁县', '532327000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2776, '元谋县', '532328000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2777, '武定县', '532329000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2778, '禄丰县', '532331000000', 2768, '0,2688,2768', 3, 1);
INSERT INTO `a_area` VALUES (2779, '红河哈尼族彝族自治州', '532500000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2780, '个旧市', '532501000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2781, '开远市', '532502000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2782, '蒙自市', '532503000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2783, '弥勒市', '532504000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2784, '屏边苗族自治县', '532523000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2785, '建水县', '532524000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2786, '石屏县', '532525000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2787, '泸西县', '532527000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2788, '元阳县', '532528000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2789, '红河县', '532529000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2790, '金平苗族瑶族傣族自治县', '532530000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2791, '绿春县', '532531000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2792, '河口瑶族自治县', '532532000000', 2779, '0,2688,2779', 3, 1);
INSERT INTO `a_area` VALUES (2793, '文山壮族苗族自治州', '532600000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2794, '文山市', '532601000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2795, '砚山县', '532622000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2796, '西畴县', '532623000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2797, '麻栗坡县', '532624000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2798, '马关县', '532625000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2799, '丘北县', '532626000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2800, '广南县', '532627000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2801, '富宁县', '532628000000', 2793, '0,2688,2793', 3, 1);
INSERT INTO `a_area` VALUES (2802, '西双版纳傣族自治州', '532800000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2803, '景洪市', '532801000000', 2802, '0,2688,2802', 3, 1);
INSERT INTO `a_area` VALUES (2804, '勐海县', '532822000000', 2802, '0,2688,2802', 3, 1);
INSERT INTO `a_area` VALUES (2805, '勐腊县', '532823000000', 2802, '0,2688,2802', 3, 1);
INSERT INTO `a_area` VALUES (2806, '大理白族自治州', '532900000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2807, '大理市', '532901000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2808, '漾濞彝族自治县', '532922000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2809, '祥云县', '532923000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2810, '宾川县', '532924000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2811, '弥渡县', '532925000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2812, '南涧彝族自治县', '532926000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2813, '巍山彝族回族自治县', '532927000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2814, '永平县', '532928000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2815, '云龙县', '532929000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2816, '洱源县', '532930000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2817, '剑川县', '532931000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2818, '鹤庆县', '532932000000', 2806, '0,2688,2806', 3, 1);
INSERT INTO `a_area` VALUES (2819, '德宏傣族景颇族自治州', '533100000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2820, '瑞丽市', '533102000000', 2819, '0,2688,2819', 3, 1);
INSERT INTO `a_area` VALUES (2821, '芒市', '533103000000', 2819, '0,2688,2819', 3, 1);
INSERT INTO `a_area` VALUES (2822, '梁河县', '533122000000', 2819, '0,2688,2819', 3, 1);
INSERT INTO `a_area` VALUES (2823, '盈江县', '533123000000', 2819, '0,2688,2819', 3, 1);
INSERT INTO `a_area` VALUES (2824, '陇川县', '533124000000', 2819, '0,2688,2819', 3, 1);
INSERT INTO `a_area` VALUES (2825, '怒江傈僳族自治州', '533300000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2826, '泸水市', '533301000000', 2825, '0,2688,2825', 3, 1);
INSERT INTO `a_area` VALUES (2827, '福贡县', '533323000000', 2825, '0,2688,2825', 3, 1);
INSERT INTO `a_area` VALUES (2828, '贡山独龙族怒族自治县', '533324000000', 2825, '0,2688,2825', 3, 1);
INSERT INTO `a_area` VALUES (2829, '兰坪白族普米族自治县', '533325000000', 2825, '0,2688,2825', 3, 1);
INSERT INTO `a_area` VALUES (2830, '迪庆藏族自治州', '533400000000', 2688, '0,2688', 2, 1);
INSERT INTO `a_area` VALUES (2831, '香格里拉市', '533401000000', 2830, '0,2688,2830', 3, 1);
INSERT INTO `a_area` VALUES (2832, '德钦县', '533422000000', 2830, '0,2688,2830', 3, 1);
INSERT INTO `a_area` VALUES (2833, '维西傈僳族自治县', '533423000000', 2830, '0,2688,2830', 3, 1);
INSERT INTO `a_area` VALUES (2834, '西藏自治区', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2835, '拉萨市', '540100000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2836, '城关区', '540102000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2837, '堆龙德庆区', '540103000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2838, '达孜区', '540104000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2839, '林周县', '540121000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2840, '当雄县', '540122000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2841, '尼木县', '540123000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2842, '曲水县', '540124000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2843, '墨竹工卡县', '540127000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2844, '格尔木藏青工业园区', '540171000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2845, '拉萨经济技术开发区', '540172000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2846, '西藏文化旅游创意园区', '540173000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2847, '达孜工业园区', '540174000000', 2835, '0,2834,2835', 3, 1);
INSERT INTO `a_area` VALUES (2848, '日喀则市', '540200000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2849, '桑珠孜区', '540202000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2850, '南木林县', '540221000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2851, '江孜县', '540222000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2852, '定日县', '540223000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2853, '萨迦县', '540224000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2854, '拉孜县', '540225000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2855, '昂仁县', '540226000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2856, '谢通门县', '540227000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2857, '白朗县', '540228000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2858, '仁布县', '540229000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2859, '康马县', '540230000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2860, '定结县', '540231000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2861, '仲巴县', '540232000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2862, '亚东县', '540233000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2863, '吉隆县', '540234000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2864, '聂拉木县', '540235000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2865, '萨嘎县', '540236000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2866, '岗巴县', '540237000000', 2848, '0,2834,2848', 3, 1);
INSERT INTO `a_area` VALUES (2867, '昌都市', '540300000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2868, '卡若区', '540302000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2869, '江达县', '540321000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2870, '贡觉县', '540322000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2871, '类乌齐县', '540323000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2872, '丁青县', '540324000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2873, '察雅县', '540325000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2874, '八宿县', '540326000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2875, '左贡县', '540327000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2876, '芒康县', '540328000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2877, '洛隆县', '540329000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2878, '边坝县', '540330000000', 2867, '0,2834,2867', 3, 1);
INSERT INTO `a_area` VALUES (2879, '林芝市', '540400000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2880, '巴宜区', '540402000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2881, '工布江达县', '540421000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2882, '米林县', '540422000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2883, '墨脱县', '540423000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2884, '波密县', '540424000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2885, '察隅县', '540425000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2886, '朗县', '540426000000', 2879, '0,2834,2879', 3, 1);
INSERT INTO `a_area` VALUES (2887, '山南市', '540500000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2888, '乃东区', '540502000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2889, '扎囊县', '540521000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2890, '贡嘎县', '540522000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2891, '桑日县', '540523000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2892, '琼结县', '540524000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2893, '曲松县', '540525000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2894, '措美县', '540526000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2895, '洛扎县', '540527000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2896, '加查县', '540528000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2897, '隆子县', '540529000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2898, '错那县', '540530000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2899, '浪卡子县', '540531000000', 2887, '0,2834,2887', 3, 1);
INSERT INTO `a_area` VALUES (2900, '那曲市', '540600000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2901, '色尼区', '540602000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2902, '嘉黎县', '540621000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2903, '比如县', '540622000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2904, '聂荣县', '540623000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2905, '安多县', '540624000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2906, '申扎县', '540625000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2907, '索县', '540626000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2908, '班戈县', '540627000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2909, '巴青县', '540628000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2910, '尼玛县', '540629000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2911, '双湖县', '540630000000', 2900, '0,2834,2900', 3, 1);
INSERT INTO `a_area` VALUES (2912, '阿里地区', '542500000000', 2834, '0,2834', 2, 1);
INSERT INTO `a_area` VALUES (2913, '普兰县', '542521000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2914, '札达县', '542522000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2915, '噶尔县', '542523000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2916, '日土县', '542524000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2917, '革吉县', '542525000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2918, '改则县', '542526000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2919, '措勤县', '542527000000', 2912, '0,2834,2912', 3, 1);
INSERT INTO `a_area` VALUES (2920, '陕西省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (2921, '西安市', '610100000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2922, '铜川市', '610200000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2923, '王益区', '610202000000', 2922, '0,2920,2922', 3, 1);
INSERT INTO `a_area` VALUES (2924, '印台区', '610203000000', 2922, '0,2920,2922', 3, 1);
INSERT INTO `a_area` VALUES (2925, '耀州区', '610204000000', 2922, '0,2920,2922', 3, 1);
INSERT INTO `a_area` VALUES (2926, '宜君县', '610222000000', 2922, '0,2920,2922', 3, 1);
INSERT INTO `a_area` VALUES (2927, '宝鸡市', '610300000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2928, '渭滨区', '610302000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2929, '金台区', '610303000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2930, '陈仓区', '610304000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2931, '凤翔县', '610322000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2932, '岐山县', '610323000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2933, '扶风县', '610324000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2934, '眉县', '610326000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2935, '陇县', '610327000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2936, '千阳县', '610328000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2937, '麟游县', '610329000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2938, '凤县', '610330000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2939, '太白县', '610331000000', 2927, '0,2920,2927', 3, 1);
INSERT INTO `a_area` VALUES (2940, '咸阳市', '610400000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2941, '秦都区', '610402000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2942, '杨陵区', '610403000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2943, '渭城区', '610404000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2944, '三原县', '610422000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2945, '泾阳县', '610423000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2946, '乾县', '610424000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2947, '礼泉县', '610425000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2948, '永寿县', '610426000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2949, '长武县', '610428000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2950, '旬邑县', '610429000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2951, '淳化县', '610430000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2952, '武功县', '610431000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2953, '兴平市', '610481000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2954, '彬州市', '610482000000', 2940, '0,2920,2940', 3, 1);
INSERT INTO `a_area` VALUES (2955, '渭南市', '610500000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2956, '临渭区', '610502000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2957, '华州区', '610503000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2958, '潼关县', '610522000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2959, '大荔县', '610523000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2960, '合阳县', '610524000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2961, '澄城县', '610525000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2962, '蒲城县', '610526000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2963, '白水县', '610527000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2964, '富平县', '610528000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2965, '韩城市', '610581000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2966, '华阴市', '610582000000', 2955, '0,2920,2955', 3, 1);
INSERT INTO `a_area` VALUES (2967, '延安市', '610600000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2968, '宝塔区', '610602000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2969, '安塞区', '610603000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2970, '延长县', '610621000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2971, '延川县', '610622000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2972, '志丹县', '610625000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2973, '吴起县', '610626000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2974, '甘泉县', '610627000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2975, '富县', '610628000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2976, '洛川县', '610629000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2977, '宜川县', '610630000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2978, '黄龙县', '610631000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2979, '黄陵县', '610632000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2980, '子长市', '610681000000', 2967, '0,2920,2967', 3, 1);
INSERT INTO `a_area` VALUES (2981, '汉中市', '610700000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2982, '汉台区', '610702000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2983, '南郑区', '610703000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2984, '城固县', '610722000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2985, '洋县', '610723000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2986, '西乡县', '610724000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2987, '勉县', '610725000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2988, '宁强县', '610726000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2989, '略阳县', '610727000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2990, '镇巴县', '610728000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2991, '留坝县', '610729000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2992, '佛坪县', '610730000000', 2981, '0,2920,2981', 3, 1);
INSERT INTO `a_area` VALUES (2993, '榆林市', '610800000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (2994, '榆阳区', '610802000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (2995, '横山区', '610803000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (2996, '府谷县', '610822000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (2997, '靖边县', '610824000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (2998, '定边县', '610825000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (2999, '绥德县', '610826000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3000, '米脂县', '610827000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3001, '佳县', '610828000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3002, '吴堡县', '610829000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3003, '清涧县', '610830000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3004, '子洲县', '610831000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3005, '神木市', '610881000000', 2993, '0,2920,2993', 3, 1);
INSERT INTO `a_area` VALUES (3006, '安康市', '610900000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (3007, '汉滨区', '610902000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3008, '汉阴县', '610921000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3009, '石泉县', '610922000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3010, '宁陕县', '610923000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3011, '紫阳县', '610924000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3012, '岚皋县', '610925000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3013, '平利县', '610926000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3014, '镇坪县', '610927000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3015, '旬阳县', '610928000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3016, '白河县', '610929000000', 3006, '0,2920,3006', 3, 1);
INSERT INTO `a_area` VALUES (3017, '商洛市', '611000000000', 2920, '0,2920', 2, 1);
INSERT INTO `a_area` VALUES (3018, '商州区', '611002000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3019, '洛南县', '611021000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3020, '丹凤县', '611022000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3021, '商南县', '611023000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3022, '山阳县', '611024000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3023, '镇安县', '611025000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3024, '柞水县', '611026000000', 3017, '0,2920,3017', 3, 1);
INSERT INTO `a_area` VALUES (3025, '甘肃省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (3026, '兰州市', '620100000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3027, '城关区', '620102000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3028, '七里河区', '620103000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3029, '西固区', '620104000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3030, '安宁区', '620105000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3031, '红古区', '620111000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3032, '永登县', '620121000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3033, '皋兰县', '620122000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3034, '榆中县', '620123000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3035, '兰州新区', '620171000000', 3026, '0,3025,3026', 3, 1);
INSERT INTO `a_area` VALUES (3036, '嘉峪关市', '620200000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3037, '市辖区', '620201000000', 3036, '0,3025,3036', 3, 1);
INSERT INTO `a_area` VALUES (3038, '金昌市', '620300000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3039, '金川区', '620302000000', 3038, '0,3025,3038', 3, 1);
INSERT INTO `a_area` VALUES (3040, '永昌县', '620321000000', 3038, '0,3025,3038', 3, 1);
INSERT INTO `a_area` VALUES (3041, '白银市', '620400000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3042, '白银区', '620402000000', 3041, '0,3025,3041', 3, 1);
INSERT INTO `a_area` VALUES (3043, '平川区', '620403000000', 3041, '0,3025,3041', 3, 1);
INSERT INTO `a_area` VALUES (3044, '靖远县', '620421000000', 3041, '0,3025,3041', 3, 1);
INSERT INTO `a_area` VALUES (3045, '会宁县', '620422000000', 3041, '0,3025,3041', 3, 1);
INSERT INTO `a_area` VALUES (3046, '景泰县', '620423000000', 3041, '0,3025,3041', 3, 1);
INSERT INTO `a_area` VALUES (3047, '天水市', '620500000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3048, '秦州区', '620502000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3049, '麦积区', '620503000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3050, '清水县', '620521000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3051, '秦安县', '620522000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3052, '甘谷县', '620523000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3053, '武山县', '620524000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3054, '张家川回族自治县', '620525000000', 3047, '0,3025,3047', 3, 1);
INSERT INTO `a_area` VALUES (3055, '武威市', '620600000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3056, '凉州区', '620602000000', 3055, '0,3025,3055', 3, 1);
INSERT INTO `a_area` VALUES (3057, '民勤县', '620621000000', 3055, '0,3025,3055', 3, 1);
INSERT INTO `a_area` VALUES (3058, '古浪县', '620622000000', 3055, '0,3025,3055', 3, 1);
INSERT INTO `a_area` VALUES (3059, '天祝藏族自治县', '620623000000', 3055, '0,3025,3055', 3, 1);
INSERT INTO `a_area` VALUES (3060, '张掖市', '620700000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3061, '甘州区', '620702000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3062, '肃南裕固族自治县', '620721000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3063, '民乐县', '620722000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3064, '临泽县', '620723000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3065, '高台县', '620724000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3066, '山丹县', '620725000000', 3060, '0,3025,3060', 3, 1);
INSERT INTO `a_area` VALUES (3067, '平凉市', '620800000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3068, '崆峒区', '620802000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3069, '泾川县', '620821000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3070, '灵台县', '620822000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3071, '崇信县', '620823000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3072, '庄浪县', '620825000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3073, '静宁县', '620826000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3074, '华亭市', '620881000000', 3067, '0,3025,3067', 3, 1);
INSERT INTO `a_area` VALUES (3075, '酒泉市', '620900000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3076, '肃州区', '620902000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3077, '金塔县', '620921000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3078, '瓜州县', '620922000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3079, '肃北蒙古族自治县', '620923000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3080, '阿克塞哈萨克族自治县', '620924000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3081, '玉门市', '620981000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3082, '敦煌市', '620982000000', 3075, '0,3025,3075', 3, 1);
INSERT INTO `a_area` VALUES (3083, '庆阳市', '621000000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3084, '西峰区', '621002000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3085, '庆城县', '621021000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3086, '环县', '621022000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3087, '华池县', '621023000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3088, '合水县', '621024000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3089, '正宁县', '621025000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3090, '宁县', '621026000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3091, '镇原县', '621027000000', 3083, '0,3025,3083', 3, 1);
INSERT INTO `a_area` VALUES (3092, '定西市', '621100000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3093, '安定区', '621102000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3094, '通渭县', '621121000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3095, '陇西县', '621122000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3096, '渭源县', '621123000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3097, '临洮县', '621124000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3098, '漳县', '621125000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3099, '岷县', '621126000000', 3092, '0,3025,3092', 3, 1);
INSERT INTO `a_area` VALUES (3100, '陇南市', '621200000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3101, '武都区', '621202000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3102, '成县', '621221000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3103, '文县', '621222000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3104, '宕昌县', '621223000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3105, '康县', '621224000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3106, '西和县', '621225000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3107, '礼县', '621226000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3108, '徽县', '621227000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3109, '两当县', '621228000000', 3100, '0,3025,3100', 3, 1);
INSERT INTO `a_area` VALUES (3110, '临夏回族自治州', '622900000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3111, '临夏市', '622901000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3112, '临夏县', '622921000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3113, '康乐县', '622922000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3114, '永靖县', '622923000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3115, '广河县', '622924000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3116, '和政县', '622925000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3117, '东乡族自治县', '622926000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3118, '积石山保安族东乡族撒拉族自治县', '622927000000', 3110, '0,3025,3110', 3, 1);
INSERT INTO `a_area` VALUES (3119, '甘南藏族自治州', '623000000000', 3025, '0,3025', 2, 1);
INSERT INTO `a_area` VALUES (3120, '合作市', '623001000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3121, '临潭县', '623021000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3122, '卓尼县', '623022000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3123, '舟曲县', '623023000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3124, '迭部县', '623024000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3125, '玛曲县', '623025000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3126, '碌曲县', '623026000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3127, '夏河县', '623027000000', 3119, '0,3025,3119', 3, 1);
INSERT INTO `a_area` VALUES (3128, '青海省', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (3129, '西宁市', '630100000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3130, '城东区', '630102000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3131, '城中区', '630103000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3132, '城西区', '630104000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3133, '城北区', '630105000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3134, '湟中区', '630106000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3135, '大通回族土族自治县', '630121000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3136, '湟源县', '630123000000', 3129, '0,3128,3129', 3, 1);
INSERT INTO `a_area` VALUES (3137, '海东市', '630200000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3138, '乐都区', '630202000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3139, '平安区', '630203000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3140, '民和回族土族自治县', '630222000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3141, '互助土族自治县', '630223000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3142, '化隆回族自治县', '630224000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3143, '循化撒拉族自治县', '630225000000', 3137, '0,3128,3137', 3, 1);
INSERT INTO `a_area` VALUES (3144, '海北藏族自治州', '632200000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3145, '门源回族自治县', '632221000000', 3144, '0,3128,3144', 3, 1);
INSERT INTO `a_area` VALUES (3146, '祁连县', '632222000000', 3144, '0,3128,3144', 3, 1);
INSERT INTO `a_area` VALUES (3147, '海晏县', '632223000000', 3144, '0,3128,3144', 3, 1);
INSERT INTO `a_area` VALUES (3148, '刚察县', '632224000000', 3144, '0,3128,3144', 3, 1);
INSERT INTO `a_area` VALUES (3149, '黄南藏族自治州', '632300000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3150, '同仁县', '632321000000', 3149, '0,3128,3149', 3, 1);
INSERT INTO `a_area` VALUES (3151, '尖扎县', '632322000000', 3149, '0,3128,3149', 3, 1);
INSERT INTO `a_area` VALUES (3152, '泽库县', '632323000000', 3149, '0,3128,3149', 3, 1);
INSERT INTO `a_area` VALUES (3153, '河南蒙古族自治县', '632324000000', 3149, '0,3128,3149', 3, 1);
INSERT INTO `a_area` VALUES (3154, '海南藏族自治州', '632500000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3155, '共和县', '632521000000', 3154, '0,3128,3154', 3, 1);
INSERT INTO `a_area` VALUES (3156, '同德县', '632522000000', 3154, '0,3128,3154', 3, 1);
INSERT INTO `a_area` VALUES (3157, '贵德县', '632523000000', 3154, '0,3128,3154', 3, 1);
INSERT INTO `a_area` VALUES (3158, '兴海县', '632524000000', 3154, '0,3128,3154', 3, 1);
INSERT INTO `a_area` VALUES (3159, '贵南县', '632525000000', 3154, '0,3128,3154', 3, 1);
INSERT INTO `a_area` VALUES (3160, '果洛藏族自治州', '632600000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3161, '玛沁县', '632621000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3162, '班玛县', '632622000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3163, '甘德县', '632623000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3164, '达日县', '632624000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3165, '久治县', '632625000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3166, '玛多县', '632626000000', 3160, '0,3128,3160', 3, 1);
INSERT INTO `a_area` VALUES (3167, '玉树藏族自治州', '632700000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3168, '玉树市', '632701000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3169, '杂多县', '632722000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3170, '称多县', '632723000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3171, '治多县', '632724000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3172, '囊谦县', '632725000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3173, '曲麻莱县', '632726000000', 3167, '0,3128,3167', 3, 1);
INSERT INTO `a_area` VALUES (3174, '海西蒙古族藏族自治州', '632800000000', 3128, '0,3128', 2, 1);
INSERT INTO `a_area` VALUES (3175, '格尔木市', '632801000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3176, '德令哈市', '632802000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3177, '茫崖市', '632803000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3178, '乌兰县', '632821000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3179, '都兰县', '632822000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3180, '天峻县', '632823000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3181, '大柴旦行政委员会', '632857000000', 3174, '0,3128,3174', 3, 1);
INSERT INTO `a_area` VALUES (3182, '宁夏回族自治区', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (3183, '银川市', '640100000000', 3182, '0,3182', 2, 1);
INSERT INTO `a_area` VALUES (3184, '兴庆区', '640104000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3185, '西夏区', '640105000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3186, '金凤区', '640106000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3187, '永宁县', '640121000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3188, '贺兰县', '640122000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3189, '灵武市', '640181000000', 3183, '0,3182,3183', 3, 1);
INSERT INTO `a_area` VALUES (3190, '石嘴山市', '640200000000', 3182, '0,3182', 2, 1);
INSERT INTO `a_area` VALUES (3191, '大武口区', '640202000000', 3190, '0,3182,3190', 3, 1);
INSERT INTO `a_area` VALUES (3192, '惠农区', '640205000000', 3190, '0,3182,3190', 3, 1);
INSERT INTO `a_area` VALUES (3193, '平罗县', '640221000000', 3190, '0,3182,3190', 3, 1);
INSERT INTO `a_area` VALUES (3194, '吴忠市', '640300000000', 3182, '0,3182', 2, 1);
INSERT INTO `a_area` VALUES (3195, '利通区', '640302000000', 3194, '0,3182,3194', 3, 1);
INSERT INTO `a_area` VALUES (3196, '红寺堡区', '640303000000', 3194, '0,3182,3194', 3, 1);
INSERT INTO `a_area` VALUES (3197, '盐池县', '640323000000', 3194, '0,3182,3194', 3, 1);
INSERT INTO `a_area` VALUES (3198, '同心县', '640324000000', 3194, '0,3182,3194', 3, 1);
INSERT INTO `a_area` VALUES (3199, '青铜峡市', '640381000000', 3194, '0,3182,3194', 3, 1);
INSERT INTO `a_area` VALUES (3200, '固原市', '640400000000', 3182, '0,3182', 2, 1);
INSERT INTO `a_area` VALUES (3201, '原州区', '640402000000', 3200, '0,3182,3200', 3, 1);
INSERT INTO `a_area` VALUES (3202, '西吉县', '640422000000', 3200, '0,3182,3200', 3, 1);
INSERT INTO `a_area` VALUES (3203, '隆德县', '640423000000', 3200, '0,3182,3200', 3, 1);
INSERT INTO `a_area` VALUES (3204, '泾源县', '640424000000', 3200, '0,3182,3200', 3, 1);
INSERT INTO `a_area` VALUES (3205, '彭阳县', '640425000000', 3200, '0,3182,3200', 3, 1);
INSERT INTO `a_area` VALUES (3206, '中卫市', '640500000000', 3182, '0,3182', 2, 1);
INSERT INTO `a_area` VALUES (3207, '沙坡头区', '640502000000', 3206, '0,3182,3206', 3, 1);
INSERT INTO `a_area` VALUES (3208, '中宁县', '640521000000', 3206, '0,3182,3206', 3, 1);
INSERT INTO `a_area` VALUES (3209, '海原县', '640522000000', 3206, '0,3182,3206', 3, 1);
INSERT INTO `a_area` VALUES (3210, '新疆维吾尔自治区', '', 0, '0', 1, 1);
INSERT INTO `a_area` VALUES (3211, '乌鲁木齐市', '650100000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3212, '天山区', '650102000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3213, '沙依巴克区', '650103000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3214, '新市区', '650104000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3215, '水磨沟区', '650105000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3216, '头屯河区', '650106000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3217, '达坂城区', '650107000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3218, '米东区', '650109000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3219, '乌鲁木齐县', '650121000000', 3211, '0,3210,3211', 3, 1);
INSERT INTO `a_area` VALUES (3220, '克拉玛依市', '650200000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3221, '独山子区', '650202000000', 3220, '0,3210,3220', 3, 1);
INSERT INTO `a_area` VALUES (3222, '克拉玛依区', '650203000000', 3220, '0,3210,3220', 3, 1);
INSERT INTO `a_area` VALUES (3223, '白碱滩区', '650204000000', 3220, '0,3210,3220', 3, 1);
INSERT INTO `a_area` VALUES (3224, '乌尔禾区', '650205000000', 3220, '0,3210,3220', 3, 1);
INSERT INTO `a_area` VALUES (3225, '吐鲁番市', '650400000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3226, '高昌区', '650402000000', 3225, '0,3210,3225', 3, 1);
INSERT INTO `a_area` VALUES (3227, '鄯善县', '650421000000', 3225, '0,3210,3225', 3, 1);
INSERT INTO `a_area` VALUES (3228, '托克逊县', '650422000000', 3225, '0,3210,3225', 3, 1);
INSERT INTO `a_area` VALUES (3229, '哈密市', '650500000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3230, '伊州区', '650502000000', 3229, '0,3210,3229', 3, 1);
INSERT INTO `a_area` VALUES (3231, '巴里坤哈萨克自治县', '650521000000', 3229, '0,3210,3229', 3, 1);
INSERT INTO `a_area` VALUES (3232, '伊吾县', '650522000000', 3229, '0,3210,3229', 3, 1);
INSERT INTO `a_area` VALUES (3233, '昌吉回族自治州', '652300000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3234, '昌吉市', '652301000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3235, '阜康市', '652302000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3236, '呼图壁县', '652323000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3237, '玛纳斯县', '652324000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3238, '奇台县', '652325000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3239, '吉木萨尔县', '652327000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3240, '木垒哈萨克自治县', '652328000000', 3233, '0,3210,3233', 3, 1);
INSERT INTO `a_area` VALUES (3241, '博尔塔拉蒙古自治州', '652700000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3242, '博乐市', '652701000000', 3241, '0,3210,3241', 3, 1);
INSERT INTO `a_area` VALUES (3243, '阿拉山口市', '652702000000', 3241, '0,3210,3241', 3, 1);
INSERT INTO `a_area` VALUES (3244, '精河县', '652722000000', 3241, '0,3210,3241', 3, 1);
INSERT INTO `a_area` VALUES (3245, '温泉县', '652723000000', 3241, '0,3210,3241', 3, 1);
INSERT INTO `a_area` VALUES (3246, '巴音郭楞蒙古自治州', '652800000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3247, '库尔勒市', '652801000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3248, '轮台县', '652822000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3249, '尉犁县', '652823000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3250, '若羌县', '652824000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3251, '且末县', '652825000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3252, '焉耆回族自治县', '652826000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3253, '和静县', '652827000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3254, '和硕县', '652828000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3255, '博湖县', '652829000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3256, '库尔勒经济技术开发区', '652871000000', 3246, '0,3210,3246', 3, 1);
INSERT INTO `a_area` VALUES (3257, '阿克苏地区', '652900000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3258, '阿克苏市', '652901000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3259, '库车市', '652902000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3260, '温宿县', '652922000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3261, '沙雅县', '652924000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3262, '新和县', '652925000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3263, '拜城县', '652926000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3264, '乌什县', '652927000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3265, '阿瓦提县', '652928000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3266, '柯坪县', '652929000000', 3257, '0,3210,3257', 3, 1);
INSERT INTO `a_area` VALUES (3267, '克孜勒苏柯尔克孜自治州', '653000000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3268, '阿图什市', '653001000000', 3267, '0,3210,3267', 3, 1);
INSERT INTO `a_area` VALUES (3269, '阿克陶县', '653022000000', 3267, '0,3210,3267', 3, 1);
INSERT INTO `a_area` VALUES (3270, '阿合奇县', '653023000000', 3267, '0,3210,3267', 3, 1);
INSERT INTO `a_area` VALUES (3271, '乌恰县', '653024000000', 3267, '0,3210,3267', 3, 1);
INSERT INTO `a_area` VALUES (3272, '喀什地区', '653100000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3273, '喀什市', '653101000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3274, '疏附县', '653121000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3275, '疏勒县', '653122000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3276, '英吉沙县', '653123000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3277, '泽普县', '653124000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3278, '莎车县', '653125000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3279, '叶城县', '653126000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3280, '麦盖提县', '653127000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3281, '岳普湖县', '653128000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3282, '伽师县', '653129000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3283, '巴楚县', '653130000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3284, '塔什库尔干塔吉克自治县', '653131000000', 3272, '0,3210,3272', 3, 1);
INSERT INTO `a_area` VALUES (3285, '和田地区', '653200000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3286, '和田市', '653201000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3287, '和田县', '653221000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3288, '墨玉县', '653222000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3289, '皮山县', '653223000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3290, '洛浦县', '653224000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3291, '策勒县', '653225000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3292, '于田县', '653226000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3293, '民丰县', '653227000000', 3285, '0,3210,3285', 3, 1);
INSERT INTO `a_area` VALUES (3294, '伊犁哈萨克自治州', '654000000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3295, '伊宁市', '654002000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3296, '奎屯市', '654003000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3297, '霍尔果斯市', '654004000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3298, '伊宁县', '654021000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3299, '察布查尔锡伯自治县', '654022000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3300, '霍城县', '654023000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3301, '巩留县', '654024000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3302, '新源县', '654025000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3303, '昭苏县', '654026000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3304, '特克斯县', '654027000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3305, '尼勒克县', '654028000000', 3294, '0,3210,3294', 3, 1);
INSERT INTO `a_area` VALUES (3306, '塔城地区', '654200000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3307, '塔城市', '654201000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3308, '乌苏市', '654202000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3309, '额敏县', '654221000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3310, '沙湾县', '654223000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3311, '托里县', '654224000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3312, '裕民县', '654225000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3313, '和布克赛尔蒙古自治县', '654226000000', 3306, '0,3210,3306', 3, 1);
INSERT INTO `a_area` VALUES (3314, '阿勒泰地区', '654300000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3315, '阿勒泰市', '654301000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3316, '布尔津县', '654321000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3317, '富蕴县', '654322000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3318, '福海县', '654323000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3319, '哈巴河县', '654324000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3320, '青河县', '654325000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3321, '吉木乃县', '654326000000', 3314, '0,3210,3314', 3, 1);
INSERT INTO `a_area` VALUES (3322, '自治区直辖县级行政区划', '659000000000', 3210, '0,3210', 2, 1);
INSERT INTO `a_area` VALUES (3323, '石河子市', '659001000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3324, '阿拉尔市', '659002000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3325, '图木舒克市', '659003000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3326, '五家渠市', '659004000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3327, '北屯市', '659005000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3328, '铁门关市', '659006000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3329, '双河市', '659007000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3330, '可克达拉市', '659008000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3331, '昆玉市', '659009000000', 3322, '0,3210,3322', 3, 1);
INSERT INTO `a_area` VALUES (3332, '胡杨河市', '659010000000', 3322, '0,3210,3322', 3, 1);

-- ----------------------------
-- Table structure for a_bind_admin_group
-- ----------------------------
DROP TABLE IF EXISTS `a_bind_admin_group`;
CREATE TABLE `a_bind_admin_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户组绑定表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_bind_admin_group
-- ----------------------------
INSERT INTO `a_bind_admin_group` VALUES (1, 1, 1, 1, 1657531025, NULL);
INSERT INTO `a_bind_admin_group` VALUES (2, 2, 1, 0, 1657531025, 1657531040);
INSERT INTO `a_bind_admin_group` VALUES (3, 4, 1, 1, 1657531025, NULL);
INSERT INTO `a_bind_admin_group` VALUES (4, 7, 1, 1, 1657531040, NULL);

-- ----------------------------
-- Table structure for a_bind_admin_role
-- ----------------------------
DROP TABLE IF EXISTS `a_bind_admin_role`;
CREATE TABLE `a_bind_admin_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0,1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户角色绑定表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_bind_admin_role
-- ----------------------------
INSERT INTO `a_bind_admin_role` VALUES (1, 5, 3, 0);
INSERT INTO `a_bind_admin_role` VALUES (2, 5, 2, 0);
INSERT INTO `a_bind_admin_role` VALUES (3, 1, 1, 1);
INSERT INTO `a_bind_admin_role` VALUES (4, 2, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (5, 2, 3, 0);
INSERT INTO `a_bind_admin_role` VALUES (6, 4, 3, 0);
INSERT INTO `a_bind_admin_role` VALUES (7, 4, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (8, 4, 5, 1);
INSERT INTO `a_bind_admin_role` VALUES (9, 2, 9, 0);
INSERT INTO `a_bind_admin_role` VALUES (10, 2, 3, 0);
INSERT INTO `a_bind_admin_role` VALUES (11, 2, 5, 0);
INSERT INTO `a_bind_admin_role` VALUES (12, 2, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (13, 2, 9, 0);
INSERT INTO `a_bind_admin_role` VALUES (14, 2, 5, 0);
INSERT INTO `a_bind_admin_role` VALUES (15, 2, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (16, 2, 3, 1);
INSERT INTO `a_bind_admin_role` VALUES (17, 2, 4, 0);
INSERT INTO `a_bind_admin_role` VALUES (18, 2, 5, 0);
INSERT INTO `a_bind_admin_role` VALUES (19, 2, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (20, 2, 7, 0);
INSERT INTO `a_bind_admin_role` VALUES (21, 4, 2, 1);
INSERT INTO `a_bind_admin_role` VALUES (22, 6, 5, 0);
INSERT INTO `a_bind_admin_role` VALUES (23, 6, 3, 1);
INSERT INTO `a_bind_admin_role` VALUES (24, 4, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (25, 7, 6, 0);
INSERT INTO `a_bind_admin_role` VALUES (26, 6, 9, 1);
INSERT INTO `a_bind_admin_role` VALUES (27, 8, 4, 1);
INSERT INTO `a_bind_admin_role` VALUES (28, 3, 2, 1);
INSERT INTO `a_bind_admin_role` VALUES (29, 5, 4, 1);
INSERT INTO `a_bind_admin_role` VALUES (30, 7, 3, 1);
INSERT INTO `a_bind_admin_role` VALUES (31, 8, 3, 1);

-- ----------------------------
-- Table structure for a_bind_role_addons_rule
-- ----------------------------
DROP TABLE IF EXISTS `a_bind_role_addons_rule`;
CREATE TABLE `a_bind_role_addons_rule`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `addon_id` int(11) NULL DEFAULT NULL,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0,1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for a_bind_role_rule
-- ----------------------------
DROP TABLE IF EXISTS `a_bind_role_rule`;
CREATE TABLE `a_bind_role_rule`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `rule_id` int(11) NOT NULL,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0,1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 147 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色规则绑定表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_bind_role_rule
-- ----------------------------
INSERT INTO `a_bind_role_rule` VALUES (1, 1, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (2, 1, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (3, 1, 3, 1);
INSERT INTO `a_bind_role_rule` VALUES (4, 1, 4, 1);
INSERT INTO `a_bind_role_rule` VALUES (5, 1, 5, 1);
INSERT INTO `a_bind_role_rule` VALUES (6, 1, 6, 1);
INSERT INTO `a_bind_role_rule` VALUES (7, 1, 7, 1);
INSERT INTO `a_bind_role_rule` VALUES (8, 1, 8, 1);
INSERT INTO `a_bind_role_rule` VALUES (9, 1, 9, 1);
INSERT INTO `a_bind_role_rule` VALUES (10, 1, 10, 1);
INSERT INTO `a_bind_role_rule` VALUES (11, 1, 11, 1);
INSERT INTO `a_bind_role_rule` VALUES (12, 1, 12, 1);
INSERT INTO `a_bind_role_rule` VALUES (13, 1, 13, 1);
INSERT INTO `a_bind_role_rule` VALUES (14, 1, 14, 1);
INSERT INTO `a_bind_role_rule` VALUES (15, 1, 15, 1);
INSERT INTO `a_bind_role_rule` VALUES (16, 1, 16, 1);
INSERT INTO `a_bind_role_rule` VALUES (17, 1, 17, 1);
INSERT INTO `a_bind_role_rule` VALUES (18, 1, 18, 1);
INSERT INTO `a_bind_role_rule` VALUES (19, 1, 19, 1);
INSERT INTO `a_bind_role_rule` VALUES (20, 1, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (21, 1, 21, 1);
INSERT INTO `a_bind_role_rule` VALUES (22, 1, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (23, 1, 23, 1);
INSERT INTO `a_bind_role_rule` VALUES (24, 1, 24, 1);
INSERT INTO `a_bind_role_rule` VALUES (25, 1, 25, 1);
INSERT INTO `a_bind_role_rule` VALUES (26, 1, 26, 1);
INSERT INTO `a_bind_role_rule` VALUES (27, 1, 27, 1);
INSERT INTO `a_bind_role_rule` VALUES (28, 1, 28, 1);
INSERT INTO `a_bind_role_rule` VALUES (29, 1, 29, 1);
INSERT INTO `a_bind_role_rule` VALUES (30, 1, 30, 1);
INSERT INTO `a_bind_role_rule` VALUES (31, 1, 31, 1);
INSERT INTO `a_bind_role_rule` VALUES (32, 1, 32, 1);
INSERT INTO `a_bind_role_rule` VALUES (33, 1, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (34, 4, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (35, 4, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (36, 4, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (37, 4, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (38, 4, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (39, 2, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (40, 2, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (41, 2, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (42, 2, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (43, 2, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (44, 2, 13, 1);
INSERT INTO `a_bind_role_rule` VALUES (45, 2, 14, 0);
INSERT INTO `a_bind_role_rule` VALUES (46, 2, 16, 0);
INSERT INTO `a_bind_role_rule` VALUES (47, 2, 15, 0);
INSERT INTO `a_bind_role_rule` VALUES (48, 2, 17, 0);
INSERT INTO `a_bind_role_rule` VALUES (49, 2, 29, 0);
INSERT INTO `a_bind_role_rule` VALUES (50, 2, 30, 0);
INSERT INTO `a_bind_role_rule` VALUES (51, 2, 21, 1);
INSERT INTO `a_bind_role_rule` VALUES (52, 2, 23, 1);
INSERT INTO `a_bind_role_rule` VALUES (53, 2, 26, 1);
INSERT INTO `a_bind_role_rule` VALUES (54, 2, 27, 1);
INSERT INTO `a_bind_role_rule` VALUES (55, 2, 28, 1);
INSERT INTO `a_bind_role_rule` VALUES (56, 2, 18, 1);
INSERT INTO `a_bind_role_rule` VALUES (57, 2, 19, 1);
INSERT INTO `a_bind_role_rule` VALUES (58, 3, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (59, 3, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (60, 3, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (61, 3, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (62, 3, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (63, 3, 13, 1);
INSERT INTO `a_bind_role_rule` VALUES (64, 3, 14, 1);
INSERT INTO `a_bind_role_rule` VALUES (65, 3, 16, 1);
INSERT INTO `a_bind_role_rule` VALUES (66, 3, 15, 1);
INSERT INTO `a_bind_role_rule` VALUES (67, 3, 21, 1);
INSERT INTO `a_bind_role_rule` VALUES (68, 3, 23, 1);
INSERT INTO `a_bind_role_rule` VALUES (69, 3, 18, 1);
INSERT INTO `a_bind_role_rule` VALUES (70, 3, 19, 1);
INSERT INTO `a_bind_role_rule` VALUES (71, 4, 18, 1);
INSERT INTO `a_bind_role_rule` VALUES (72, 4, 19, 1);
INSERT INTO `a_bind_role_rule` VALUES (73, 3, 3, 1);
INSERT INTO `a_bind_role_rule` VALUES (74, 3, 10, 1);
INSERT INTO `a_bind_role_rule` VALUES (75, 3, 11, 1);
INSERT INTO `a_bind_role_rule` VALUES (76, 3, 12, 1);
INSERT INTO `a_bind_role_rule` VALUES (77, 3, 24, 1);
INSERT INTO `a_bind_role_rule` VALUES (78, 3, 25, 1);
INSERT INTO `a_bind_role_rule` VALUES (79, 3, 31, 0);
INSERT INTO `a_bind_role_rule` VALUES (80, 3, 32, 0);
INSERT INTO `a_bind_role_rule` VALUES (81, 8, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (82, 8, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (83, 8, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (84, 8, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (85, 8, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (86, 10, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (87, 10, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (88, 10, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (89, 10, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (90, 10, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (91, 11, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (92, 11, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (93, 11, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (94, 11, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (95, 11, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (96, 12, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (97, 12, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (98, 12, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (99, 12, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (100, 12, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (101, 13, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (102, 13, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (103, 13, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (104, 13, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (105, 13, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (106, 3, 34, 1);
INSERT INTO `a_bind_role_rule` VALUES (107, 3, 35, 0);
INSERT INTO `a_bind_role_rule` VALUES (108, 3, 36, 1);
INSERT INTO `a_bind_role_rule` VALUES (109, 3, 35, 1);
INSERT INTO `a_bind_role_rule` VALUES (110, 3, 59, 1);
INSERT INTO `a_bind_role_rule` VALUES (111, 3, 60, 1);
INSERT INTO `a_bind_role_rule` VALUES (112, 3, 61, 1);
INSERT INTO `a_bind_role_rule` VALUES (113, 3, 62, 1);
INSERT INTO `a_bind_role_rule` VALUES (114, 3, 63, 1);
INSERT INTO `a_bind_role_rule` VALUES (115, 8, 42, 1);
INSERT INTO `a_bind_role_rule` VALUES (116, 8, 43, 1);
INSERT INTO `a_bind_role_rule` VALUES (117, 8, 3, 1);
INSERT INTO `a_bind_role_rule` VALUES (118, 8, 5, 1);
INSERT INTO `a_bind_role_rule` VALUES (119, 8, 37, 1);
INSERT INTO `a_bind_role_rule` VALUES (120, 8, 16, 0);
INSERT INTO `a_bind_role_rule` VALUES (121, 5, 1, 1);
INSERT INTO `a_bind_role_rule` VALUES (122, 5, 22, 1);
INSERT INTO `a_bind_role_rule` VALUES (123, 5, 33, 1);
INSERT INTO `a_bind_role_rule` VALUES (124, 5, 20, 1);
INSERT INTO `a_bind_role_rule` VALUES (125, 5, 42, 1);
INSERT INTO `a_bind_role_rule` VALUES (126, 5, 43, 1);
INSERT INTO `a_bind_role_rule` VALUES (127, 5, 2, 1);
INSERT INTO `a_bind_role_rule` VALUES (128, 3, 90, 1);
INSERT INTO `a_bind_role_rule` VALUES (129, 3, 95, 1);
INSERT INTO `a_bind_role_rule` VALUES (130, 3, 94, 1);
INSERT INTO `a_bind_role_rule` VALUES (131, 3, 93, 1);
INSERT INTO `a_bind_role_rule` VALUES (132, 3, 92, 1);
INSERT INTO `a_bind_role_rule` VALUES (133, 3, 91, 1);
INSERT INTO `a_bind_role_rule` VALUES (134, 3, 71, 1);
INSERT INTO `a_bind_role_rule` VALUES (135, 2, 34, 1);
INSERT INTO `a_bind_role_rule` VALUES (136, 2, 35, 1);
INSERT INTO `a_bind_role_rule` VALUES (137, 3, 96, 1);
INSERT INTO `a_bind_role_rule` VALUES (138, 3, 99, 1);
INSERT INTO `a_bind_role_rule` VALUES (139, 3, 98, 1);
INSERT INTO `a_bind_role_rule` VALUES (140, 3, 97, 1);
INSERT INTO `a_bind_role_rule` VALUES (141, 3, 100, 1);
INSERT INTO `a_bind_role_rule` VALUES (142, 3, 102, 1);
INSERT INTO `a_bind_role_rule` VALUES (143, 3, 101, 1);
INSERT INTO `a_bind_role_rule` VALUES (144, 3, 103, 1);
INSERT INTO `a_bind_role_rule` VALUES (145, 3, 105, 1);
INSERT INTO `a_bind_role_rule` VALUES (146, 3, 104, 1);

-- ----------------------------
-- Table structure for a_curdmaker_record
-- ----------------------------
DROP TABLE IF EXISTS `a_curdmaker_record`;
CREATE TABLE `a_curdmaker_record`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `formdata` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `options` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `file_list` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `table` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `rule_list` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `cancel_info` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `status` tinyint(3) NULL DEFAULT NULL COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'CURD生成记录表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_curdmaker_record
-- ----------------------------
INSERT INTO `a_curdmaker_record` VALUES (1, 1, '图片管理', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":6,\"controller\":\"ImageManage\"},\"Controller\":{\"name\":\"图片\",\"nameAll\":\"图片管理\",\"controller\":\"ImageManage\",\"extendController\":\"admin\",\"model\":\"ImageManage\",\"modelVariable\":\"M\",\"view\":\"List\"},\"Model\":{\"model\":\"ImageManage\",\"extendModel\":\"Model\",\"table\":\"image_manage\"},\"View\":{\"dirName\":\"imageManage\",\"files\":{\"List\":{\"name\":\"imageManageList\"}}},\"Public\":{\"date\":\"2022\\/01\\/12\",\"time\":\"10:47:59\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"saveInfo\":{\"name\":\"保存{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},Model\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"saveInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/saveInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/ImageManage.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/09\\r\\n * Time: 17:30:27\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\resume as resumeM;\\r\\n\\r\\n\\/**\\r\\n * 简历管理\\r\\n * Class resume\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass resume extends admin\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->M=new resumeM();\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 简历管理 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取简历列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getList()\\r\\n    {\\r\\n        $pagination=input(\'pagination\\/a\',[]);\\r\\n        $search=input(\'search\\/a\',[]);\\r\\n        $data=$this->M->getList($search,$pagination,false);\\r\\n        return successJson(\'\', $data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 保存简历信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function saveInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $data=input();\\r\\n        if ($id==0){\\r\\n            \\/\\/ 新增\\r\\n            $data[\'site_id\']=$this->base[\'user\'][\'site_id\'];\\r\\n            $data[\'status\']=1;\\r\\n            $new_id=$this->M->insertGetId($data);\\r\\n            if ($new_id){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            \\/\\/ 更新\\r\\n            unset($data[\'create_time\']);\\r\\n            $r=$this->M::where(\'id\',$id)->find()->save($data);\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }\\r\\n\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 删除简历信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $where[\'id\']=$id;\\r\\n        if ($id>0){\\r\\n            $r=$this->M::where($where)->find()->delete();\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            return errorJson(\'参数错误\');\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/ImageManage.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/12\\r\\n * Time: 10:47:59\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\Model;\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass ImageManage extends Model\\r\\n{\\r\\n    protected $name = \'image_manage\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    protected $globalScope = [\'SiteId\'];\\r\\n    use SoftDelete;\\r\\n    protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        \\/\\/TODO:初始化内容\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n    \\r\\n    public function scopeSiteId($query)\\r\\n    {\\r\\n        if ($GLOBALS[\'base\'][\'site\'][\'id\']!=1){\\r\\n            $query->where(\'site_id\',$GLOBALS[\'base\'][\'site\'][\'id\']);\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n    \\r\\n    public function siteInfo()\\r\\n    {\\r\\n        return $this->belongsTo(Site::class,\'site_id\',\'id\');\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n    \\r\\n    \\/********** 获取列表 **********\\/\\r\\n\\r\\n    public function getList($search=[],$pagination=[],$returnTree=false)\\r\\n    {\\r\\n        \\/\\/ 分页初始化\\r\\n        $page=0;\\r\\n        $limit=10;\\r\\n        if (is_array($pagination)){\\r\\n            if (isset($pagination[\'page\']) && $pagination[\'page\']>0){\\r\\n                $page=$pagination[\'page\'];\\r\\n                if (isset($pagination[\'limit\']) && $pagination[\'limit\']>0){\\r\\n                    $limit=$pagination[\'limit\'];\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 搜索条件初始化\\r\\n        $where=[];\\r\\n        if ($returnTree==true){\\r\\n            $where[]=[\'a.pid\',\'=\',0];\\r\\n        }\\r\\n        if (is_array($search) && count($search)>0){\\r\\n            if (isset($search[\'keyword\']) && $search[\'keyword\']!=\'\'){\\r\\n                $where[]=[\'a.name\',\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n            }\\r\\n            if (isset($search[\'date\']) && $search[\'date\']!=\'\'){\\r\\n                $where[]=[\'a.create_time\',\'between\',[strtotime($search[\'date\'][0]),strtotime($search[\'date\'][1])+86400]];\\r\\n            }\\r\\n            if (isset($search[\'status\']) && $search[\'status\']!==\'\'){\\r\\n                $where[]=[\'a.status\',\'=\',$search[\'status\']];\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 查询数据\\r\\n        if ($page>0){\\r\\n            $list=$this->alias(\'a\')->where($where)->page($page,$limit)->order(\'a.sort\')->select();\\r\\n        }else{\\r\\n            $list=$this->alias(\'a\')->where($where)->order(\'a.sort\')->select();\\r\\n        }\\r\\n        $count=$this->alias(\'a\')->where($where)->count();\\r\\n\\r\\n        \\/\\/ 处理数据\\r\\n        if (count($list)>0){\\r\\n            $list=$this->dealList($list);\\r\\n\\r\\n            \\/\\/ 树形列表\\r\\n            if ($returnTree==true){\\r\\n                foreach ($list as &$child ){\\r\\n                    $child[\'children\']=$this->getChildren($child[\'id\']);\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n        \\r\\n\\r\\n        \\/\\/ 返回数据\\r\\n        $data[\'rows\']=$list;\\r\\n        $data[\'total\']=$count;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function getChildren($pid)\\r\\n    {\\r\\n        $children=$this->where(\'pid\',$pid)->order(\'sort\')->select();\\r\\n        $children=$this->dealList($children);\\r\\n        foreach ($children as &$child) {\\r\\n            $child[\'children\'] = $this->getChildren($child[\'id\']);\\r\\n        }\\r\\n        return $children;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function dealList($list)\\r\\n    {\\r\\n        if (count($list)>0){\\r\\n            foreach ($list as &$child ){\\r\\n                \\/\\/ $this->siteInfo;\\r\\n            }\\r\\n        }\\r\\n        return $list;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 批量操作 **********\\/\\r\\n\\r\\n    \\/\\/ 不启用、禁用\\r\\n    public function batchDisable($ids)\\r\\n    {\\r\\n        \\/\\/ 更新status=0\\r\\n    }\\r\\n\\r\\n    \\/\\/ 软删除\\r\\n    public function batchDelete($ids)\\r\\n    {\\r\\n        \\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\r\\n}\"},{\"path\":\".\\/admin\\/views\\/imageManage\\/imageManageList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>图片管理<\\/title>\\r\\n    <script src=\\\"\\/static\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>图片列表<\\/span>\\r\\n                <span style=\\\"float: right;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.date\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain @click=\\\"outputXlsx\\\">导出<\\/el-button>\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        max-height=\\\"700\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"100\\\"><\\/el-table-column>\\r\\n\\r\\n                    <!--                    <el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip>-->\\r\\n                    <!--                        <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--                            <img v-if=\\\"scope.row.picInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.picInfo.img_thumb_path\\\" style=\\\"width:100px;height: 100px;border-radius: 4px;\\\">-->\\r\\n                    <!--                        <\\/template>-->\\r\\n                    <!--                    <\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">启用<\\/span>\\r\\n                            <span v-else>停用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--                        <el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--                            <el-upload-->\\r\\n                        <!--                                    class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--                                    ref=\\\"uploadimg\\\"-->\\r\\n                        <!--                                    :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--                                    :multiple=\\\"false\\\"-->\\r\\n                        <!--                                    :headers=\\\"{token: token}\\\"-->\\r\\n                        <!--                                    :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--                                    accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--                                    :show-file-list=\\\"false\\\"-->\\r\\n                        <!--                                    :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--                                    :on-success=\\\"uploadSuccess\\\">-->\\r\\n                        <!--                                <img v-if=\\\"logoUrl\\\" :src=\\\"logoUrl\\\" class=\\\"avatar\\\">-->\\r\\n                        <!--                                <i v-else class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--                            <\\/el-upload>-->\\r\\n                        <!--                        <\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        \\\"data\\\": {\\r\\n            actNameList: localStorage.getItem(\'actNames\').split(\',\'),\\r\\n            loading: {\\r\\n                table: true,\\r\\n                form: false\\r\\n            },\\r\\n            logoUrl: \'\',\\r\\n            tableData: [],\\r\\n            pagination: {\\r\\n                total: 0,\\r\\n                currentPage: 1,\\r\\n                pageSize: 10\\r\\n            },\\r\\n            search:{\\r\\n\\r\\n            },\\r\\n            form: {\\r\\n                id: 0,\\r\\n                name: \'\'\\r\\n            },\\r\\n            rules: {\\r\\n                name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n            },\\r\\n            dialog: {\\r\\n                title:\'\',\\r\\n                dialogFormVisible: false,\\r\\n                formLabelWidth: \'80px\'\\r\\n            },\\r\\n            mode: \'\',\\r\\n            api: {\\r\\n                getList: \'admin\\/ImageManage\\/getList\',\\r\\n                saveInfo: \'admin\\/ImageManage\\/saveInfo\',\\r\\n                deleteInfo: \\\"admin\\/ImageManage\\/deleteInfo\\\",\\r\\n            },\\r\\n            token: getToken(),\\r\\n            config: config,\\r\\n            uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n        },\\r\\n        mounted: function(){\\r\\n            this.getList();\\r\\n        },\\r\\n        methods:{\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    logoUrl: \'\'\\r\\n                };\\r\\n            },\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    const header = [\\\"id\\\", \\\"name\\\",\\\"status\\\",\\\"create_time\\\"];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    const headerStr=[\\\"id\\\",\\\"名称\\\",\\\"状态\\\",\\\"创建时间\\\"];\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    for (let i in rows) {\\r\\n                        if (rows[i].status==0){\\r\\n                            rows[i].status=\'未启用\';\\r\\n                        }else{\\r\\n                            rows[i].status=\'已启用\';\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'edit\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                this.logoUrl=config.domain+this.form.picInfo.img_thumb_path;\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.api.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildRule: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.api.saveInfo,that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_image_manage\",\"sql\":\"CREATE TABLE `a_image_manage`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'图片表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"44\",\"45\",\"46\",\"47\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":6,\"controller\":\"ImageManage\",\"name\":\"图片管理\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/ImageManage\\/imageManageList.html\",\"status\":1,\"create_time\":1641955679},[{\"name\":\"获取图片列表\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1641955679},{\"name\":\"保存图片信息\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"saveInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1641955679},{\"name\":\"删除图片信息\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1641955679}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/ImageManage.php\",\"..\\/app\\/admin\\/model\\/ImageManage.php\",\".\\/admin\\/views\\/imageManage\\/imageManageList.html\"],\"rule\":[\"44\",\"45\",\"46\",\"47\"]}', 1, 1641955679);
INSERT INTO `a_curdmaker_record` VALUES (2, 1, '图片管理', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":6,\"controller\":\"ImageManage\"},\"Controller\":{\"name\":\"图片\",\"nameAll\":\"图片管理\",\"controller\":\"ImageManage\",\"extendController\":\"admin\",\"model\":\"ImageManage\",\"modelVariable\":\"M\",\"view\":\"List\"},\"Model\":{\"model\":\"ImageManage\",\"extendModel\":\"Model\",\"table\":\"image_manage\"},\"View\":{\"dirName\":\"imageManage\",\"files\":{\"List\":{\"name\":\"imageManageList\"}}},\"Public\":{\"date\":\"2022\\/01\\/12\",\"time\":\"10:53:14\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"saveInfo\":{\"name\":\"保存{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},Model\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"saveInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/saveInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/ImageManage.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/12\\r\\n * Time: 10:53:14\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\ImageManage as ImageManageM;\\r\\n\\r\\n\\/**\\r\\n * 图片管理\\r\\n * Class ImageManage\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass ImageManage extends admin\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->M=new ImageManageM();\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 图片管理 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取图片列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getList()\\r\\n    {\\r\\n        $pagination=input(\'pagination\\/a\',[]);\\r\\n        $search=input(\'search\\/a\',[]);\\r\\n        $data=$this->M->getTree($search,$pagination);\\r\\n        return successJson(\'\', $data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 保存图片信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function saveInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $data=input();\\r\\n        if ($id==0){\\r\\n            \\/\\/ 新增\\r\\n            $data[\'site_id\']=$this->base[\'user\'][\'site_id\'];\\r\\n            $data[\'status\']=1;\\r\\n            $new_id=$this->M->insertGetId($data);\\r\\n            if ($new_id){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            \\/\\/ 更新\\r\\n            unset($data[\'create_time\']);\\r\\n            $r=$this->M::where(\'id\',$id)->find()->save($data);\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }\\r\\n\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 删除图片信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $where[\'id\']=$id;\\r\\n        if ($id>0){\\r\\n            $r=$this->M::where($where)->find()->delete();\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            return errorJson(\'参数错误\');\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/ImageManage.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/12\\r\\n * Time: 10:53:14\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\Model;\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass ImageManage extends Model\\r\\n{\\r\\n    protected $name = \'image_manage\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    protected $globalScope = [\'SiteId\'];\\r\\n    use SoftDelete;\\r\\n    protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        \\/\\/TODO:初始化内容\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n    \\r\\n    public function scopeSiteId($query)\\r\\n    {\\r\\n        if ($GLOBALS[\'base\'][\'site\'][\'id\']!=1){\\r\\n            $query->where(\'site_id\',$GLOBALS[\'base\'][\'site\'][\'id\']);\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n    \\r\\n    public function siteInfo()\\r\\n    {\\r\\n        return $this->belongsTo(Site::class,\'site_id\',\'id\');\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n    \\r\\n    \\/********** 获取列表 **********\\/\\r\\n\\r\\n    public function getList($search=[],$pagination=[],$returnTree=false)\\r\\n    {\\r\\n        \\/\\/ 分页初始化\\r\\n        $page=0;\\r\\n        $limit=10;\\r\\n        if (is_array($pagination)){\\r\\n            if (isset($pagination[\'page\']) && $pagination[\'page\']>0){\\r\\n                $page=$pagination[\'page\'];\\r\\n                if (isset($pagination[\'limit\']) && $pagination[\'limit\']>0){\\r\\n                    $limit=$pagination[\'limit\'];\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 搜索条件初始化\\r\\n        $where=[];\\r\\n        if ($returnTree==true){\\r\\n            $where[]=[\'a.pid\',\'=\',0];\\r\\n        }\\r\\n        if (is_array($search) && count($search)>0){\\r\\n            if (isset($search[\'keyword\']) && $search[\'keyword\']!=\'\'){\\r\\n                $where[]=[\'a.name\',\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n            }\\r\\n            if (isset($search[\'date\']) && $search[\'date\']!=\'\'){\\r\\n                $where[]=[\'a.create_time\',\'between\',[strtotime($search[\'date\'][0]),strtotime($search[\'date\'][1])+86400]];\\r\\n            }\\r\\n            if (isset($search[\'status\']) && $search[\'status\']!==\'\'){\\r\\n                $where[]=[\'a.status\',\'=\',$search[\'status\']];\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 查询数据\\r\\n        if ($page>0){\\r\\n            $list=$this->alias(\'a\')->where($where)->page($page,$limit)->order(\'a.sort\')->select();\\r\\n        }else{\\r\\n            $list=$this->alias(\'a\')->where($where)->order(\'a.sort\')->select();\\r\\n        }\\r\\n        $count=$this->alias(\'a\')->where($where)->count();\\r\\n\\r\\n        \\/\\/ 处理数据\\r\\n        if (count($list)>0){\\r\\n            $list=$this->dealList($list);\\r\\n\\r\\n            \\/\\/ 树形列表\\r\\n            if ($returnTree==true){\\r\\n                foreach ($list as &$child ){\\r\\n                    $child[\'children\']=$this->getChildren($child[\'id\']);\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n        \\r\\n\\r\\n        \\/\\/ 返回数据\\r\\n        $data[\'rows\']=$list;\\r\\n        $data[\'total\']=$count;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function getChildren($pid)\\r\\n    {\\r\\n        $children=$this->where(\'pid\',$pid)->order(\'sort\')->select();\\r\\n        $children=$this->dealList($children);\\r\\n        foreach ($children as &$child) {\\r\\n            $child[\'children\'] = $this->getChildren($child[\'id\']);\\r\\n        }\\r\\n        return $children;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function dealList($list)\\r\\n    {\\r\\n        if (count($list)>0){\\r\\n            foreach ($list as &$child ){\\r\\n                \\/\\/ $this->siteInfo;\\r\\n            }\\r\\n        }\\r\\n        return $list;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 批量操作 **********\\/\\r\\n\\r\\n    \\/\\/ 不启用、禁用\\r\\n    public function batchDisable($ids)\\r\\n    {\\r\\n        \\/\\/ 更新status=0\\r\\n    }\\r\\n\\r\\n    \\/\\/ 软删除\\r\\n    public function batchDelete($ids)\\r\\n    {\\r\\n        \\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\r\\n}\"},{\"path\":\".\\/admin\\/views\\/imageManage\\/imageManageList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>图片管理<\\/title>\\r\\n    <script src=\\\"\\/static\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>图片列表<\\/span>\\r\\n                <span style=\\\"float: right;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.date\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain @click=\\\"outputXlsx\\\">导出<\\/el-button>\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        max-height=\\\"700\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"100\\\"><\\/el-table-column>\\r\\n\\r\\n                    <!--                    <el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip>-->\\r\\n                    <!--                        <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--                            <img v-if=\\\"scope.row.picInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.picInfo.img_thumb_path\\\" style=\\\"width:100px;height: 100px;border-radius: 4px;\\\">-->\\r\\n                    <!--                        <\\/template>-->\\r\\n                    <!--                    <\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">启用<\\/span>\\r\\n                            <span v-else>停用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--                        <el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--                            <el-upload-->\\r\\n                        <!--                                    class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--                                    ref=\\\"uploadimg\\\"-->\\r\\n                        <!--                                    :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--                                    :multiple=\\\"false\\\"-->\\r\\n                        <!--                                    :headers=\\\"{token: token}\\\"-->\\r\\n                        <!--                                    :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--                                    accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--                                    :show-file-list=\\\"false\\\"-->\\r\\n                        <!--                                    :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--                                    :on-success=\\\"uploadSuccess\\\">-->\\r\\n                        <!--                                <img v-if=\\\"logoUrl\\\" :src=\\\"logoUrl\\\" class=\\\"avatar\\\">-->\\r\\n                        <!--                                <i v-else class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--                            <\\/el-upload>-->\\r\\n                        <!--                        <\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        \\\"data\\\": {\\r\\n            actNameList: localStorage.getItem(\'actNames\').split(\',\'),\\r\\n            loading: {\\r\\n                table: true,\\r\\n                form: false\\r\\n            },\\r\\n            logoUrl: \'\',\\r\\n            tableData: [],\\r\\n            pagination: {\\r\\n                total: 0,\\r\\n                currentPage: 1,\\r\\n                pageSize: 10\\r\\n            },\\r\\n            search:{\\r\\n\\r\\n            },\\r\\n            form: {\\r\\n                id: 0,\\r\\n                name: \'\'\\r\\n            },\\r\\n            rules: {\\r\\n                name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n            },\\r\\n            dialog: {\\r\\n                title:\'\',\\r\\n                dialogFormVisible: false,\\r\\n                formLabelWidth: \'80px\'\\r\\n            },\\r\\n            mode: \'\',\\r\\n            api: {\\r\\n                getList: \'admin\\/ImageManage\\/getList\',\\r\\n                saveInfo: \'admin\\/ImageManage\\/saveInfo\',\\r\\n                deleteInfo: \\\"admin\\/ImageManage\\/deleteInfo\\\",\\r\\n            },\\r\\n            token: getToken(),\\r\\n            config: config,\\r\\n            uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n        },\\r\\n        mounted: function(){\\r\\n            this.getList();\\r\\n        },\\r\\n        methods:{\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    logoUrl: \'\'\\r\\n                };\\r\\n            },\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    const header = [\\\"id\\\", \\\"name\\\",\\\"status\\\",\\\"create_time\\\"];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    const headerStr=[\\\"id\\\",\\\"名称\\\",\\\"状态\\\",\\\"创建时间\\\"];\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    for (let i in rows) {\\r\\n                        if (rows[i].status==0){\\r\\n                            rows[i].status=\'未启用\';\\r\\n                        }else{\\r\\n                            rows[i].status=\'已启用\';\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'edit\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                this.logoUrl=config.domain+this.form.picInfo.img_thumb_path;\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.api.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildRule: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.api.saveInfo,that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_image_manage\",\"sql\":\"CREATE TABLE `a_image_manage`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'图片表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"44\",\"45\",\"46\",\"47\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":6,\"controller\":\"ImageManage\",\"name\":\"图片管理\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/ImageManage\\/imageManageList.html\",\"status\":1,\"create_time\":1641955994},[{\"name\":\"获取图片列表\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1641955994},{\"name\":\"保存图片信息\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"saveInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1641955994},{\"name\":\"删除图片信息\",\"module\":\"admin\",\"controller\":\"ImageManage\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1641955994}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/ImageManage.php\",\"..\\/app\\/admin\\/model\\/ImageManage.php\",\".\\/admin\\/views\\/imageManage\\/imageManageList.html\"],\"rule\":[\"44\",\"45\",\"46\",\"47\"]}', 1, 1641955994);
INSERT INTO `a_curdmaker_record` VALUES (3, 1, '上传配置', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":7,\"controller\":\"UploadFileConfig\"},\"Controller\":{\"name\":\"上传配置\",\"nameAll\":\"上传配置\",\"controller\":\"UploadFileConfig\",\"extendController\":\"AdminBaseController\",\"model\":\"UploadFileConfig\",\"modelVariable\":\"M\",\"view\":\"List\"},\"Model\":{\"model\":\"UploadFileConfig\",\"extendModel\":\"Model\",\"table\":\"upload_file_config\"},\"View\":{\"dirName\":\"uploadFileConfig\",\"files\":{\"List\":{\"name\":\"uploadFileConfigList\"}}},\"Public\":{\"date\":\"2022\\/01\\/25\",\"time\":\"17:33:48\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"saveInfo\":{\"name\":\"保存{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},Model\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"saveInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/saveInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/UploadFileConfig.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/25\\r\\n * Time: 17:33:48\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\UploadFileConfig as UploadFileConfigM;\\r\\n\\r\\n\\/**\\r\\n * 上传配置\\r\\n * Class UploadFileConfig\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass UploadFileConfig extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->M=new UploadFileConfigM();\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 上传配置 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取上传配置信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\');\\r\\n        $data=$this->M->getOne($id);\\r\\n        return successJson($data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 获取上传配置列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getList()\\r\\n    {\\r\\n        $pagination=input(\'pagination\\/a\',[]);\\r\\n        $search=input(\'search\\/a\',[]);\\r\\n        $data=$this->M->getList($search,$pagination,false);\\r\\n        return successJson($data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 保存上传配置信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function saveInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $data=input();\\r\\n        if ($id==0){\\r\\n            \\/\\/ 新增\\r\\n            $data[\'uid\']=$this->base[\'user\'][\'id\'];\\r\\n            $data[\'site_id\']=$this->base[\'user\'][\'site_id\'];\\r\\n            $data[\'status\']=1;\\r\\n            $data[\'create_time\']=time();\\r\\n            \\/\\/ $new_id=$this->M->insertGetId($data);\\r\\n            $r=$this->M->save($data);\\r\\n            if ($r && $this->M->id){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            \\/\\/ 更新\\r\\n            unset($data[\'create_time\']);\\r\\n            $r=$this->M::where(\'id\',$id)->find()->save($data);\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }\\r\\n\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 删除上传配置信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $where[\'id\']=$id;\\r\\n        if ($id>0){\\r\\n            $r=$this->M::where($where)->find()->delete();\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            return errorJson(\'参数错误\');\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/UploadFileConfig.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/01\\/25\\r\\n * Time: 17:33:48\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\Model;\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass UploadFileConfig extends Model\\r\\n{\\r\\n    protected $name = \'upload_file_config\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    protected $globalScope = [\'SiteId\'];\\r\\n    use SoftDelete;\\r\\n    protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        \\/\\/TODO:初始化内容\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n    \\r\\n    public function scopeSiteId($query)\\r\\n    {\\r\\n        if ($GLOBALS[\'base\'][\'site\'][\'id\']!=1){\\r\\n            $query->where(\'site_id\',$GLOBALS[\'base\'][\'site\'][\'id\']);\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n    \\r\\n    public function siteInfo()\\r\\n    {\\r\\n        return $this->belongsTo(Site::class,\'site_id\',\'id\');\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n    \\r\\n    \\/********** 获取列表 **********\\/\\r\\n\\r\\n    public function getList($search=[],$pagination=[],$returnTree=false)\\r\\n    {\\r\\n        \\/\\/ 分页初始化\\r\\n        $page=0;\\r\\n        $limit=10;\\r\\n        if (is_array($pagination)){\\r\\n            if (isset($pagination[\'page\']) && $pagination[\'page\']>0){\\r\\n                $page=$pagination[\'page\'];\\r\\n                if (isset($pagination[\'limit\']) && $pagination[\'limit\']>0){\\r\\n                    $limit=$pagination[\'limit\'];\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 搜索条件初始化\\r\\n        $where=[];\\r\\n        if ($returnTree==true){\\r\\n            $where[]=[\'a.pid\',\'=\',0];\\r\\n        }\\r\\n        if (is_array($search) && count($search)>0){\\r\\n            if (isset($search[\'keyword\']) && $search[\'keyword\']!=\'\'){\\r\\n                $where[]=[\'a.name\',\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n            }\\r\\n            if (isset($search[\'date\']) && $search[\'date\']!=\'\'){\\r\\n                $where[]=[\'a.create_time\',\'between\',[strtotime($search[\'date\'][0]),strtotime($search[\'date\'][1])+86400]];\\r\\n            }\\r\\n            if (isset($search[\'status\']) && $search[\'status\']!==\'\'){\\r\\n                $where[]=[\'a.status\',\'=\',$search[\'status\']];\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 查询数据\\r\\n        if ($page>0){\\r\\n            $list=$this->alias(\'a\')->where($where)->page($page,$limit)->order(\'a.sort\')->select();\\r\\n        }else{\\r\\n            $list=$this->alias(\'a\')->where($where)->order(\'a.sort\')->select();\\r\\n        }\\r\\n        $count=$this->alias(\'a\')->where($where)->count();\\r\\n\\r\\n        \\/\\/ 处理数据\\r\\n        if (count($list)>0){\\r\\n            $list=$this->dealList($list);\\r\\n\\r\\n            \\/\\/ 树形列表\\r\\n            if ($returnTree==true){\\r\\n                foreach ($list as &$child ){\\r\\n                    $child[\'children\']=$this->getChildren($child[\'id\']);\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n        \\r\\n\\r\\n        \\/\\/ 返回数据\\r\\n        $data[\'rows\']=$list;\\r\\n        $data[\'total\']=$count;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function getChildren($pid)\\r\\n    {\\r\\n        $children=$this->where(\'pid\',$pid)->order(\'sort\')->select();\\r\\n        $children=$this->dealList($children);\\r\\n        foreach ($children as &$child) {\\r\\n            $child[\'children\'] = $this->getChildren($child[\'id\']);\\r\\n        }\\r\\n        return $children;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 获取单条 **********\\/\\r\\n    public function getOne($whereOrId)\\r\\n    {\\r\\n        if (is_numeric($whereOrId)){\\r\\n            $where=[\'id\',\'=\',$whereOrId];\\r\\n        }\\r\\n        $data=$this->where($where)->find();\\r\\n        $data=$this->dealOne($data);\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 处理单条数据 **********\\/\\r\\n    public function dealList($list)\\r\\n    {\\r\\n        if (count($list)>0){\\r\\n            foreach ($list as &$child ){\\r\\n                $child=$this->dealOne($child);\\r\\n            }\\r\\n        }\\r\\n        return $list;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function dealOne($data)\\r\\n    {\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\/********** 批量操作 **********\\/\\r\\n\\r\\n    \\/\\/ 不启用、禁用\\r\\n    public function batchDisable($ids)\\r\\n    {\\r\\n        \\/\\/ 更新status=0\\r\\n    }\\r\\n\\r\\n    \\/\\/ 软删除\\r\\n    public function batchDelete($ids)\\r\\n    {\\r\\n        \\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\r\\n}\"},{\"path\":\".\\/admin\\/views\\/uploadFileConfig\\/uploadFileConfigList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>上传配置<\\/title>\\r\\n    <script src=\\\"\\/static\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>上传配置列表<\\/span>\\r\\n                <span style=\\\"float: right;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.date\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain @click=\\\"outputXlsx\\\">导出<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        max-height=\\\"700\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"100\\\"><\\/el-table-column>\\r\\n\\r\\n                    <!--                    <el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip>-->\\r\\n                    <!--                        <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--                            <img v-if=\\\"scope.row.img\\\" :src=\\\"config.apiBaseUrl+scope.row.img.img_thumb_path\\\" style=\\\"width:100px;border-radius: 4px;\\\">-->\\r\\n                    <!--                        <\\/template>-->\\r\\n                    <!--                    <\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n<!--                        <el-form-item label=\\\"封面\\\">-->\\r\\n<!--                            <el-upload-->\\r\\n<!--                                    class=\\\"uploader uploader_image\\\"-->\\r\\n<!--                                    ref=\\\"uploadimg\\\"-->\\r\\n<!--                                    list-type=\\\"picture-card\\\"-->\\r\\n<!--                                    :action=\\\"uploadUrl\\\"-->\\r\\n<!--                                    :multiple=\\\"false\\\"-->\\r\\n<!--                                    :headers=\\\"{token: token}\\\"-->\\r\\n<!--                                    :data=\\\"{cid: 2}\\\"-->\\r\\n<!--                                    :limit=\\\"1\\\"-->\\r\\n<!--                                    accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n<!--                                    :before-upload=\\\"uploadBefore\\\"-->\\r\\n<!--                                    :on-success=\\\"uploadSuccess\\\"-->\\r\\n<!--                                    :on-remove=\\\"uploadRemove\\\">-->\\r\\n<!--                                <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n<!--                            <\\/el-upload>-->\\r\\n<!--                        <\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        \\\"data\\\": {\\r\\n            actNameList: localStorage.getItem(\'actNames\').split(\',\'),\\r\\n            loading: {\\r\\n                table: true,\\r\\n                form: false\\r\\n            },\\r\\n            logoUrl: \'\',\\r\\n            tableData: [],\\r\\n            pagination: {\\r\\n                total: 0,\\r\\n                currentPage: 1,\\r\\n                pageSize: 10\\r\\n            },\\r\\n            search:{\\r\\n\\r\\n            },\\r\\n            form: {\\r\\n                id: 0,\\r\\n                name: \'\'\\r\\n            },\\r\\n            rules: {\\r\\n                name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n            },\\r\\n            dialog: {\\r\\n                title:\'\',\\r\\n                dialogFormVisible: false,\\r\\n                formLabelWidth: \'80px\'\\r\\n            },\\r\\n            mode: \'\',\\r\\n            api: {\\r\\n                getList: \'admin\\/UploadFileConfig\\/getList\',\\r\\n                saveInfo: \'admin\\/UploadFileConfig\\/saveInfo\',\\r\\n                deleteInfo: \\\"admin\\/UploadFileConfig\\/deleteInfo\\\",\\r\\n            },\\r\\n            token: getToken(),\\r\\n            config: config,\\r\\n            uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n            fileList:[]\\r\\n        },\\r\\n        mounted: function(){\\r\\n            this.getList();\\r\\n        },\\r\\n        methods:{\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    logoUrl: \'\'\\r\\n                };\\r\\n                this.fileList=[];\\r\\n            },\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\')\\r\\n                }\\r\\n            },\\r\\n            uploadRemove: function(file){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    const header = [\\\"id\\\", \\\"name\\\",\\\"status\\\",\\\"create_time\\\"];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    const headerStr=[\\\"id\\\",\\\"名称\\\",\\\"状态\\\",\\\"创建时间\\\"];\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    for (let i in rows) {\\r\\n                        if (rows[i].status==0){\\r\\n                            rows[i].status=\'未启用\';\\r\\n                        }else{\\r\\n                            rows[i].status=\'已启用\';\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'edit\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                this.logoUrl=config.domain+this.form.picInfo.img_thumb_path;\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.api.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildRule: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.api.saveInfo,that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_upload_file_config\",\"sql\":\"CREATE TABLE `a_upload_file_config`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'上传配置表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"49\",\"50\",\"51\",\"52\",\"53\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":7,\"controller\":\"UploadFileConfig\",\"name\":\"上传配置\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/uploadFileConfig\\/uploadFileConfigList.html\",\"status\":1,\"create_time\":1643103228},[{\"name\":\"获取上传配置列表\",\"module\":\"admin\",\"controller\":\"UploadFileConfig\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1643103228},{\"name\":\"保存上传配置信息\",\"module\":\"admin\",\"controller\":\"UploadFileConfig\",\"act_name\":\"\",\"action\":\"saveInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1643103228},{\"name\":\"删除上传配置信息\",\"module\":\"admin\",\"controller\":\"UploadFileConfig\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1643103228},{\"name\":\"获取上传配置信息\",\"module\":\"admin\",\"controller\":\"UploadFileConfig\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1643103228}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/UploadFileConfig.php\",\"..\\/app\\/admin\\/model\\/UploadFileConfig.php\",\".\\/admin\\/views\\/uploadFileConfig\\/uploadFileConfigList.html\"],\"rule\":[\"49\",\"50\",\"51\",\"52\",\"53\"]}', 1, 1643103228);
INSERT INTO `a_curdmaker_record` VALUES (4, 1, '站点管理', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":8,\"controller\":\"Sites\"},\"Controller\":{\"name\":\"站点\",\"nameAll\":\"站点管理\",\"controller\":\"Sites\",\"extendController\":\"AdminBaseController\",\"model\":\"Sites\",\"modelVariable\":\"M\",\"view\":\"List\"},\"Model\":{\"model\":\"Sites\",\"extendModel\":\"Model\",\"table\":\"sites\"},\"View\":{\"dirName\":\"sites\",\"files\":{\"List\":{\"name\":\"sitesList\"}}},\"Public\":{\"date\":\"2022\\/02\\/08\",\"time\":\"14:33:46\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"saveInfo\":{\"name\":\"保存{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},Model\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"saveInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/saveInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/Sites.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/02\\/08\\r\\n * Time: 14:33:46\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\Sites as SitesM;\\r\\n\\r\\n\\/**\\r\\n * 站点管理\\r\\n * Class Sites\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass Sites extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->M=new SitesM();\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 站点管理 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取站点信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\');\\r\\n        $data=$this->M->getOne($id);\\r\\n        return successJson($data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 获取站点列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function getList()\\r\\n    {\\r\\n        $pagination=input(\'pagination\\/a\',[]);\\r\\n        $search=input(\'search\\/a\',[]);\\r\\n        $data=$this->M->getList($search,$pagination,false);\\r\\n        return successJson($data);\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 保存站点信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function saveInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $data=input();\\r\\n        if ($id==0){\\r\\n            \\/\\/ 新增\\r\\n            $data[\'uid\']=$this->base[\'user\'][\'id\'];\\r\\n            $data[\'site_id\']=$this->base[\'user\'][\'site_id\'];\\r\\n            $data[\'status\']=1;\\r\\n            $data[\'create_time\']=time();\\r\\n            \\/\\/ $new_id=$this->M->insertGetId($data);\\r\\n            $r=$this->M->save($data);\\r\\n            if ($r && $this->M->id){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            \\/\\/ 更新\\r\\n            unset($data[\'create_time\']);\\r\\n            $r=$this->M::where(\'id\',$id)->find()->save($data);\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }\\r\\n\\r\\n    }\\r\\n\\r\\n    \\/**\\r\\n     * 删除站点信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $id=input(\'id\\/d\',0);\\r\\n        $where[\'id\']=$id;\\r\\n        if ($id>0){\\r\\n            $r=$this->M::where($where)->find()->delete();\\r\\n            if ($r){\\r\\n                return successJson();\\r\\n            }else{\\r\\n                return errorJson();\\r\\n            }\\r\\n        }else{\\r\\n            return errorJson(\'参数错误\');\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/Sites.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/02\\/08\\r\\n * Time: 14:33:46\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\Model;\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass Sites extends Model\\r\\n{\\r\\n    protected $name = \'sites\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    protected $globalScope = [\'SiteId\'];\\r\\n    use SoftDelete;\\r\\n    protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        \\/\\/TODO:初始化内容\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n    \\r\\n    public function scopeSiteId($query)\\r\\n    {\\r\\n        if ($GLOBALS[\'base\'][\'site\'][\'id\']!=1){\\r\\n            $query->where(\'site_id\',$GLOBALS[\'base\'][\'site\'][\'id\']);\\r\\n        }\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n    \\r\\n    public function siteInfo()\\r\\n    {\\r\\n        return $this->belongsTo(Site::class,\'site_id\',\'id\');\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n    \\r\\n    \\/********** 获取列表 **********\\/\\r\\n\\r\\n    public function getList($search=[],$pagination=[],$returnTree=false)\\r\\n    {\\r\\n        \\/\\/ 分页初始化\\r\\n        $page=0;\\r\\n        $limit=10;\\r\\n        if (is_array($pagination)){\\r\\n            if (isset($pagination[\'page\']) && $pagination[\'page\']>0){\\r\\n                $page=$pagination[\'page\'];\\r\\n                if (isset($pagination[\'limit\']) && $pagination[\'limit\']>0){\\r\\n                    $limit=$pagination[\'limit\'];\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 搜索条件初始化\\r\\n        $where=[];\\r\\n        if ($returnTree==true){\\r\\n            $where[]=[\'a.pid\',\'=\',0];\\r\\n        }\\r\\n        if (is_array($search) && count($search)>0){\\r\\n            if (isset($search[\'keyword\']) && $search[\'keyword\']!=\'\'){\\r\\n                $where[]=[\'a.name\',\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n            }\\r\\n            if (isset($search[\'date\']) && $search[\'date\']!=\'\'){\\r\\n                $where[]=[\'a.create_time\',\'between\',[strtotime($search[\'date\'][0]),strtotime($search[\'date\'][1])+86400]];\\r\\n            }\\r\\n            if (isset($search[\'status\']) && $search[\'status\']!==\'\'){\\r\\n                $where[]=[\'a.status\',\'=\',$search[\'status\']];\\r\\n            }\\r\\n        }\\r\\n\\r\\n        \\/\\/ 查询数据\\r\\n        if ($page>0){\\r\\n            $list=$this->alias(\'a\')->where($where)->page($page,$limit)->order(\'a.sort\')->select();\\r\\n        }else{\\r\\n            $list=$this->alias(\'a\')->where($where)->order(\'a.sort\')->select();\\r\\n        }\\r\\n        $count=$this->alias(\'a\')->where($where)->count();\\r\\n\\r\\n        \\/\\/ 处理数据\\r\\n        if (count($list)>0){\\r\\n            $list=$this->dealList($list);\\r\\n\\r\\n            \\/\\/ 树形列表\\r\\n            if ($returnTree==true){\\r\\n                foreach ($list as &$child ){\\r\\n                    $child[\'children\']=$this->getChildren($child[\'id\']);\\r\\n                }\\r\\n            }\\r\\n        }\\r\\n        \\r\\n\\r\\n        \\/\\/ 返回数据\\r\\n        $data[\'rows\']=$list;\\r\\n        $data[\'total\']=$count;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function getChildren($pid)\\r\\n    {\\r\\n        $children=$this->where(\'pid\',$pid)->order(\'sort\')->select();\\r\\n        $children=$this->dealList($children);\\r\\n        foreach ($children as &$child) {\\r\\n            $child[\'children\'] = $this->getChildren($child[\'id\']);\\r\\n        }\\r\\n        return $children;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 获取单条 **********\\/\\r\\n    public function getOne($whereOrId)\\r\\n    {\\r\\n        if (is_numeric($whereOrId)){\\r\\n            $where=[\'id\',\'=\',$whereOrId];\\r\\n        }\\r\\n        $data=$this->where($where)->find();\\r\\n        $data=$this->dealOne($data);\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/********** 处理单条数据 **********\\/\\r\\n    public function dealList($list)\\r\\n    {\\r\\n        if (count($list)>0){\\r\\n            foreach ($list as &$child ){\\r\\n                $child=$this->dealOne($child);\\r\\n            }\\r\\n        }\\r\\n        return $list;\\r\\n    }\\r\\n\\r\\n\\r\\n    public function dealOne($data)\\r\\n    {\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\/********** 批量操作 **********\\/\\r\\n\\r\\n    \\/\\/ 不启用、禁用\\r\\n    public function batchDisable($ids)\\r\\n    {\\r\\n        \\/\\/ 更新status=0\\r\\n    }\\r\\n\\r\\n    \\/\\/ 软删除\\r\\n    public function batchDelete($ids)\\r\\n    {\\r\\n        \\r\\n    }\\r\\n\\r\\n\\r\\n\\r\\n    \\r\\n}\"},{\"path\":\".\\/admin\\/views\\/sites\\/sitesList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>站点管理<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>站点列表<\\/span>\\r\\n                <span style=\\\"float: right;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.date\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain @click=\\\"outputXlsx\\\">导出<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        max-height=\\\"700\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"100\\\"><\\/el-table-column>\\r\\n\\r\\n                    <!--                    <el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip>-->\\r\\n                    <!--                        <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--                            <img v-if=\\\"scope.row.img\\\" :src=\\\"config.apiBaseUrl+scope.row.img.img_thumb_path\\\" style=\\\"width:100px;border-radius: 4px;\\\">-->\\r\\n                    <!--                        <\\/template>-->\\r\\n                    <!--                    <\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n<!--                        <el-form-item label=\\\"封面\\\">-->\\r\\n<!--                            <el-upload-->\\r\\n<!--                                    ref=\\\"upload\\\"-->\\r\\n<!--                                    class=\\\"uploader uploader_image\\\"-->\\r\\n<!--                                    list-type=\\\"picture-card\\\"-->\\r\\n<!--                                    :action=\\\"uploadUrl\\\"-->\\r\\n<!--                                    :multiple=\\\"false\\\"-->\\r\\n<!--                                    :headers=\\\"uploadHeaders\\\"-->\\r\\n<!--                                    :data=\\\"{cid: 2}\\\"-->\\r\\n<!--                                    :limit=\\\"1\\\"-->\\r\\n<!--                                    accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n<!--                                    :before-upload=\\\"uploadBefore\\\"-->\\r\\n<!--                                    :on-success=\\\"uploadSuccess\\\"-->\\r\\n<!--                                    :on-remove=\\\"uploadRemove\\\">-->\\r\\n<!--                                <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n<!--                            <\\/el-upload>-->\\r\\n<!--                        <\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        \\\"data\\\": {\\r\\n            actNameList: ls.data.actNames,\\r\\n            loading: {\\r\\n                table: true,\\r\\n                form: false\\r\\n            },\\r\\n            \\/\\/ logoUrl: \'\',\\r\\n            tableData: [],\\r\\n            pagination: {\\r\\n                total: 0,\\r\\n                currentPage: 1,\\r\\n                pageSize: 10\\r\\n            },\\r\\n            search:{\\r\\n\\r\\n            },\\r\\n            form: {\\r\\n                id: 0,\\r\\n                name: \'\'\\r\\n            },\\r\\n            rules: {\\r\\n                name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n            },\\r\\n            dialog: {\\r\\n                title:\'\',\\r\\n                dialogFormVisible: false,\\r\\n                formLabelWidth: \'80px\'\\r\\n            },\\r\\n            mode: \'\',\\r\\n            api: {\\r\\n                getList: \'admin\\/Sites\\/getList\',\\r\\n                saveInfo: \'admin\\/Sites\\/saveInfo\',\\r\\n                deleteInfo: \\\"admin\\/Sites\\/deleteInfo\\\",\\r\\n            },\\r\\n            uploadHeaders:{token:getToken()},\\r\\n            config: config,\\r\\n            uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n            fileList:[]\\r\\n        },\\r\\n        mounted: function(){\\r\\n            this.getList();\\r\\n        },\\r\\n        methods:{\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.fileList=[];\\r\\n            },\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadRemove: function(file){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.api.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    const header = [\\\"id\\\", \\\"name\\\",\\\"status\\\",\\\"create_time\\\"];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    const headerStr=[\\\"id\\\",\\\"名称\\\",\\\"状态\\\",\\\"创建时间\\\"];\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    for (let i in rows) {\\r\\n                        if (rows[i].status==0){\\r\\n                            rows[i].status=\'未启用\';\\r\\n                        }else{\\r\\n                            rows[i].status=\'已启用\';\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'edit\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                \\/\\/this.logoUrl=config.domain+this.form.picInfo.img_thumb_path;\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.api.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildRule: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 这样页面上数据发生变动时不会卡顿\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.api.saveInfo,that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_sites\",\"sql\":\"CREATE TABLE `a_sites`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'站点表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"54\",\"55\",\"56\",\"57\",\"58\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":13,\"sort\":8,\"controller\":\"Sites\",\"name\":\"站点管理\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/sites\\/sitesList.html\",\"status\":1,\"create_time\":1644302026},[{\"name\":\"获取站点列表\",\"module\":\"admin\",\"controller\":\"Sites\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1644302026},{\"name\":\"保存站点信息\",\"module\":\"admin\",\"controller\":\"Sites\",\"act_name\":\"\",\"action\":\"saveInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1644302026},{\"name\":\"删除站点信息\",\"module\":\"admin\",\"controller\":\"Sites\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1644302026},{\"name\":\"获取站点信息\",\"module\":\"admin\",\"controller\":\"Sites\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1644302026}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/Sites.php\",\"..\\/app\\/admin\\/model\\/Sites.php\",\".\\/admin\\/views\\/sites\\/sitesList.html\"],\"rule\":[\"54\",\"55\",\"56\",\"57\",\"58\"]}', 1, 1644302027);
INSERT INTO `a_curdmaker_record` VALUES (5, 1, '用户组管理', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":3,\"sort\":1,\"controller\":\"Group\"},\"Controller\":{\"name\":\"用户组\",\"nameAll\":\"用户组管理\",\"controller\":\"Group\",\"extendController\":\"AdminBaseController\",\"model\":\"Group\",\"modelVariable\":\"M\",\"service\":\"Group\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"Group\",\"extendModel\":\"BaseModel\",\"table\":\"group\"},\"Service\":{\"service\":\"Group\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"group\",\"files\":{\"List\":{\"name\":\"groupList\"}}},\"Public\":{\"date\":\"2022\\/07\\/08\",\"time\":\"10:10:57\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/Group.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/07\\/08\\r\\n * Time: 10:10:57\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\Group as GroupM;\\r\\nuse app\\\\admin\\\\service\\\\Group as GroupS;\\r\\n\\r\\n\\/**\\r\\n * 用户组管理\\r\\n * Class Group\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass Group extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new GroupM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new GroupS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 用户组管理 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取用户组信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取用户组列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增用户组信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新用户组信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除用户组信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/Group.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/07\\/08\\r\\n * Time: 10:10:57\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass Group extends BaseModel\\r\\n{\\r\\n    protected $name = \'group\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/Group.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/07\\/08\\r\\n * Time: 10:10:57\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\Group as GroupM;\\r\\n\\r\\nclass Group extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new GroupM();\\r\\n        $this->M = &$this->model;\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/group\\/groupList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>用户组管理<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>用户组列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"250\\\" align=\\\"left\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.img\\\" :src=\\\"config.apiBaseUrl+scope.row.img.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n<!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getList: \'admin\\/Group\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/Group\\/addInfo\',update:\'admin\\/Group\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/Group\\/deleteInfo\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: function(){\\r\\n                let that=this;\\r\\n                this.initSearch();\\r\\n                this.getList().then(function () {\\r\\n                    \\/\\/ 加载完列表数据之后执行\\r\\n                });\\r\\n            },\\r\\n            initSearch: function(){\\r\\n                let search=getUrlParams();\\r\\n                this.search=Object.assign(this.search, search);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n\\r\\n            \\/\\/ 预览图片\\r\\n            viewImg: function(e){\\r\\n                let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});\\r\\n                viewer.show();\\r\\n            },\\r\\n            \\/\\/ 表格索引序号\\r\\n            calcTableIndex: function(index){\\r\\n                return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有操作权限\\r\\n            hasActAuth: function(actName){\\r\\n                return ls.data.actNames.indexOf(actName)>-1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有指定角色权限\\r\\n            hasRoleAuth: function(role_ids){\\r\\n                for (let i = 0; i < role_ids.length; i++) {\\r\\n                    let role_id=role_ids[i];\\r\\n                    if (ls.data.user.role_ids.indexOf(role_id)>-1){\\r\\n                        return true;\\r\\n                    }\\r\\n                }\\r\\n                return false;\\r\\n            },\\r\\n            timestampToTime: function(row, column, cellValue, index) {\\r\\n                return timestampToTime(cellValue);\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.mode=0;\\r\\n                this.fileList=[];\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                });\\r\\n                return promise;\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: function(val){\\r\\n                this.output.checked = val ? this.output.keys : [];\\r\\n                this.output.isIndeterminate = false;\\r\\n            },\\r\\n            output_checkChange: function(value){\\r\\n                let checkedCount = value.length;\\r\\n                this.output.checkAll = checkedCount === this.output.keys.length;\\r\\n                this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.output.showFieldsSelector=false;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.apis.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    let header = [];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    let headerStr=[];\\r\\n                    that.output.checked.forEach((v)=>{\\r\\n                        header.push(that.output.fields[v]);\\r\\n                        headerStr.push(that.output.fieldsStr[v]);\\r\\n                    });\\r\\n\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    \\/\\/ 字段内容处理\\r\\n                    for (let i in rows) {\\r\\n                        rows[i].index=i*1+1;\\r\\n                        let arrs={\\r\\n                            status:{0:\'未启用\',1:\'已启用\'},\\r\\n                        };\\r\\n                        for (let j in rows[i]) {\\r\\n                            if (!arrs[j]){continue;}\\r\\n                            let j_v=rows[i][j];\\r\\n                            rows[i][j]=arrs[j][j_v];\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'update\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                \\/\\/this.logoUrl=config.domain+this.form.picInfo.img_thumb_path;\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.apis.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildInfo: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                that.disabled.submit=true;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.apis.saveInfo[this.mode],that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                                that.disabled.submit=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }else{\\r\\n                        that.disabled.submit=false;\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadError: function(err){\\r\\n                this.loading.form=false;\\r\\n                let msg=JSON.parse(err.message).msg;\\r\\n                showMsg(msg,\'error\');\\r\\n            },\\r\\n            uploadRemove: function(file, fileList){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_group\",\"sql\":\"CREATE TABLE `a_group`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'用户组表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"65\",\"66\",\"67\",\"68\",\"69\",\"70\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":3,\"sort\":1,\"controller\":\"Group\",\"name\":\"用户组管理\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/group\\/groupList.html\",\"status\":1,\"create_time\":1657246257},[{\"name\":\"获取用户组列表\",\"module\":\"admin\",\"controller\":\"Group\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1657246257},{\"name\":\"新增用户组信息\",\"module\":\"admin\",\"controller\":\"Group\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1657246257},{\"name\":\"更新用户组信息\",\"module\":\"admin\",\"controller\":\"Group\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1657246257},{\"name\":\"删除用户组信息\",\"module\":\"admin\",\"controller\":\"Group\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1657246257},{\"name\":\"获取用户组信息\",\"module\":\"admin\",\"controller\":\"Group\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1657246257}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/Group.php\",\"..\\/app\\/admin\\/model\\/Group.php\",\"..\\/app\\/admin\\/service\\/Group.php\",\".\\/admin\\/views\\/group\\/groupList.html\"],\"rule\":[\"65\",\"66\",\"67\",\"68\",\"69\",\"70\"]}', 1, 1657246258);
INSERT INTO `a_curdmaker_record` VALUES (6, 1, '流程管理', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"Workflow\"},\"Controller\":{\"name\":\"流程\",\"nameAll\":\"流程管理\",\"controller\":\"Workflow\",\"extendController\":\"AdminBaseController\",\"model\":\"Workflow\",\"modelVariable\":\"M\",\"service\":\"Workflow\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"Workflow\",\"extendModel\":\"BaseModel\",\"table\":\"workflow\"},\"Service\":{\"service\":\"Workflow\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"workflow\",\"files\":{\"List\":{\"name\":\"workflowList\"}}},\"Public\":{\"date\":\"2022\\/08\\/22\",\"time\":\"10:43:33\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/Workflow.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 10:43:33\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\Workflow as WorkflowM;\\r\\nuse app\\\\admin\\\\service\\\\Workflow as WorkflowS;\\r\\n\\r\\n\\/**\\r\\n * 流程管理\\r\\n * Class Workflow\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass Workflow extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new WorkflowM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new WorkflowS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 流程管理 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增流程信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新流程信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除流程信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/Workflow.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 10:43:33\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass Workflow extends BaseModel\\r\\n{\\r\\n    protected $name = \'workflow\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/Workflow.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 10:43:33\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\Workflow as WorkflowM;\\r\\n\\r\\nclass Workflow extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new WorkflowM();\\r\\n        $this->M = &$this->model;\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/workflow\\/workflowList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>流程管理<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>流程列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.imgInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.imgInfo.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n                    <!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :file-list=\\\"fileList\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getList: \'admin\\/Workflow\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/Workflow\\/addInfo\',update:\'admin\\/Workflow\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/Workflow\\/deleteInfo\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: function(){\\r\\n                let that=this;\\r\\n                this.initSearch();\\r\\n                this.getList().then(function () {\\r\\n                    \\/\\/ 加载完列表数据之后执行\\r\\n                });\\r\\n            },\\r\\n            initSearch: function(){\\r\\n                let search=getUrlParams();\\r\\n                this.search=Object.assign(this.search, search);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n\\r\\n            \\/\\/ 预览图片\\r\\n            viewImg: function(e){\\r\\n                let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});\\r\\n                viewer.show();\\r\\n            },\\r\\n            \\/\\/ 表格索引序号\\r\\n            calcTableIndex: function(index){\\r\\n                return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有操作权限\\r\\n            hasActAuth: function(actName){\\r\\n                return ls.data.actNames.indexOf(actName)>-1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有指定角色权限\\r\\n            hasRoleAuth: function(role_ids){\\r\\n                for (let i = 0; i < role_ids.length; i++) {\\r\\n                    let role_id=role_ids[i];\\r\\n                    if (ls.data.user.role_ids.indexOf(role_id)>-1){\\r\\n                        return true;\\r\\n                    }\\r\\n                }\\r\\n                return false;\\r\\n            },\\r\\n            timestampToTime: function(row, column, cellValue, index) {\\r\\n                return timestampToTime(cellValue);\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.mode=0;\\r\\n                this.fileList=[];\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                });\\r\\n                return promise;\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: function(val){\\r\\n                this.output.checked = val ? this.output.keys : [];\\r\\n                this.output.isIndeterminate = false;\\r\\n            },\\r\\n            output_checkChange: function(value){\\r\\n                let checkedCount = value.length;\\r\\n                this.output.checkAll = checkedCount === this.output.keys.length;\\r\\n                this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.output.showFieldsSelector=false;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.apis.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    let header = [];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    let headerStr=[];\\r\\n                    that.output.checked.forEach((v)=>{\\r\\n                        header.push(that.output.fields[v]);\\r\\n                        headerStr.push(that.output.fieldsStr[v]);\\r\\n                    });\\r\\n\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    \\/\\/ 字段内容处理\\r\\n                    for (let i in rows) {\\r\\n                        rows[i].index=i*1+1;\\r\\n                        let arrs={\\r\\n                            status:{0:\'未启用\',1:\'已启用\'},\\r\\n                        };\\r\\n                        for (let j in rows[i]) {\\r\\n                            if (!arrs[j]){continue;}\\r\\n                            let j_v=rows[i][j];\\r\\n                            rows[i][j]=arrs[j][j_v];\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'update\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                if(this.form.imgInfo){\\r\\n                    this.fileList.push({name:this.form.imgInfo.file_name,url:this.form.imgInfo.img_thumb_path});\\r\\n                }\\r\\n\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.apis.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildInfo: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                that.disabled.submit=true;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.apis.saveInfo[this.mode],that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                                that.disabled.submit=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }else{\\r\\n                        that.disabled.submit=false;\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadError: function(err){\\r\\n                this.loading.form=false;\\r\\n                let msg=JSON.parse(err.message).msg;\\r\\n                showMsg(msg,\'error\');\\r\\n            },\\r\\n            uploadRemove: function(file, fileList){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_workflow\",\"sql\":\"CREATE TABLE `a_workflow`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'流程表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"72\",\"73\",\"74\",\"75\",\"76\",\"77\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"Workflow\",\"name\":\"流程管理\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/workflow\\/workflowList.html\",\"status\":1,\"create_time\":1661136213},[{\"name\":\"获取流程列表\",\"module\":\"admin\",\"controller\":\"Workflow\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1661136213},{\"name\":\"新增流程信息\",\"module\":\"admin\",\"controller\":\"Workflow\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1661136213},{\"name\":\"更新流程信息\",\"module\":\"admin\",\"controller\":\"Workflow\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1661136213},{\"name\":\"删除流程信息\",\"module\":\"admin\",\"controller\":\"Workflow\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1661136213},{\"name\":\"获取流程信息\",\"module\":\"admin\",\"controller\":\"Workflow\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1661136213}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/Workflow.php\",\"..\\/app\\/admin\\/model\\/Workflow.php\",\"..\\/app\\/admin\\/service\\/Workflow.php\",\".\\/admin\\/views\\/workflow\\/workflowList.html\"],\"rule\":[\"72\",\"73\",\"74\",\"75\",\"76\",\"77\"]}', 1, 1661136214);
INSERT INTO `a_curdmaker_record` VALUES (7, 1, '流程列表', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowList\"},\"Controller\":{\"name\":\"流程列表\",\"nameAll\":\"流程列表\",\"controller\":\"FlowList\",\"extendController\":\"AdminBaseController\",\"model\":\"FlowList\",\"modelVariable\":\"M\",\"service\":\"FlowList\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"FlowList\",\"extendModel\":\"BaseModel\",\"table\":\"flow_list\"},\"Service\":{\"service\":\"FlowList\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"flowList\",\"files\":{\"List\":{\"name\":\"flowListList\"}}},\"Public\":{\"date\":\"2022\\/08\\/22\",\"time\":\"11:37:43\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/FlowList.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 11:37:43\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\FlowList as FlowListM;\\r\\nuse app\\\\admin\\\\service\\\\FlowList as FlowListS;\\r\\n\\r\\n\\/**\\r\\n * 流程列表\\r\\n * Class FlowList\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass FlowList extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new FlowListM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new FlowListS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 流程列表 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程列表列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增流程列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新流程列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除流程列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/FlowList.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 11:37:43\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass FlowList extends BaseModel\\r\\n{\\r\\n    protected $name = \'flow_list\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/FlowList.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 11:37:43\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\FlowList as FlowListM;\\r\\n\\r\\nclass FlowList extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new FlowListM();\\r\\n        $this->M = &$this->model;\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/flowList\\/flowListList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>流程列表<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>流程列表列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.imgInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.imgInfo.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n                    <!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :file-list=\\\"fileList\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getList: \'admin\\/FlowList\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/FlowList\\/addInfo\',update:\'admin\\/FlowList\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/FlowList\\/deleteInfo\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: function(){\\r\\n                let that=this;\\r\\n                this.initSearch();\\r\\n                this.getList().then(function () {\\r\\n                    \\/\\/ 加载完列表数据之后执行\\r\\n                });\\r\\n            },\\r\\n            initSearch: function(){\\r\\n                let search=getUrlParams();\\r\\n                this.search=Object.assign(this.search, search);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n\\r\\n            \\/\\/ 预览图片\\r\\n            viewImg: function(e){\\r\\n                let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});\\r\\n                viewer.show();\\r\\n            },\\r\\n            \\/\\/ 表格索引序号\\r\\n            calcTableIndex: function(index){\\r\\n                return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有操作权限\\r\\n            hasActAuth: function(actName){\\r\\n                return ls.data.actNames.indexOf(actName)>-1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有指定角色权限\\r\\n            hasRoleAuth: function(role_ids){\\r\\n                for (let i = 0; i < role_ids.length; i++) {\\r\\n                    let role_id=role_ids[i];\\r\\n                    if (ls.data.user.role_ids.indexOf(role_id)>-1){\\r\\n                        return true;\\r\\n                    }\\r\\n                }\\r\\n                return false;\\r\\n            },\\r\\n            timestampToTime: function(row, column, cellValue, index) {\\r\\n                return timestampToTime(cellValue);\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.mode=0;\\r\\n                this.fileList=[];\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                });\\r\\n                return promise;\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: function(val){\\r\\n                this.output.checked = val ? this.output.keys : [];\\r\\n                this.output.isIndeterminate = false;\\r\\n            },\\r\\n            output_checkChange: function(value){\\r\\n                let checkedCount = value.length;\\r\\n                this.output.checkAll = checkedCount === this.output.keys.length;\\r\\n                this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.output.showFieldsSelector=false;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.apis.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    let header = [];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    let headerStr=[];\\r\\n                    that.output.checked.forEach((v)=>{\\r\\n                        header.push(that.output.fields[v]);\\r\\n                        headerStr.push(that.output.fieldsStr[v]);\\r\\n                    });\\r\\n\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    \\/\\/ 字段内容处理\\r\\n                    for (let i in rows) {\\r\\n                        rows[i].index=i*1+1;\\r\\n                        let arrs={\\r\\n                            status:{0:\'未启用\',1:\'已启用\'},\\r\\n                        };\\r\\n                        for (let j in rows[i]) {\\r\\n                            if (!arrs[j]){continue;}\\r\\n                            let j_v=rows[i][j];\\r\\n                            rows[i][j]=arrs[j][j_v];\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'update\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                if(this.form.imgInfo){\\r\\n                    this.fileList.push({name:this.form.imgInfo.file_name,url:this.form.imgInfo.img_thumb_path});\\r\\n                }\\r\\n\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.apis.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildInfo: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                that.disabled.submit=true;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.apis.saveInfo[this.mode],that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                                that.disabled.submit=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }else{\\r\\n                        that.disabled.submit=false;\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadError: function(err){\\r\\n                this.loading.form=false;\\r\\n                let msg=JSON.parse(err.message).msg;\\r\\n                showMsg(msg,\'error\');\\r\\n            },\\r\\n            uploadRemove: function(file, fileList){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_flow_list\",\"sql\":\"CREATE TABLE `a_flow_list`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'流程列表表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"78\",\"79\",\"80\",\"81\",\"82\",\"83\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowList\",\"name\":\"流程列表\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/flowList\\/flowListList.html\",\"status\":1,\"create_time\":1661139463},[{\"name\":\"获取流程列表列表\",\"module\":\"admin\",\"controller\":\"FlowList\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1661139463},{\"name\":\"新增流程列表信息\",\"module\":\"admin\",\"controller\":\"FlowList\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1661139463},{\"name\":\"更新流程列表信息\",\"module\":\"admin\",\"controller\":\"FlowList\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1661139463},{\"name\":\"删除流程列表信息\",\"module\":\"admin\",\"controller\":\"FlowList\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1661139463},{\"name\":\"获取流程列表信息\",\"module\":\"admin\",\"controller\":\"FlowList\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1661139463}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/FlowList.php\",\"..\\/app\\/admin\\/model\\/FlowList.php\",\"..\\/app\\/admin\\/service\\/FlowList.php\",\".\\/admin\\/views\\/flowList\\/flowListList.html\"],\"rule\":[\"78\",\"79\",\"80\",\"81\",\"82\",\"83\"]}', 1, 1661139463);
INSERT INTO `a_curdmaker_record` VALUES (8, 1, '流程设计', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowStep\"},\"Controller\":{\"name\":\"流程设计\",\"nameAll\":\"流程设计\",\"controller\":\"FlowStep\",\"extendController\":\"AdminBaseController\",\"model\":\"FlowStep\",\"modelVariable\":\"M\",\"service\":\"FlowStep\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"FlowStep\",\"extendModel\":\"BaseModel\",\"table\":\"flow_step\"},\"Service\":{\"service\":\"FlowStep\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"flowStep\",\"files\":{\"List\":{\"name\":\"flowStepList\"}}},\"Public\":{\"date\":\"2022\\/08\\/22\",\"time\":\"14:11:01\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/FlowStep.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 14:11:01\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\FlowStep as FlowStepM;\\r\\nuse app\\\\admin\\\\service\\\\FlowStep as FlowStepS;\\r\\n\\r\\n\\/**\\r\\n * 流程设计\\r\\n * Class FlowStep\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass FlowStep extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new FlowStepM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new FlowStepS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 流程设计 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程设计信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程设计列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增流程设计信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新流程设计信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除流程设计信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/FlowStep.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 14:11:01\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass FlowStep extends BaseModel\\r\\n{\\r\\n    protected $name = \'flow_step\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/FlowStep.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/22\\r\\n * Time: 14:11:01\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\FlowStep as FlowStepM;\\r\\n\\r\\nclass FlowStep extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new FlowStepM();\\r\\n        $this->M = &$this->model;\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/flowStep\\/flowStepList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>流程设计<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>流程设计列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.imgInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.imgInfo.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n                    <!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :file-list=\\\"fileList\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getList: \'admin\\/FlowStep\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/FlowStep\\/addInfo\',update:\'admin\\/FlowStep\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/FlowStep\\/deleteInfo\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: function(){\\r\\n                let that=this;\\r\\n                this.initSearch();\\r\\n                this.getList().then(function () {\\r\\n                    \\/\\/ 加载完列表数据之后执行\\r\\n                });\\r\\n            },\\r\\n            initSearch: function(){\\r\\n                let search=getUrlParams();\\r\\n                this.search=Object.assign(this.search, search);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n\\r\\n            \\/\\/ 预览图片\\r\\n            viewImg: function(e){\\r\\n                let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});\\r\\n                viewer.show();\\r\\n            },\\r\\n            \\/\\/ 表格索引序号\\r\\n            calcTableIndex: function(index){\\r\\n                return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有操作权限\\r\\n            hasActAuth: function(actName){\\r\\n                return ls.data.actNames.indexOf(actName)>-1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有指定角色权限\\r\\n            hasRoleAuth: function(role_ids){\\r\\n                for (let i = 0; i < role_ids.length; i++) {\\r\\n                    let role_id=role_ids[i];\\r\\n                    if (ls.data.user.role_ids.indexOf(role_id)>-1){\\r\\n                        return true;\\r\\n                    }\\r\\n                }\\r\\n                return false;\\r\\n            },\\r\\n            timestampToTime: function(row, column, cellValue, index) {\\r\\n                return timestampToTime(cellValue);\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.mode=0;\\r\\n                this.fileList=[];\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                });\\r\\n                return promise;\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: function(val){\\r\\n                this.output.checked = val ? this.output.keys : [];\\r\\n                this.output.isIndeterminate = false;\\r\\n            },\\r\\n            output_checkChange: function(value){\\r\\n                let checkedCount = value.length;\\r\\n                this.output.checkAll = checkedCount === this.output.keys.length;\\r\\n                this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.output.showFieldsSelector=false;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.apis.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    let header = [];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    let headerStr=[];\\r\\n                    that.output.checked.forEach((v)=>{\\r\\n                        header.push(that.output.fields[v]);\\r\\n                        headerStr.push(that.output.fieldsStr[v]);\\r\\n                    });\\r\\n\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    \\/\\/ 字段内容处理\\r\\n                    for (let i in rows) {\\r\\n                        rows[i].index=i*1+1;\\r\\n                        let arrs={\\r\\n                            status:{0:\'未启用\',1:\'已启用\'},\\r\\n                        };\\r\\n                        for (let j in rows[i]) {\\r\\n                            if (!arrs[j]){continue;}\\r\\n                            let j_v=rows[i][j];\\r\\n                            rows[i][j]=arrs[j][j_v];\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'update\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                if(this.form.imgInfo){\\r\\n                    this.fileList.push({name:this.form.imgInfo.file_name,url:this.form.imgInfo.img_thumb_path});\\r\\n                }\\r\\n\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.apis.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildInfo: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                that.disabled.submit=true;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.apis.saveInfo[this.mode],that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                                that.disabled.submit=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }else{\\r\\n                        that.disabled.submit=false;\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadError: function(err){\\r\\n                this.loading.form=false;\\r\\n                let msg=JSON.parse(err.message).msg;\\r\\n                showMsg(msg,\'error\');\\r\\n            },\\r\\n            uploadRemove: function(file, fileList){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_flow_step\",\"sql\":\"CREATE TABLE `a_flow_step`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'流程设计表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"84\",\"85\",\"86\",\"87\",\"88\",\"89\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowStep\",\"name\":\"流程设计\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/flowStep\\/flowStepList.html\",\"status\":1,\"create_time\":1661148661},[{\"name\":\"获取流程设计列表\",\"module\":\"admin\",\"controller\":\"FlowStep\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1661148661},{\"name\":\"新增流程设计信息\",\"module\":\"admin\",\"controller\":\"FlowStep\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1661148661},{\"name\":\"更新流程设计信息\",\"module\":\"admin\",\"controller\":\"FlowStep\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1661148661},{\"name\":\"删除流程设计信息\",\"module\":\"admin\",\"controller\":\"FlowStep\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1661148661},{\"name\":\"获取流程设计信息\",\"module\":\"admin\",\"controller\":\"FlowStep\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1661148661}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/FlowStep.php\",\"..\\/app\\/admin\\/model\\/FlowStep.php\",\"..\\/app\\/admin\\/service\\/FlowStep.php\",\".\\/admin\\/views\\/flowStep\\/flowStepList.html\"],\"rule\":[\"84\",\"85\",\"86\",\"87\",\"88\",\"89\"]}', 1, 1661148663);
INSERT INTO `a_curdmaker_record` VALUES (9, 1, '流程demo', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowDemo\"},\"Controller\":{\"name\":\"流程demo\",\"nameAll\":\"流程demo\",\"controller\":\"FlowDemo\",\"extendController\":\"AdminBaseController\",\"model\":\"FlowDemo\",\"modelVariable\":\"M\",\"service\":\"FlowDemo\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"FlowDemo\",\"extendModel\":\"BaseModel\",\"table\":\"flow_demo\"},\"Service\":{\"service\":\"FlowDemo\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"flowDemo\",\"files\":{\"List\":{\"name\":\"flowDemoList\"}}},\"Public\":{\"date\":\"2022\\/08\\/24\",\"time\":\"11:10:42\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/FlowDemo.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/24\\r\\n * Time: 11:10:42\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\FlowDemo as FlowDemoM;\\r\\nuse app\\\\admin\\\\service\\\\FlowDemo as FlowDemoS;\\r\\n\\r\\n\\/**\\r\\n * 流程demo\\r\\n * Class FlowDemo\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass FlowDemo extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new FlowDemoM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new FlowDemoS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 流程demo *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程demo信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取流程demo列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增流程demo信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新流程demo信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除流程demo信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/FlowDemo.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/24\\r\\n * Time: 11:10:42\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass FlowDemo extends BaseModel\\r\\n{\\r\\n    protected $name = \'flow_demo\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/FlowDemo.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2022\\/08\\/24\\r\\n * Time: 11:10:42\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\FlowDemo as FlowDemoM;\\r\\n\\r\\nclass FlowDemo extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new FlowDemoM();\\r\\n        $this->M = &$this->model;\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/flowDemo\\/flowDemoList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>流程demo<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>流程demo列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.imgInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.imgInfo.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n                    <!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :file-list=\\\"fileList\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getList: \'admin\\/FlowDemo\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/FlowDemo\\/addInfo\',update:\'admin\\/FlowDemo\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/FlowDemo\\/deleteInfo\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: function(){\\r\\n                let that=this;\\r\\n                this.initSearch();\\r\\n                this.getList().then(function () {\\r\\n                    \\/\\/ 加载完列表数据之后执行\\r\\n                });\\r\\n            },\\r\\n            initSearch: function(){\\r\\n                let search=getUrlParams();\\r\\n                this.search=Object.assign(this.search, search);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n\\r\\n            \\/\\/ 预览图片\\r\\n            viewImg: function(e){\\r\\n                let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});\\r\\n                viewer.show();\\r\\n            },\\r\\n            \\/\\/ 表格索引序号\\r\\n            calcTableIndex: function(index){\\r\\n                return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有操作权限\\r\\n            hasActAuth: function(actName){\\r\\n                return ls.data.actNames.indexOf(actName)>-1;\\r\\n            },\\r\\n            \\/\\/ 判断是否有指定角色权限\\r\\n            hasRoleAuth: function(role_ids){\\r\\n                for (let i = 0; i < role_ids.length; i++) {\\r\\n                    let role_id=role_ids[i];\\r\\n                    if (ls.data.user.role_ids.indexOf(role_id)>-1){\\r\\n                        return true;\\r\\n                    }\\r\\n                }\\r\\n                return false;\\r\\n            },\\r\\n            timestampToTime: function(row, column, cellValue, index) {\\r\\n                return timestampToTime(cellValue);\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: function (){\\r\\n                this.dialog.dialogFormVisible = false;\\r\\n                this.form={\\r\\n                    id: 0,\\r\\n                    name: \'\',\\r\\n                    \\/\\/ logoUrl: \'\'\\r\\n                };\\r\\n                this.mode=0;\\r\\n                this.fileList=[];\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: function (page=1){\\r\\n                let that=this;\\r\\n                that.loading.table=true;\\r\\n                let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {\\r\\n                    that.tableData=res.data.rows;\\r\\n                    that.pagination.total=res.data.total;\\r\\n                    that.loading.table=false;\\r\\n                });\\r\\n                return promise;\\r\\n            },\\r\\n            searchInfo: function(){\\r\\n                this.pagination.currentPage=1;\\r\\n                this.getList(1);\\r\\n            },\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: function(val){\\r\\n                this.output.checked = val ? this.output.keys : [];\\r\\n                this.output.isIndeterminate = false;\\r\\n            },\\r\\n            output_checkChange: function(value){\\r\\n                let checkedCount = value.length;\\r\\n                this.output.checkAll = checkedCount === this.output.keys.length;\\r\\n                this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;\\r\\n            },\\r\\n            outputXlsx: function(){\\r\\n                let that=this;\\r\\n                that.output.showFieldsSelector=false;\\r\\n                that.loading.table=true;\\r\\n                http.post(this.apis.getList,{search:that.search},function (res) {\\r\\n                    let rows=res.data.rows;\\r\\n                    \\/\\/ 定义标题字段及顺序\\r\\n                    let header = [];\\r\\n                    \\/\\/ 定义标题字段显示名称\\r\\n                    let headerStr=[];\\r\\n                    that.output.checked.forEach((v)=>{\\r\\n                        header.push(that.output.fields[v]);\\r\\n                        headerStr.push(that.output.fieldsStr[v]);\\r\\n                    });\\r\\n\\r\\n                    let headerDisplay={};\\r\\n                    headerStr.forEach(function(value,index){\\r\\n                        headerDisplay[header[index]]=value;\\r\\n                    });\\r\\n\\r\\n                    \\/\\/ 字段内容处理\\r\\n                    for (let i in rows) {\\r\\n                        rows[i].index=i*1+1;\\r\\n                        let arrs={\\r\\n                            status:{0:\'未启用\',1:\'已启用\'},\\r\\n                        };\\r\\n                        for (let j in rows[i]) {\\r\\n                            if (!arrs[j]){continue;}\\r\\n                            let j_v=rows[i][j];\\r\\n                            rows[i][j]=arrs[j][j_v];\\r\\n                        }\\r\\n                    }\\r\\n\\r\\n                    const newData = [headerDisplay, ...rows];\\r\\n                    const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});\\r\\n                    var workbook = XLSX.utils.book_new();\\r\\n                    XLSX.utils.book_append_sheet(workbook, worksheet, \\\"sheet1\\\");\\r\\n                    XLSX.writeFile(workbook, \\\"列表.xlsx\\\");\\r\\n                    that.loading.table=false;\\r\\n                })\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: function (index,row) {\\r\\n                this.dialog.title=\'编辑\';\\r\\n                this.mode=\'update\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                let row_json=JSON.stringify(row);\\r\\n                this.form=JSON.parse(row_json);\\r\\n                if(this.form.imgInfo){\\r\\n                    this.fileList.push({name:this.form.imgInfo.file_name,url:this.form.imgInfo.img_thumb_path});\\r\\n                }\\r\\n\\r\\n            },\\r\\n            deleteInfo: function (index,row) {\\r\\n                let that=this;\\r\\n                http.post(this.apis.deleteInfo,{id:row.id},function(data){\\r\\n                    showMsg(data.msg);\\r\\n                    that.getList();\\r\\n                })\\r\\n            },\\r\\n            addChildInfo: function (index,row) {\\r\\n                this.dialog.title=\'添加子级\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                this.form.pid=row.id;\\r\\n                this.form.level=row.level+1;\\r\\n                if (row.children){\\r\\n                    this.form.sort=row.children.length+1;\\r\\n                }else{\\r\\n                    this.form.sort=1;\\r\\n                }\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            addFirstLevelInfo: function (){\\r\\n                this.dialog.title=\'添加\';\\r\\n                this.mode=\'add\';\\r\\n                this.dialog.dialogFormVisible=true;\\r\\n                this.form.sort=99;\\r\\n                this.form.status=1;\\r\\n                let form_json=JSON.stringify(this.form);\\r\\n                this.form=JSON.parse(form_json); \\/\\/ 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。\\r\\n            },\\r\\n            submitInfo: function (){\\r\\n                let that=this;\\r\\n                that.disabled.submit=true;\\r\\n                this.$refs.form.validate((valid) => {\\r\\n                    if (valid) {\\r\\n                        that.loading.form=true;\\r\\n                        http.post(this.apis.saveInfo[this.mode],that.form,function(data){\\r\\n                            showMsg(data.msg);\\r\\n                            that.hideDialog();\\r\\n                            that.getList(that.pagination.currentPage);\\r\\n                        }).then(\\r\\n                            function (response) {\\r\\n                                that.loading.form=false;\\r\\n                                that.disabled.submit=false;\\r\\n                            }\\r\\n                        )\\r\\n                    }else{\\r\\n                        that.disabled.submit=false;\\r\\n                    }\\r\\n                })\\r\\n            },\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: function(file){\\r\\n                this.loading.form=true;\\r\\n                this.uploadHeaders.token=getToken();\\/\\/ 获取最新的token\\r\\n            },\\r\\n            uploadSuccess: function (response, file, fileList){\\r\\n                this.loading.form=false;\\r\\n                if (response.code==200){\\r\\n                    this.form.img_id=response.data.id;\\r\\n                }else if(response.code==500){\\r\\n                    refreshToken({resendRequest:false});\\r\\n                    this.$refs.upload.clearFiles();\\r\\n                    showMsg({message: \'token已刷新，请重新上传\',type: \'error\',duration: 5000});\\r\\n                }else{\\r\\n                    showMsg(response.msg,\'error\');\\r\\n                }\\r\\n            },\\r\\n            uploadError: function(err){\\r\\n                this.loading.form=false;\\r\\n                let msg=JSON.parse(err.message).msg;\\r\\n                showMsg(msg,\'error\');\\r\\n            },\\r\\n            uploadRemove: function(file, fileList){\\r\\n                this.form.img_id=null;\\r\\n            },\\r\\n\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_flow_demo\",\"sql\":\"CREATE TABLE `a_flow_demo`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT,\\r\\n  `site_id` int(11) NOT NULL,\\r\\n  `uid` int(11) NOT NULL,\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,\\r\\n  `pid` int(11) NULL DEFAULT 0,\\r\\n  `level` int(11) NULL DEFAULT 1,\\r\\n  `sort` int(11) NULL DEFAULT 99,\\r\\n  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT \'0,1\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL,\\r\\n  `update_time` int(11) NULL DEFAULT NULL,\\r\\n  `delete_time` int(11) NULL DEFAULT NULL,\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'流程demo表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[\"90\",\"91\",\"92\",\"93\",\"94\",\"95\"],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":71,\"sort\":1,\"controller\":\"FlowDemo\",\"name\":\"流程demo\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/flowDemo\\/flowDemoList.html\",\"status\":1,\"create_time\":1661310642},[{\"name\":\"获取流程demo列表\",\"module\":\"admin\",\"controller\":\"FlowDemo\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1661310642},{\"name\":\"新增流程demo信息\",\"module\":\"admin\",\"controller\":\"FlowDemo\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1661310642},{\"name\":\"更新流程demo信息\",\"module\":\"admin\",\"controller\":\"FlowDemo\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1661310642},{\"name\":\"删除流程demo信息\",\"module\":\"admin\",\"controller\":\"FlowDemo\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1661310642},{\"name\":\"获取流程demo信息\",\"module\":\"admin\",\"controller\":\"FlowDemo\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1661310642}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/FlowDemo.php\",\"..\\/app\\/admin\\/model\\/FlowDemo.php\",\"..\\/app\\/admin\\/service\\/FlowDemo.php\",\".\\/admin\\/views\\/flowDemo\\/flowDemoList.html\"],\"rule\":[\"90\",\"91\",\"92\",\"93\",\"94\",\"95\"]}', 1, 1661310644);
INSERT INTO `a_curdmaker_record` VALUES (10, 1, '插件列表', NULL, '{\"formData\":{\"Rule\":{\"module\":\"admin\",\"icon\":\"\",\"pid\":106,\"sort\":1,\"controller\":\"Addons\"},\"Controller\":{\"name\":\"插件列表\",\"nameAll\":\"插件列表\",\"controller\":\"Addons\",\"extendController\":\"AdminBaseController\",\"model\":\"Addons\",\"modelVariable\":\"M\",\"service\":\"Addons\",\"serviceVariable\":\"S\",\"view\":\"List\"},\"Model\":{\"model\":\"Addons\",\"extendModel\":\"BaseModel\",\"table\":\"addons\",\"table_encrypt\":\"U2FsdGVkX1\\/vJXE5zNPV2b1CyUN4ELdHgsPjQlLRCWU=\"},\"Service\":{\"service\":\"Addons\",\"extendService\":\"BaseService\"},\"View\":{\"dirName\":\"addons\",\"files\":{\"List\":{\"name\":\"addonsList\"}}},\"Public\":{\"date\":\"2023\\/07\\/25\",\"time\":\"13:41:30\",\"author\":{\"name\":\"\",\"blog\":\"\"}},\"table(暂未实现，这块直接在页面上写功能，这里只提供数据结构规范)\":{\"name\":\"\",\"fields\":{\"fieldName1\":{\"name\":\"id\",\"type\":\"int\",\"length\":11,\"decimal\":0,\"required\":0,\"default\":\"\",\"key\":0,\"note\":\"\"}}}},\"formOptions\":{\"rules\":{\"Rule.pid\":[{\"required\":true,\"message\":\"请填写上级权限id\",\"trigger\":\"blur\"}],\"Controller.nameAll\":[{\"required\":true,\"message\":\"请填写控制器中文名称\",\"trigger\":\"blur\"}],\"Controller.controller\":[{\"required\":true,\"message\":\"请填写控制器名称\",\"trigger\":\"blur\"}]}},\"tpl\":{\"controller\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"ControllerName\":{\"value\":\"{{Controller.nameAll}},XX管理\"},\"Controller\":{\"value\":\"{{Controller.controller}}\"},\"extendController\":{\"value\":\"{{Controller.extendController}},AdminBaseController\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"ServiceVariable\":{\"value\":\"{{Controller.serviceVariable}},{{Controller.service}},{{Controller.controller}}\"}},\"methodList\":{\"getList\":{\"name\":\"获取{{Controller.name}}列表\",\"view\":\"\"},\"addInfo\":{\"name\":\"新增{{Controller.name}}信息\",\"view\":\"\"},\"updateInfo\":{\"name\":\"更新{{Controller.name}}信息\",\"view\":\"\"},\"deleteInfo\":{\"name\":\"删除{{Controller.name}}信息\",\"view\":\"\"},\"getInfo\":{\"name\":\"获取{{Controller.name}}信息\",\"view\":\"\"}},\"view\":\"{{Controller.view}},List\"},\"model\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"extendModel\":{\"value\":\"{{Model.extendModel}},BaseModel\"},\"table\":{\"value\":\"{{Model.table}}\"}}},\"service\":{\"replaceList\":{\"authorName\":{\"value\":\"{{Public.author.name}},Jamy\"},\"date\":{\"value\":\"{{Public.date}}\"},\"time\":{\"value\":\"{{Public.time}}\"},\"Service\":{\"value\":\"{{Controller.service}},{{Service.service}},{{Controller.controller}}\"},\"extendService\":{\"value\":\"{{Service.extendService}},BaseService\"},\"Model\":{\"value\":\"{{Controller.model}},{{Model.model}},{{Controller.controller}}\"},\"ModelVariable\":{\"value\":\"{{Controller.modelVariable}},{{Controller.model}},{{Controller.controller}}\"}}},\"view\":{\"List\":{\"fileName\":\"{{View.files.$parentKey.name}}.html,{{Controller.controller}}List.html,List.html\",\"apiUrl\":{\"getList\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/getList\"},\"addInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/addInfo\"},\"updateInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/updateInfo\"},\"deleteInfo\":{\"value\":\"{{Rule.module}}\\/{{Controller.controller}}\\/deleteInfo\"}},\"replaceList\":{\"title\":{\"value\":\"{{Controller.nameAll}}\"},\"headerName\":{\"value\":\"{{Controller.name}}列表\"},\"tableNameEncrypt\":{\"value\":\"{{Model.table_encrypt}}\"}}}},\"sql\":{\"replaceList\":{\"table\":{\"value\":\"a_{{Model.table}}\"},\"tableName\":{\"value\":\"{{Controller.name}}\"}}}}}', '[{\"path\":\"..\\/app\\/admin\\/controller\\/Addons.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2023\\/07\\/25\\r\\n * Time: 13:41:30\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\controller;\\r\\n\\r\\nuse think\\\\facade\\\\Db;\\r\\nuse think\\\\facade\\\\Request;\\r\\nuse app\\\\admin\\\\model\\\\Addons as AddonsM;\\r\\nuse app\\\\admin\\\\service\\\\Addons as AddonsS;\\r\\n\\r\\n\\/**\\r\\n * 插件列表\\r\\n * Class Addons\\r\\n * @package app\\\\admin\\\\controller\\r\\n *\\/\\r\\nclass Addons extends AdminBaseController\\r\\n{\\r\\n\\r\\n    public $M; \\/\\/ model\\r\\n    public $S; \\/\\/ service\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize();\\r\\n        $this->model = new AddonsM();\\r\\n        $this->M = &$this->model;\\r\\n        $this->service = new AddonsS($this->app);\\r\\n        $this->S = &$this->service;\\r\\n    }\\r\\n\\r\\n\\r\\n    \\/***************************** 插件列表 *****************************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 获取插件列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getInfo()\\r\\n    {\\r\\n        $result=$this->S->getInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/**\\r\\n     * 获取插件列表列表\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function getList()\\r\\n    {\\r\\n        $params=[\\r\\n            \'search\'=>input(\'search\\/a\',[]),\\r\\n            \'pagination\'=>input(\'pagination\\/a\',[]),\\r\\n            \'returnTree\'=>false\\r\\n        ];\\r\\n        $result=$this->M->getList($params);\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 新增插件列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function addInfo()\\r\\n    {\\r\\n        $result=$this->M->addInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 更新插件列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function updateInfo()\\r\\n    {\\r\\n        $result=$this->M->updateInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n    \\/**\\r\\n     * 删除插件列表信息\\r\\n     * @return \\\\think\\\\response\\\\Json\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function deleteInfo()\\r\\n    {\\r\\n        $result=$this->M->deleteInfo();\\r\\n        return $result;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n}\\r\\n\"},{\"path\":\"..\\/app\\/admin\\/model\\/Addons.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2023\\/07\\/25\\r\\n * Time: 13:41:30\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\model;\\r\\n\\r\\nuse think\\\\model\\\\concern\\\\SoftDelete;\\r\\n\\r\\nclass Addons extends BaseModel\\r\\n{\\r\\n    protected $name = \'addons\';\\r\\n    public $pk = \'id\';\\r\\n\\r\\n    \\/\\/ 定义全局的查询范围\\r\\n    \\/\\/ protected $globalScope = [\'SiteId\'];\\r\\n    \\/\\/ use SoftDelete;\\r\\n    \\/\\/ protected $deleteTime = \'delete_time\';\\r\\n\\r\\n    \\/\\/ 模型初始化\\r\\n    protected static function init()\\r\\n    {\\r\\n        parent::init();\\r\\n    }\\r\\n\\r\\n    \\/******************** 全局查询范围 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 模型关联 ********************\\/\\r\\n\\r\\n\\r\\n\\r\\n\\r\\n    \\/******************** 方法 ********************\\/\\r\\n\\r\\n    \\/**\\r\\n     * 处理单条数据\\r\\n     * @param $data\\r\\n     * @return mixed\\r\\n     *\\/\\r\\n    \\/*\\r\\n    public function dealList_dealOne($data)\\r\\n    {\\r\\n        \\/\\/ 示例，覆写方法\\r\\n        \\/\\/ $data->siteInfo;\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n}\"},{\"path\":\"..\\/app\\/admin\\/service\\/Addons.php\",\"file\":\"<?php\\r\\n\\/**\\r\\n * Created by Jamy\\r\\n * Date: 2023\\/07\\/25\\r\\n * Time: 13:41:30\\r\\n *\\/\\r\\n\\r\\nnamespace app\\\\admin\\\\service;\\r\\n\\r\\nuse app\\\\admin\\\\model\\\\Addons as AddonsM;\\r\\nuse app\\\\common\\\\util\\\\jamyWorkflow\\\\model\\\\FlowList;\\r\\n\\r\\nclass Addons extends BaseService\\r\\n{\\r\\n\\r\\n    public $M;\\r\\n\\r\\n    protected function initialize()\\r\\n    {\\r\\n        parent::initialize(); \\/\\/ TODO: Change the autogenerated stub\\r\\n        $this->model = new AddonsM();\\r\\n        $this->M = &$this->model;\\r\\n        \\/\\/ $this->flow=FlowList::getFlow(\'\');\\r\\n    }\\r\\n\\r\\n    \\/************************************************** 增删改查 **************************************************\\/\\r\\n\\r\\n    \\/********** CURD操作采用AOP模式，处理数据请继承父类相关方法进行覆写 **********\\/\\r\\n\\r\\n    \\/**\\r\\n     * 组装搜索条件\\r\\n     *\\/\\r\\n    \\/*\\r\\n    protected function getList_makeWhere($search)\\r\\n    {\\r\\n        $table=$this->model->getName();\\r\\n        $where=[];\\r\\n        if (isset($search[\'keyword\']) && $search[\'keyword\']!==\'\'){\\r\\n            $where[]=[\\\"{$table}.name\\\",\'like\',\'%\'.$search[\'keyword\'].\'%\'];\\r\\n        }\\r\\n        return $where;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryBefore($queryParams){\\r\\n        \\/\\/ $queryParams[\'withJoin\'][0]=[\'siteInfo\'];\\r\\n        \\/\\/ $queryParams[\'withJoin\'][1]=\'LEFT\';\\r\\n        \\/\\/ $queryParams[\'with\']=[\'siteInfo\'];\\r\\n        \\/\\/ throw new \\\\Exception(\'queryBefore error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $queryParams;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/*\\r\\n    protected function getList_queryAfter($data){\\r\\n        \\/\\/ throw new \\\\Exception(\'queryAfter error\'); \\/\\/ 如需打断，抛出错误即可。\\r\\n        return $data;\\r\\n    }\\r\\n    *\\/\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它接口 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n    \\/************************************************** 其它方法 **************************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n}\"},{\"path\":\".\\/admin\\/views\\/addons\\/addonsList.html\",\"file\":\"<!DOCTYPE html>\\r\\n<html lang=\\\"en\\\">\\r\\n<head>\\r\\n    <meta charset=\\\"UTF-8\\\">\\r\\n    <title>插件列表<\\/title>\\r\\n    <script src=\\\"\\/static\\/adminStatic\\/js\\/common\\/common.js\\\"><\\/script>\\r\\n    <script src=\\\"..\\/components\\/pageJs\\/listPage\\/listPage.v1.0.js\\\"><\\/script>\\r\\n<\\/head>\\r\\n<body>\\r\\n<el-container id=\\\"app\\\" v-cloak>\\r\\n    <el-main>\\r\\n        <el-card class=\\\"box-card\\\" shadow=\\\"never\\\">\\r\\n            <div slot=\\\"header\\\" class=\\\"clearfix\\\">\\r\\n                <span>插件列表列表<\\/span>\\r\\n                <span style=\\\"float: right; display: none;\\\" >\\r\\n                        <span>\\r\\n                            <el-input style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" size=\\\"mini\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                        <\\/span>\\r\\n                        <span>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                        <\\/span>\\r\\n\\r\\n                    <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div class=\\\"tableToolBar\\\">\\r\\n                <span>\\r\\n                    <span class=\\\"label\\\">创建日期<\\/span>\\r\\n                    <span>\\r\\n                        <el-date-picker\\r\\n                                size=\\\"mini\\\"\\r\\n                                v-model=\\\"search.create_time\\\"\\r\\n                                value-format=\\\"yyyy\\/MM\\/dd\\\"\\r\\n                                type=\\\"daterange\\\"\\r\\n                                range-separator=\\\"至\\\"\\r\\n                                start-placeholder=\\\"开始日期\\\"\\r\\n                                end-placeholder=\\\"结束日期\\\">\\r\\n                        <\\/el-date-picker>\\r\\n                    <\\/span>\\r\\n                    <span class=\\\"label\\\">状态<\\/span>\\r\\n                    <span>\\r\\n                        <el-select size=\\\"mini\\\" v-model=\\\"search.status\\\" placeholder=\\\"选择状态\\\" style=\\\"width: 100px;\\\">\\r\\n                            <el-option\\r\\n                                    v-for=\\\"item in [{\'value\':\'\',\'label\':\'全部状态\'},{\'value\':0,\'label\':\'未启用\'},{\'value\':1,\'label\':\'已启用\'}]\\\"\\r\\n                                    :key=\\\"item.value\\\"\\r\\n                                    :label=\\\"item.label\\\"\\r\\n                                    :value=\\\"item.value\\\">\\r\\n                            <\\/el-option>\\r\\n                          <\\/el-select>\\r\\n                    <\\/span>\\r\\n                    <template v-if=\\\"flow.num\\\">\\r\\n                        <span class=\\\"label\\\">流程监控<\\/span>\\r\\n                        <span>\\r\\n                            <el-badge :value=\\\"noticeInfo.flow_watch_type_2\\\" :max=\\\"99\\\" :hidden=\\\"!noticeInfo.flow_watch_type_2\\\">\\r\\n                            <el-select size=\\\"mini\\\" v-model=\\\"search.flow_watch_type\\\" placeholder=\\\"选择类型\\\" style=\\\"width: 100px;\\\">\\r\\n                                <el-option label=\\\"全部\\\" value=\\\"\\\"><\\/el-option>\\r\\n                                <el-option label=\\\"我的\\\" :value=\\\"1\\\"><\\/el-option>\\r\\n                                <el-badge is-dot class=\\\"flow_watch_type_notice\\\" :hidden=\\\"!noticeInfo.flow_watch_type_2\\\">\\r\\n                                    <el-option label=\\\"待我处理\\\" :value=\\\"2\\\"><\\/el-option>\\r\\n                                <\\/el-badge>\\r\\n                                <el-option label=\\\"经我处理\\\" :value=\\\"3\\\"><\\/el-option>\\r\\n                              <\\/el-select>\\r\\n                            <\\/el-badge>\\r\\n                        <\\/span>\\r\\n                    <\\/template>\\r\\n                    <span class=\\\"label\\\">关键字<\\/span>\\r\\n                    <span>\\r\\n                        <el-input size=\\\"mini\\\" style=\\\"width: 120px;\\\" v-model=\\\"search.keyword\\\" placeholder=\\\"输入关键字搜索\\\" @keyup.enter.native=\\\"searchInfo\\\"\\/>\\r\\n                    <\\/span>\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" plain @click=\\\"searchInfo\\\">搜索<\\/el-button>\\r\\n                    <\\/span>\\r\\n                    <!--导出-->\\r\\n                    <span style=\\\"display: none;\\\">\\r\\n                        <el-popover\\r\\n                                v-model=\\\"output.showFieldsSelector\\\"\\r\\n                                placement=\\\"right\\\"\\r\\n                                width=\\\"180\\\"\\r\\n                                trigger=\\\"click\\\">\\r\\n                            <div class=\\\"toolbar_output_div\\\">\\r\\n                                <el-scrollbar :style=\\\"{height:output.keys.length*19.3+\'px\',maxHeight: \'300px\'}\\\">\\r\\n                                    <el-checkbox-group v-model=\\\"output.checked\\\" @change=\\\"output_checkChange\\\">\\r\\n                                        <el-checkbox :label=\\\"k\\\" v-for=\\\"(fields_str,k) in output.fieldsStr\\\" :key=\\\"k\\\" style=\\\"width: 150px;\\\">{{fields_str}}<\\/el-checkbox>\\r\\n                                    <\\/el-checkbox-group>\\r\\n                                <\\/el-scrollbar>\\r\\n                                <el-divider><\\/el-divider>\\r\\n                                <el-checkbox :indeterminate=\\\"output.isIndeterminate\\\" v-model=\\\"output.checkAll\\\" @change=\\\"output_checkAllChange\\\" style=\\\"margin-top: 5px;\\\">全选<\\/el-checkbox>\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"outputXlsx\\\" style=\\\"float: right;\\\">确定<\\/el-button>\\r\\n                            <\\/div>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"danger\\\" plain slot=\\\"reference\\\">导出<\\/el-button>\\r\\n                        <\\/el-popover>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n                <span style=\\\"float: right;\\\">\\r\\n                    <span>\\r\\n                        <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"addFirstLevelInfo\\\">新增<\\/el-button>\\r\\n                    <\\/span>\\r\\n                <\\/span>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"table\\\">\\r\\n\\r\\n                <el-table\\r\\n                        ref=\\\"table\\\"\\r\\n                        v-loading=\\\"loading.table\\\"\\r\\n                        :data=\\\"tableData\\\"\\r\\n                        :max-height=\\\"datas.tableMaxHeight\\\"\\r\\n                        :cell-style=\\\"{padding: \'8px 0\'}\\\"\\r\\n                        style=\\\"margin-bottom: 20px;\\\"\\r\\n                        row-key=\\\"id\\\"\\r\\n                        border\\r\\n                        highlight-current-row\\r\\n                        default-expand-all\\r\\n                        :tree-props=\\\"{children: \'children\', hasChildren: \'hasChildren2\'}\\\">\\r\\n\\r\\n                    <el-table-column label=\\\"序号\\\" type=\\\"index\\\" :index=\\\"calcTableIndex\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n\\r\\n                    <!--<el-table-column prop=\\\"pic\\\" label=\\\"图片\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip>-->\\r\\n                    <!--    <template slot-scope=\\\"scope\\\">-->\\r\\n                    <!--        <img v-if=\\\"scope.row.imgInfo\\\" :src=\\\"config.apiBaseUrl+scope.row.imgInfo.img_thumb_path\\\" @click=\\\"viewImg($event)\\\" style=\\\"width:100px;border-radius: 4px;cursor: pointer;\\\">-->\\r\\n                    <!--    <\\/template>-->\\r\\n                    <!--<\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"name\\\" label=\\\"名称\\\" width=\\\"150\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column v-if=\\\"flow.num\\\" prop=\\\"billInfo.now_step_name\\\" label=\\\"流程 步骤\\/状态\\\" width=\\\"200\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.billInfo.flow_status==0\\\" style=\\\"color: orange;\\\">{{scope.row.billInfo.now_step_name}}<\\/span>\\r\\n                            <span v-if=\\\"scope.row.billInfo.flow_status==1\\\" style=\\\"color: green;\\\">已批准<\\/span>\\r\\n                            <span v-if=\\\"scope.row.billInfo.flow_status==2\\\" style=\\\"color: red;\\\">已否决<\\/span>\\r\\n                            <span>({{scope.row.billInfo.now_auditor_name}})<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n\\r\\n                    <el-table-column prop=\\\"create_time\\\" label=\\\"创建时间\\\" width=\\\"180\\\" align=\\\"center\\\" show-overflow-tooltip><\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"status\\\" label=\\\"状态\\\" width=\\\"70\\\" align=\\\"center\\\" show-overflow-tooltip>\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <span v-if=\\\"scope.row.status==1\\\">已启用<\\/span>\\r\\n                            <span v-else>未启用<\\/span>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                    <el-table-column prop=\\\"sort\\\" label=\\\"排序\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n                    <!--                    <el-table-column prop=\\\"site_id\\\" label=\\\"站点ID\\\" width=\\\"100\\\" align=\\\"center\\\"><\\/el-table-column>-->\\r\\n\\r\\n                    <el-table-column prop=\\\"id\\\" label=\\\"ID\\\" width=\\\"80\\\" align=\\\"center\\\"><\\/el-table-column>\\r\\n\\r\\n                    <el-table-column label=\\\"操作\\\" width=\\\"350\\\" align=\\\"center\\\" fixed=\\\"right\\\">\\r\\n                        <template slot-scope=\\\"scope\\\">\\r\\n                            <el-badge is-dot class=\\\"detailbutton_notice\\\" :hidden=\\\"!scope.row.billInfo || !scope.row.billInfo.needMeAudit\\\">\\r\\n                                <el-button size=\\\"mini\\\" type=\\\"primary\\\" @click=\\\"viewInfo(scope.$index, scope.row)\\\">详情<\\/el-button>\\r\\n                            <\\/el-badge>\\r\\n                            <el-button size=\\\"mini\\\" type=\\\"primary\\\" v-if=\\\"isMyData(scope.row)\\\" @click=\\\"editInfo(scope.$index, scope.row)\\\">编辑<\\/el-button>\\r\\n                            <el-popconfirm title=\\\"确定删除吗？\\\" @confirm=\\\"deleteInfo(scope.$index, scope.row)\\\" style=\\\"margin-left: 10px;\\\">\\r\\n                                <el-button slot=\\\"reference\\\" size=\\\"mini\\\" type=\\\"danger\\\" v-if=\\\"isMyData(scope.row)\\\">删除<\\/el-button>\\r\\n                            <\\/el-popconfirm>\\r\\n                        <\\/template>\\r\\n                    <\\/el-table-column>\\r\\n                <\\/el-table>\\r\\n\\r\\n                <el-pagination\\r\\n                        background\\r\\n                        hide-on-single-page\\r\\n                        :page-size=\\\"pagination.pageSize\\\"\\r\\n                        :current-page.sync=\\\"pagination.currentPage\\\"\\r\\n                        @current-change=\\\"getList\\\"\\r\\n                        layout=\\\"prev, pager, next\\\"\\r\\n                        :total=\\\"pagination.total\\\">\\r\\n                <\\/el-pagination>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n            <div id=\\\"addOrEdit\\\">\\r\\n\\r\\n                <el-dialog :title=\\\"dialog.title\\\" :visible.sync=\\\"dialog.dialogFormVisible\\\" width=\\\"30%\\\" :close-on-click-modal=\\\"false\\\" @close=\\\"hideDialog\\\">\\r\\n                    <el-form :model=\\\"form\\\" :rules=\\\"rules\\\" ref=\\\"form\\\" v-loading=\\\"loading.form\\\" :label-width=\\\"dialog.formLabelWidth\\\">\\r\\n                        <el-form-item label=\\\"名称\\\" prop=\\\"name\\\">\\r\\n                            <el-input v-model=\\\"form.name\\\" autocomplete=\\\"off\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <!--<el-form-item label=\\\"封面\\\">-->\\r\\n                        <!--    <el-upload-->\\r\\n                        <!--            ref=\\\"upload\\\"-->\\r\\n                        <!--            class=\\\"uploader uploader_image\\\"-->\\r\\n                        <!--            list-type=\\\"picture-card\\\"-->\\r\\n                        <!--            :file-list=\\\"fileList\\\"-->\\r\\n                        <!--            :action=\\\"uploadUrl\\\"-->\\r\\n                        <!--            :multiple=\\\"false\\\"-->\\r\\n                        <!--            :headers=\\\"uploadHeaders\\\"-->\\r\\n                        <!--            :data=\\\"{cid: 2}\\\"-->\\r\\n                        <!--            :limit=\\\"1\\\"-->\\r\\n                        <!--            accept=\\\".jpg,.jpeg,.png,.gif,.bmp\\\"-->\\r\\n                        <!--            :before-upload=\\\"uploadBefore\\\"-->\\r\\n                        <!--            :on-success=\\\"(response, file, fileList)=>uploadSuccess(response, file, fileList)\\\"-->\\r\\n                        <!--            :on-remove=\\\"(file, fileList)=>uploadRemove(file, fileList)\\\"-->\\r\\n                        <!--            :on-error=\\\"uploadError\\\">-->\\r\\n                        <!--        <i class=\\\"el-icon-plus avatar-uploader-icon\\\"><\\/i>-->\\r\\n                        <!--    <\\/el-upload>-->\\r\\n                        <!--<\\/el-form-item>-->\\r\\n\\r\\n                        <el-form-item label=\\\"排序\\\">\\r\\n                            <el-input v-model=\\\"form.sort\\\" type=\\\"number\\\"><\\/el-input>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                        <el-form-item label=\\\"状态\\\">\\r\\n                            <el-switch v-model=\\\"form.status\\\" :active-value=\\\"1\\\" :inactive-value=\\\"0\\\"><\\/el-switch>\\r\\n                        <\\/el-form-item>\\r\\n\\r\\n                    <\\/el-form>\\r\\n                    <div slot=\\\"footer\\\" class=\\\"dialog-footer\\\">\\r\\n                        <el-button @click=\\\"hideDialog\\\">取 消<\\/el-button>\\r\\n                        <el-button type=\\\"primary\\\" @click=\\\"submitInfo\\\" :disabled=\\\"disabled.submit\\\">确 定<\\/el-button>\\r\\n                    <\\/div>\\r\\n                <\\/el-dialog>\\r\\n\\r\\n            <\\/div>\\r\\n\\r\\n            <div id=\\\"detail\\\">\\r\\n                <el-drawer title=\\\"详情\\\" :visible.sync=\\\"datas.showDetail\\\" :with-header=\\\"false\\\" direction=\\\"rtl\\\" @close=\\\"closeDetailInfo\\\" size=\\\"50%\\\">\\r\\n                    <div style=\\\"padding: 10px;\\\">\\r\\n                        <div>\\r\\n                            <detail :fields-info=\\\"datas.fieldsInfo\\\" :detail-info=\\\"datas.detailInfo\\\"><\\/detail>\\r\\n                        <\\/div>\\r\\n                        <div style=\\\"margin-top: 10px;\\\" v-if=\\\"flow.num\\\">\\r\\n                            <workflow-act ref=\\\"workflowAct\\\" @act-done=\\\"flowActDone($event)\\\" :flowstatus=\\\"flowStatus\\\"><\\/workflow-act>\\r\\n                        <\\/div>\\r\\n                    <\\/div>\\r\\n                <\\/el-drawer>\\r\\n            <\\/div>\\r\\n\\r\\n\\r\\n        <\\/el-card>\\r\\n\\r\\n    <\\/el-main>\\r\\n\\r\\n\\r\\n<\\/el-container>\\r\\n\\r\\n\\r\\n<script>\\r\\n\\r\\n    var app=new Vue({\\r\\n        el: \'#app\',\\r\\n        components: {\\r\\n            \\/\\/ \'workflow-act\': vue_components(\'workflowAct\'),\\r\\n            \'detail\':vue_components(\'listPageDetail\'),\\r\\n        },\\r\\n        data(){\\r\\n            let data={\\r\\n                datas:{\\r\\n                    tableName:\'U2FsdGVkX1\\/vJXE5zNPV2b1CyUN4ELdHgsPjQlLRCWU=\',\\r\\n                    tableMaxHeight:parent.document.getElementById(\'LAY_app_body\').clientHeight-207,\\r\\n                    showDetail:false,\\r\\n                    detailInfo:{},\\r\\n                    fieldsInfo:[],\\r\\n                },\\r\\n                loading: {\\r\\n                    table: true,\\r\\n                    form: false\\r\\n                },\\r\\n                disabled: {\\r\\n                    submit: false\\r\\n                },\\r\\n                \\/\\/ logoUrl: \'\',\\r\\n                tableData: [],\\r\\n                pagination: {\\r\\n                    total: 0,\\r\\n                    currentPage: 1,\\r\\n                    pageSize: 10\\r\\n                },\\r\\n                search:{\\r\\n                    flow_watch_type:\'\'\\r\\n                },\\r\\n                form: {\\r\\n                    id: 0,\\r\\n                    name: \'\'\\r\\n                },\\r\\n                flow: {num:\'\'},\\r\\n                flowStatus:{},\\r\\n                noticeInfo:{},\\r\\n                rules: {\\r\\n                    name:[{required: true, message: \'请输入名称\', trigger: \'blur\'}],\\r\\n                },\\r\\n                dialog: {\\r\\n                    title:\'\',\\r\\n                    dialogFormVisible: false,\\r\\n                    formLabelWidth: \'80px\'\\r\\n                },\\r\\n                mode: \'\', \\/\\/ add，update\\r\\n                apis: {\\r\\n                    getFields: \'admin\\/PublicApi\\/getTableFieldsInfo\',\\r\\n                    getList: \'admin\\/Addons\\/getList\',\\r\\n                    saveInfo: {add:\'admin\\/Addons\\/addInfo\',update:\'admin\\/Addons\\/updateInfo\'},\\r\\n                    deleteInfo: \\\"admin\\/Addons\\/deleteInfo\\\",\\r\\n                    getFlowInfo: \\\"admin\\/WorkFlow\\/getFlowInfo\\\",\\r\\n                    getFlowStatus: \\\"admin\\/WorkFlow\\/getFlowStatus\\\",\\r\\n                },\\r\\n                uploadHeaders:{token:getToken()},\\r\\n                config: config,\\r\\n                uploadUrl: config.apiBaseUrl + \'\\/admin\\/Upload\\/uploadFileAjax\',\\r\\n                fileList:[],\\r\\n                output:{\\r\\n                    showFieldsSelector: false,\\r\\n                    keys:[],\\r\\n                    checked:[],\\r\\n                    fields:[\\\"index\\\",\\\"id\\\",\\\"name\\\",\\\"create_time\\\"],\\r\\n                    fieldsStr:[\\\"序号\\\",\\\"ID\\\",\\\"名称\\\",\\\"创建时间\\\"],\\r\\n                    isIndeterminate: false,\\r\\n                    checkAll: true\\r\\n                },\\r\\n\\r\\n            };\\r\\n            data.output.checked=data.output.keys=data.output.fieldsStr.map((v,k)=>{return k;});\\r\\n            return data;\\r\\n\\r\\n        },\\r\\n        mounted(){\\r\\n            this.onMounted();\\r\\n        },\\r\\n        methods:{\\r\\n\\r\\n            \\/************************************ 页面渲染完成后执行操作 ************************************\\/\\r\\n            onMounted: listpage_afterRendering.onMounted,\\r\\n            initSearch: listpage_afterRendering.initSearch,\\r\\n\\r\\n            \\/************************************ 普通方法 ************************************\\/\\r\\n            viewImg: listpage_common.viewImg,\\r\\n            calcTableIndex: listpage_common.calcTableIndex,\\r\\n            hasActAuth: listpage_common.hasActAuth,\\r\\n            hasRoleAuth: listpage_common.hasRoleAuth,\\r\\n            timestampToTime: listpage_common.timestampToTime,\\r\\n            isMyData: listpage_common.isMyData,\\r\\n\\r\\n            \\/************************************ 模态框 ************************************\\/\\r\\n            hideDialog: listpage_formDialog.hideDialog,\\r\\n\\r\\n            \\/************************************ 查询 ************************************\\/\\r\\n            getList: listpage_query.getList,\\r\\n            searchInfo: listpage_query.searchInfo,\\r\\n\\r\\n            \\/************************************ 导出 ************************************\\/\\r\\n            output_checkAllChange: listpage_output.output_checkAllChange,\\r\\n            output_checkChange: listpage_output.output_checkChange,\\r\\n            outputXlsx: listpage_output.outputXlsx,\\r\\n\\r\\n            \\/************************************ 添加、编辑、删除 ************************************\\/\\r\\n            editInfo: listpage_formActions.editInfo,\\r\\n            deleteInfo: listpage_formActions.deleteInfo,\\r\\n            addChildInfo: listpage_formActions.addChildInfo,\\r\\n            addFirstLevelInfo: listpage_formActions.addFirstLevelInfo,\\r\\n            submitInfo: listpage_formActions.submitInfo,\\r\\n\\r\\n            \\/************************************ 上传 ************************************\\/\\r\\n            uploadBefore: listpage_upload.uploadBefore,\\r\\n            uploadSuccess: listpage_upload.uploadSuccess,\\r\\n            uploadError: listpage_upload.uploadError,\\r\\n            uploadRemove: listpage_upload.uploadRemove,\\r\\n\\r\\n            \\/************************************ 查看详情、流程操作 ************************************\\/\\r\\n            getInfoFields:listpage_flow.getInfoFields,\\r\\n            viewInfo:listpage_flow.viewInfo,\\r\\n            closeDetailInfo:listpage_flow.closeDetailInfo,\\r\\n            getFlowInfo:listpage_flow.getFlowInfo,\\r\\n            getFlowStatus:listpage_flow.getFlowStatus,\\r\\n            flowActDone:listpage_flow.flowActDone,\\r\\n\\r\\n            \\/************************************ 详情页 ************************************\\/\\r\\n            initMapTimer:listpage_detail_map.initMapTimer,\\r\\n            initMap:listpage_detail_map.initMap,\\r\\n\\r\\n            \\/************************************ 访问其它接口 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n            \\/************************************ 页面上的方法 ************************************\\/\\r\\n\\r\\n\\r\\n\\r\\n        }\\r\\n    })\\r\\n\\r\\n\\r\\n\\r\\n<\\/script>\\r\\n\\r\\n\\r\\n\\r\\n<\\/body>\\r\\n<\\/html>\"}]', '{\"table\":\"a_addons\",\"sql\":\"CREATE TABLE `a_addons`  (\\r\\n  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT \'ID|number|\',\\r\\n  `site_id` int(11) NOT NULL COMMENT \'站点id|number|\',\\r\\n  `uid` int(11) NOT NULL COMMENT \'uid|number|\',\\r\\n  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT \'名称|text|\',\\r\\n  `pid` int(11) NULL DEFAULT 0 COMMENT \'父级id|number|\',\\r\\n  `level` int(11) NULL DEFAULT 1 COMMENT \'层级|number|\',\\r\\n  `sort` int(11) NULL DEFAULT 99 COMMENT \'排序|number|\',\\r\\n  `flow_status` tinyint(2) NULL DEFAULT 0 COMMENT \'流程结果|radio|{\\\"0\\\":\\\"审核中\\\",\\\"1\\\":\\\"通过\\\",\\\"2\\\":\\\"未通过\\\"}\',\\r\\n  `status` tinyint(2) NOT NULL DEFAULT 1 COMMENT \'状态|switch|{\\\"0\\\":\\\"已禁用\\\",\\\"1\\\":\\\"已启用\\\"}\',\\r\\n  `create_time` int(11) NULL DEFAULT NULL COMMENT \'创建时间|timestamp|\',\\r\\n  `update_time` int(11) NULL DEFAULT NULL COMMENT \'更新时间|timestamp|\',\\r\\n  `delete_time` int(11) NULL DEFAULT NULL COMMENT \'删除时间|timestamp|\',\\r\\n  PRIMARY KEY (`id`) USING BTREE,\\r\\n  INDEX `site_id`(`site_id`) USING BTREE,\\r\\n  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,\\r\\n  INDEX `delete_time`(`delete_time`) USING BTREE,\\r\\n  INDEX `status`(`status`) USING BTREE\\r\\n) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = \'插件列表表\' ROW_FORMAT = Compact;\"}', '{\"ids\":[107,108,109,110,111,112],\"rules\":[{\"module\":\"admin\",\"icon\":\"\",\"pid\":106,\"sort\":1,\"controller\":\"Addons\",\"name\":\"插件列表\",\"show\":1,\"verify\":1,\"level\":2,\"href\":\"views\\/addons\\/addonsList.html\",\"status\":1,\"create_time\":1690263690},[{\"name\":\"获取插件列表列表\",\"module\":\"admin\",\"controller\":\"Addons\",\"act_name\":\"\",\"action\":\"getList\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":1,\"status\":1,\"create_time\":1690263690},{\"name\":\"新增插件列表信息\",\"module\":\"admin\",\"controller\":\"Addons\",\"act_name\":\"\",\"action\":\"addInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":2,\"status\":1,\"create_time\":1690263690},{\"name\":\"更新插件列表信息\",\"module\":\"admin\",\"controller\":\"Addons\",\"act_name\":\"\",\"action\":\"updateInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":3,\"status\":1,\"create_time\":1690263690},{\"name\":\"删除插件列表信息\",\"module\":\"admin\",\"controller\":\"Addons\",\"act_name\":\"\",\"action\":\"deleteInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":4,\"status\":1,\"create_time\":1690263690},{\"name\":\"获取插件列表信息\",\"module\":\"admin\",\"controller\":\"Addons\",\"act_name\":\"\",\"action\":\"getInfo\",\"show\":0,\"verify\":1,\"level\":3,\"sort\":5,\"status\":1,\"create_time\":1690263690}]]}', '{\"file\":[\"..\\/app\\/admin\\/controller\\/Addons.php\",\"..\\/app\\/admin\\/model\\/Addons.php\",\"..\\/app\\/admin\\/service\\/Addons.php\",\".\\/admin\\/views\\/addons\\/addonsList.html\"],\"rule\":[107,108,109,110,111,112]}', 1, 1690263690);

-- ----------------------------
-- Table structure for a_dept
-- ----------------------------
DROP TABLE IF EXISTS `a_dept`;
CREATE TABLE `a_dept`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `manager_id` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '主管的id，可多人',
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
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '部门表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_dept
-- ----------------------------
INSERT INTO `a_dept` VALUES (1, 2, 1, 'XXX公司', '2', 0, 1, 99, 1, 1660698809, 1662197000, NULL);
INSERT INTO `a_dept` VALUES (2, 2, 1, '采购部', '2', 1, 2, 1, 1, 1660698816, 1662194477, NULL);
INSERT INTO `a_dept` VALUES (3, 2, 1, '行政部', '8,1', 1, 2, 2, 1, 1660698824, 1662193361, NULL);
INSERT INTO `a_dept` VALUES (4, 2, 2, '技术部', '6', 1, 2, 3, 1, 1662196740, 1662196946, NULL);

-- ----------------------------
-- Table structure for a_dict
-- ----------------------------
DROP TABLE IF EXISTS `a_dict`;
CREATE TABLE `a_dict`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据名称',
  `code` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据编号或编码',
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据值',
  `pid` int(11) NULL DEFAULT NULL COMMENT '上级id',
  `parent_value` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '上级数据值',
  `sort` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '排序',
  `level` int(11) NULL DEFAULT NULL COMMENT '层级',
  `note` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `status` tinyint(3) NULL DEFAULT 1 COMMENT '状态 0,1',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '数据字典表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_dict
-- ----------------------------
INSERT INTO `a_dict` VALUES (1, '类型管理', 'typeManage', NULL, 0, NULL, '0', 1, '', 1, 1640162052, 1640307163, NULL);
INSERT INTO `a_dict` VALUES (2, '图片管理', 'typeManage_imagesManage', NULL, 1, NULL, '1', 1, '轮播、页面背景图等图片用途类型', 1, 1640162118, NULL, NULL);
INSERT INTO `a_dict` VALUES (3, '轮播', '', '1', 2, NULL, '1', 2, NULL, 1, 1640162711, 1641957652, NULL);
INSERT INTO `a_dict` VALUES (4, '系统设置', 'sysSetting', NULL, 0, NULL, '0', 1, NULL, 1, 1641452062, 1641452062, NULL);
INSERT INTO `a_dict` VALUES (5, '系统界面', 'sysSetting_UI', NULL, 4, NULL, '1', 2, NULL, 1, 1641452134, 1641452165, NULL);
INSERT INTO `a_dict` VALUES (6, 'iconfont图标集', 'sysSetting_UI_iconfont', '/static/common/ui/iconfont/iconfont.css', 5, NULL, '1', 3, NULL, 1, 1641452223, 1643123753, NULL);
INSERT INTO `a_dict` VALUES (7, '飘窗', NULL, '2', 2, NULL, '2', 2, NULL, 1, 1641965948, 1641965948, NULL);

-- ----------------------------
-- Table structure for a_flow_audit
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_audit`;
CREATE TABLE `a_flow_audit`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `flow_id` int(11) NULL DEFAULT NULL,
  `bill_id` int(11) NULL DEFAULT NULL,
  `step_id` int(11) NULL DEFAULT NULL,
  `step_count` int(11) NULL DEFAULT NULL,
  `opt_id` int(11) NULL DEFAULT NULL COMMENT '当前操作人',
  `opt_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `act_type` tinyint(2) NULL DEFAULT NULL COMMENT '0：提交\r\n1：下一步（放行）\r\n2：撤回到上一步\r\n3：批准\r\n4：否决',
  `act_type_text` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `act_result` tinyint(2) NULL DEFAULT NULL COMMENT '当前操作结果',
  `act_result_text` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `auditor_id` int(11) NULL DEFAULT NULL COMMENT '下一步接收人',
  `auditor_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `auditor_status` tinyint(2) NULL DEFAULT 0 COMMENT '接收人状态\r\n0：未操作\r\n1：已操作\r\n2：取消',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_audit
-- ----------------------------
INSERT INTO `a_flow_audit` VALUES (1, 2, 1, 1, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1660989323, 1660989360, NULL);
INSERT INTO `a_flow_audit` VALUES (2, 2, 1, 1, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'c2', 1, 1660989360, 1660989379, NULL);
INSERT INTO `a_flow_audit` VALUES (3, 2, 1, 1, 2, 2, 6, 'c2', 2, '撤回到上一步', 1, '成功', 2, '管理员', 1, 1660989379, 1660989402, NULL);
INSERT INTO `a_flow_audit` VALUES (4, 2, 1, 1, 1, 3, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'c2', 1, 1660989402, 1660989431, NULL);
INSERT INTO `a_flow_audit` VALUES (5, 2, 1, 1, 2, 4, 6, 'c2', 1, '下一步（放行）', 1, '成功', 7, 'cc', 1, 1660989431, 1660989742, NULL);
INSERT INTO `a_flow_audit` VALUES (6, 2, 1, 1, 3, 5, 7, 'cc', 3, '批准', 1, '成功', 7, 'cc', 1, 1660989742, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (7, 1, 1, 2, 0, 0, 1, '超级管理员', 0, '提交', 1, '成功', 2, '管理员', 0, 1661323634, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (8, 2, 1, 2, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'c2', 1, 1661331610, 1661583855, NULL);
INSERT INTO `a_flow_audit` VALUES (9, 2, 1, 3, 0, 0, 2, '管理员', 0, '提交', 1, '成功', 2, '管理员', 1, 1661388972, 1661589948, NULL);
INSERT INTO `a_flow_audit` VALUES (10, 2, 1, 2, 2, 2, 6, 'adminc2', 1, '下一步（放行）', 1, '成功', 7, 'cc', 1, 1661583855, 1661585056, NULL);
INSERT INTO `a_flow_audit` VALUES (11, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584476, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (12, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584500, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (13, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584607, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (14, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584672, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (15, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584714, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (16, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584728, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (17, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661584984, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (18, 2, 1, 2, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661585056, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (19, 1, 1, 4, 0, 0, 1, '超级管理员', 0, '提交', 1, '成功', 2, '管理员', 0, 1661585605, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (20, 2, 1, 4, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661585810, 1661588843, NULL);
INSERT INTO `a_flow_audit` VALUES (21, 2, 1, 4, 2, 2, 6, 'adminc2', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 1, 1661588843, 1661588968, NULL);
INSERT INTO `a_flow_audit` VALUES (22, 2, 1, 4, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661588968, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (23, 2, 1, 5, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661589818, 1661590064, NULL);
INSERT INTO `a_flow_audit` VALUES (24, 2, 1, 3, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661589948, 1661590456, NULL);
INSERT INTO `a_flow_audit` VALUES (25, 2, 1, 5, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661590064, 1661590135, NULL);
INSERT INTO `a_flow_audit` VALUES (26, 2, 1, 5, 2, 2, 6, 'adminc2', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 1, 1661590135, 1661590177, NULL);
INSERT INTO `a_flow_audit` VALUES (27, 2, 1, 5, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661590177, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (28, 2, 1, 3, 2, 2, 6, 'adminc2', 2, '撤回到上一步', 1, '成功', 2, '管理员', 1, 1661590456, 1661590550, NULL);
INSERT INTO `a_flow_audit` VALUES (29, 2, 1, 3, 1, 3, 2, '管理员', 2, '撤回到上一步', 1, '成功', 6, 'adminc2', 1, 1661590550, 1661590600, NULL);
INSERT INTO `a_flow_audit` VALUES (30, 2, 1, 3, 2, 4, 6, 'adminc2', 2, '撤回到上一步', 1, '成功', 2, '管理员', 1, 1661590600, 1661590836, NULL);
INSERT INTO `a_flow_audit` VALUES (31, 2, 1, 3, 1, 5, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661590836, 1661590869, NULL);
INSERT INTO `a_flow_audit` VALUES (32, 2, 1, 3, 2, 6, 6, 'adminc2', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 1, 1661590869, 1661590896, NULL);
INSERT INTO `a_flow_audit` VALUES (33, 2, 1, 3, 3, 7, 7, 'admincc', 4, '否决', 1, '成功', 7, 'admincc', 1, 1661590896, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (34, 2, 1, 6, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661591070, 1661592491, NULL);
INSERT INTO `a_flow_audit` VALUES (35, 2, 1, 6, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661592491, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (36, 2, 1, 6, 0, 1, 8, 'test123', 0, '提交', 1, '成功', 8, 'test123', 0, 1661597189, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (37, 2, 1, 7, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661597591, 1661597601, NULL);
INSERT INTO `a_flow_audit` VALUES (38, 2, 1, 7, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661597601, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (39, 2, 1, 7, 0, 2, 8, 'test123', 0, '提交', 1, '成功', 8, 'test123', 0, 1661597651, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (40, 2, 1, 8, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661597974, 1661598009, NULL);
INSERT INTO `a_flow_audit` VALUES (41, 2, 1, 8, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661598009, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (42, 2, 1, 8, 0, 2, 8, 'test123', 0, '提交', 1, '成功', 8, 'test123', 0, 1661598041, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (43, 2, 1, 9, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661598260, 1661598274, NULL);
INSERT INTO `a_flow_audit` VALUES (44, 2, 1, 9, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661598274, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (45, 2, 1, 9, 0, 2, 8, 'test123', 0, '提交', 1, '成功', 8, 'test123', 0, 1661598288, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (46, 2, 1, 10, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661598992, 1661599001, NULL);
INSERT INTO `a_flow_audit` VALUES (47, 2, 1, 10, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661599001, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (48, 2, 1, 10, 0, 3, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 0, 1661599083, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (49, 2, 1, 11, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661599172, 1661599217, NULL);
INSERT INTO `a_flow_audit` VALUES (50, 2, 1, 11, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661599217, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (51, 2, 1, 11, 0, 2, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661599231, 1661599274, NULL);
INSERT INTO `a_flow_audit` VALUES (52, 2, 1, 11, 1, 3, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661599274, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (53, 2, 1, 11, 0, 4, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661599282, 1661599761, NULL);
INSERT INTO `a_flow_audit` VALUES (54, 2, 1, 11, 1, 5, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661599761, 1661599814, NULL);
INSERT INTO `a_flow_audit` VALUES (55, 2, 1, 12, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661599779, 1661734837, NULL);
INSERT INTO `a_flow_audit` VALUES (56, 2, 1, 11, 2, 6, 6, 'adminc2', 2, '撤回到上一步', 1, '成功', 2, '管理员', 1, 1661599814, 1661599843, NULL);
INSERT INTO `a_flow_audit` VALUES (57, 2, 1, 11, 1, 7, 2, '管理员', 2, '撤回到上一步', 1, '成功', 6, 'adminc2', 0, 1661599843, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (58, 2, 1, 12, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661734837, 1661734881, NULL);
INSERT INTO `a_flow_audit` VALUES (59, 2, 1, 12, 2, 2, 6, 'adminc2', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 1, 1661734881, 1661738507, NULL);
INSERT INTO `a_flow_audit` VALUES (60, 2, 1, 12, 3, 3, 7, 'admincc', 3, '批准', 1, '成功', 7, 'admincc', 1, 1661738507, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (61, 2, 1, 13, 0, 0, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661742088, 1661742946, NULL);
INSERT INTO `a_flow_audit` VALUES (62, 2, 1, 13, 1, 1, 2, '管理员', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661742946, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (63, 2, 1, 13, 0, 2, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661742961, 1661742970, NULL);
INSERT INTO `a_flow_audit` VALUES (64, 2, 1, 13, 1, 3, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 1, 1661742970, 1661742993, NULL);
INSERT INTO `a_flow_audit` VALUES (65, 2, 1, 13, 2, 4, 6, 'adminc2', 2, '撤回到上一步', 1, '成功', 8, 'test123', 0, 1661742993, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (66, 2, 1, 13, 0, 5, 8, 'test123', 0, '提交', 1, '成功', 2, '管理员', 1, 1661743044, 1661743067, NULL);
INSERT INTO `a_flow_audit` VALUES (67, 2, 1, 13, 1, 6, 2, '管理员', 1, '下一步（放行）', 1, '成功', 6, 'adminc2', 0, 1661743067, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (68, 2, 1, 14, 0, 0, 2, '管理员', 0, '提交', 1, '成功', 2, '管理员', 0, 1662533893, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (69, 1, 1, 15, 0, 0, 1, '超级管理员', 0, '提交', 1, '成功', 2, '管理员', 0, 1689156392, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (70, 2, 1, 15, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689216568, 1689216686, NULL);
INSERT INTO `a_flow_audit` VALUES (71, 2, 1, 15, 1, 1, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689216568, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (72, 2, 1, 15, 5, 2, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689216686, 1689216936, NULL);
INSERT INTO `a_flow_audit` VALUES (73, 2, 1, 15, 1, 3, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689216936, 1689216950, NULL);
INSERT INTO `a_flow_audit` VALUES (74, 2, 1, 15, 1, 3, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689216936, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (75, 2, 1, 15, 5, 4, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689216950, 1689216986, NULL);
INSERT INTO `a_flow_audit` VALUES (76, 2, 1, 15, 1, 5, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689216986, 1689217010, NULL);
INSERT INTO `a_flow_audit` VALUES (77, 2, 1, 15, 1, 5, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689216986, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (78, 2, 1, 15, 5, 6, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689217010, 1689217866, NULL);
INSERT INTO `a_flow_audit` VALUES (79, 2, 1, 15, 1, 7, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689217866, 1689217881, NULL);
INSERT INTO `a_flow_audit` VALUES (80, 2, 1, 15, 1, 7, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689217866, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (81, 2, 1, 15, 5, 8, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689217881, 1689296110, NULL);
INSERT INTO `a_flow_audit` VALUES (82, 2, 1, 15, 1, 9, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689296110, 1689303044, NULL);
INSERT INTO `a_flow_audit` VALUES (83, 2, 1, 15, 1, 9, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689296110, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (84, 2, 1, 15, 5, 10, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689303044, 1689315117, NULL);
INSERT INTO `a_flow_audit` VALUES (85, 2, 1, 15, 1, 11, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689315117, 1689416172, NULL);
INSERT INTO `a_flow_audit` VALUES (86, 2, 1, 15, 1, 11, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689315117, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (87, 2, 1, 15, 5, 12, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 1, 1689416172, 1689416436, NULL);
INSERT INTO `a_flow_audit` VALUES (94, 2, 1, 15, 1, 13, 2, '管理员', 1, '下一步（放行）', 1, '成功', 8, 'test123', 1, 1689416436, 1689558111, NULL);
INSERT INTO `a_flow_audit` VALUES (95, 2, 1, 15, 1, 13, 2, '管理员', 1, '下一步（放行）', 1, '成功', 7, 'admincc', 0, 1689416436, NULL, NULL);
INSERT INTO `a_flow_audit` VALUES (96, 2, 1, 15, 5, 14, 8, 'test123', 2, '退回', 1, '成功', 2, '管理员', 0, 1689558111, NULL, NULL);

-- ----------------------------
-- Table structure for a_flow_auditor_group
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_auditor_group`;
CREATE TABLE `a_flow_auditor_group`  (
  `id` int(11) NOT NULL,
  `site_id` int(11) NULL DEFAULT NULL,
  `num` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `auditor_list` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for a_flow_bill
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_bill`;
CREATE TABLE `a_flow_bill`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `bill_num` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单据号',
  `flow_id` int(11) NULL DEFAULT NULL COMMENT '流程id',
  `flow_num` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '流程编码',
  `flow_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '流程名称',
  `table_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `data_id` int(11) NULL DEFAULT NULL COMMENT '表行id',
  `uid` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `u_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户姓名',
  `u_deptid` int(11) NULL DEFAULT NULL COMMENT '用户单位id',
  `u_deptname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户单位名称',
  `now_step_id` int(11) NULL DEFAULT NULL COMMENT '现在步骤id',
  `now_step_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '现在步骤的名称',
  `step_count` int(11) NULL DEFAULT NULL COMMENT '第几轮步骤',
  `now_auditor_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '现在审核人员id，多个用英文逗号分隔',
  `now_auditor_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '现在审核的人员',
  `opt_dt` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作时的年月日，好像没什么作用',
  `flow_status` tinyint(2) NULL DEFAULT 0 COMMENT '0未完成，1通过，2未通过',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_bill
-- ----------------------------
INSERT INTO `a_flow_bill` VALUES (2, 2, 'FlowDemo-20220824144714269-6h0g', 1, 'FlowDemo', '测试demo', 'flow_demo', 26, 1, '超级管理员', 1, 'XXX公司', 3, '总经理审核', 2, '7', 'cc', '2022-08-24', 1, 1661323634, 1661585056, NULL);
INSERT INTO `a_flow_bill` VALUES (3, 2, 'FlowDemo-20220825085612502-4pm0', 1, 'FlowDemo', '测试demo', 'flow_demo', 30, 2, '管理员', 3, '行政部', 3, '总经理审核', 6, '7', 'admincc', '2022-08-25', 2, 1661388972, 1661590896, NULL);
INSERT INTO `a_flow_bill` VALUES (4, 2, 'FlowDemo-20220827153325333-9kzp', 1, 'FlowDemo', '测试demo', 'flow_demo', 31, 2, '超级管理员', 1, 'XXX公司', 3, '总经理审核', 2, '7', 'admincc', '2022-08-27', 1, 1661585605, 1661588968, NULL);
INSERT INTO `a_flow_bill` VALUES (5, 2, 'FlowDemo-20220827164338344-qxzo', 1, 'FlowDemo', '测试demo', 'flow_demo', 32, 8, 'test123', 2, '采购部', 3, '总经理审核', 2, '7', 'admincc', '2022-08-27', 1, 1661589818, 1661590177, NULL);
INSERT INTO `a_flow_bill` VALUES (11, 2, 'FlowDemo-20220827191932623-uxo7', 1, 'FlowDemo', '测试demo', 'flow_demo', 39, 8, 'test123', 2, '采购部', 2, '副总经理审核', 7, '6', 'adminc2', '2022-08-27', 0, 1661599172, 1661599843, NULL);
INSERT INTO `a_flow_bill` VALUES (12, 2, 'FlowDemo-20220827192939045-sy98', 1, 'FlowDemo', '测试demo', 'flow_demo', 40, 8, 'test123', 2, '采购部', 3, '总经理审核', 2, '7', 'admincc', '2022-08-27', 1, 1661599779, 1661738507, NULL);
INSERT INTO `a_flow_bill` VALUES (13, 2, 'FlowDemo-20220829110128864-2njd', 1, 'FlowDemo', '测试demo', 'flow_demo', 41, 8, 'test123', 2, '采购部', 2, '副总经理审核', 6, '6', 'adminc2', '2022-08-29', 0, 1661742088, 1661743067, NULL);
INSERT INTO `a_flow_bill` VALUES (14, 2, 'FlowDemo-20220907145813201-19pg', 1, 'FlowDemo', '测试demo', 'flow_demo', 42, 2, '管理员', 2, '采购部', 1, '部门经理审核3', 0, '2', '管理员', '2022-09-07', 0, 1662533893, NULL, NULL);
INSERT INTO `a_flow_bill` VALUES (15, 2, 'FlowDemo-20230712180632749-jyug', 1, 'FlowDemo', '测试demo', 'flow_demo', 66, 1, '超级管理员', 1, 'XXX公司', 1, '部门经理审核3', 14, '2', '管理员', '2023-07-12', 0, 1689156392, 1689558111, NULL);

-- ----------------------------
-- Table structure for a_flow_demo
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_demo`;
CREATE TABLE `a_flow_demo`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID|number|',
  `site_id` int(11) NOT NULL COMMENT '站点id|number|',
  `uid` int(11) NOT NULL COMMENT '用户id|number|',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称|text|',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容|text|',
  `pid` int(11) NULL DEFAULT 0 COMMENT '父级id|number|',
  `level` int(11) NULL DEFAULT 1 COMMENT '层级|number|',
  `sort` int(11) NULL DEFAULT 99 COMMENT '排序|number|',
  `flow_status` tinyint(3) NULL DEFAULT 0 COMMENT '流程结果|radio|{\"0\":\"审核中\",\"1\":\"通过\",\"2\":\"未通过\"}',
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '状态|switch|{\"0\":\"停用\",\"1\":\"启用\"}',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间|timestamp|',
  `update_time` int(11) NULL DEFAULT NULL COMMENT '更新时间|timestamp|',
  `delete_time` int(11) NULL DEFAULT NULL COMMENT '删除时间|timestamp|',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,
  INDEX `delete_time`(`delete_time`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '流程demo表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_demo
-- ----------------------------
INSERT INTO `a_flow_demo` VALUES (1, 1, 1, '测试1', NULL, 0, 1, 99, 0, 1, 1661311793, 1661322543, 123);
INSERT INTO `a_flow_demo` VALUES (26, 2, 2, '测试流程1', NULL, 0, 1, 99, 1, 1, 1661323634, 1661734706, NULL);
INSERT INTO `a_flow_demo` VALUES (30, 2, 2, '测试流程2', NULL, 0, 1, 99, 2, 1, 1661388972, 1661590896, NULL);
INSERT INTO `a_flow_demo` VALUES (31, 2, 2, '购车让利', NULL, 0, 1, 99, 1, 1, 1661585605, 1661588968, NULL);
INSERT INTO `a_flow_demo` VALUES (32, 2, 8, '合同优惠', NULL, 0, 1, 99, 1, 1, 1661589818, 1661590177, NULL);
INSERT INTO `a_flow_demo` VALUES (39, 2, 8, '测试撤回666', '222123', 0, 1, 99, 0, 1, 1661599172, 1661599739, NULL);
INSERT INTO `a_flow_demo` VALUES (40, 2, 8, '测试1', '123123123', 0, 1, 99, 1, 1, 1661599779, 1661738507, NULL);
INSERT INTO `a_flow_demo` VALUES (41, 2, 8, '测试2', '啊啊啊', 0, 1, 99, 0, 1, 1661742088, 1661743044, NULL);
INSERT INTO `a_flow_demo` VALUES (42, 2, 2, 'test AES', 'U2FsdGVkX19s5axP3txlral4DgNQDVf1McsaK/mAM1dfQ4ad1OzMm2F2Y+3c3P6P', 0, 1, 99, 0, 1, 1662533893, 1688197658, NULL);
INSERT INTO `a_flow_demo` VALUES (66, 2, 1, '随便谁审核', 'U2FsdGVkX19d7O7ooszxSj3oRKWkrIeZmtNStY4oVDI=', 0, 1, 99, 0, 1, 1689156392, 1689156488, NULL);

-- ----------------------------
-- Table structure for a_flow_demo1
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_demo1`;
CREATE TABLE `a_flow_demo1`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID|number|',
  `site_id` int(11) NOT NULL COMMENT '站点id|number|',
  `uid` int(11) NOT NULL COMMENT '用户id|number|',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称|text|',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容|text|',
  `pid` int(11) NULL DEFAULT 0 COMMENT '父级id|number|',
  `level` int(11) NULL DEFAULT 1 COMMENT '层级|number|',
  `sort` int(11) NULL DEFAULT 99 COMMENT '排序|number|',
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '状态|checkbox|{\"0\":\"停用\",\"1\":\"启用\"}',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间|timestamp|',
  `update_time` int(11) NULL DEFAULT NULL COMMENT '更新时间|timestamp|',
  `delete_time` int(11) NULL DEFAULT NULL COMMENT '删除时间|timestamp|',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `siteid_uid`(`site_id`, `uid`) USING BTREE,
  INDEX `delete_time`(`delete_time`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 43 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '流程demo表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_demo1
-- ----------------------------
INSERT INTO `a_flow_demo1` VALUES (1, 1, 1, '测试1', NULL, 0, 1, 99, 0, 1, 1661311793, 1661322543);
INSERT INTO `a_flow_demo1` VALUES (26, 2, 2, '测试流程1', NULL, 0, 1, 99, 1, 1, 1661323634, 1661734706);
INSERT INTO `a_flow_demo1` VALUES (30, 2, 2, '测试流程2', NULL, 0, 1, 99, 2, 1, 1661388972, 1661590896);
INSERT INTO `a_flow_demo1` VALUES (31, 2, 2, '购车让利', NULL, 0, 1, 99, 1, 1, 1661585605, 1661588968);
INSERT INTO `a_flow_demo1` VALUES (32, 2, 8, '合同优惠', NULL, 0, 1, 99, 1, 1, 1661589818, 1661590177);
INSERT INTO `a_flow_demo1` VALUES (39, 2, 8, '测试撤回666', '222123', 0, 1, 99, 0, 1, 1661599172, 1661599739);
INSERT INTO `a_flow_demo1` VALUES (40, 2, 8, '测试1', '123123123', 0, 1, 99, 1, 1, 1661599779, 1661738507);
INSERT INTO `a_flow_demo1` VALUES (41, 2, 8, '测试2', '啊啊啊', 0, 1, 99, 0, 1, 1661742088, 1661743044);
INSERT INTO `a_flow_demo1` VALUES (42, 2, 2, 'test AES', 'U2FsdGVkX1/gELDwXgl6frU/BWytlHby8MN3Fz/b/Eo=', 0, 1, 99, 0, 1, 1662533893, 1662534876);

-- ----------------------------
-- Table structure for a_flow_list
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_list`;
CREATE TABLE `a_flow_list`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `num` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '编号，不可更改，必须包含字母',
  `table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bill_num_rule` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'num-Ymd-rand',
  `mode` tinyint(2) NULL DEFAULT NULL COMMENT '1自由流程；2顺序流程',
  `pid` int(11) NULL DEFAULT 0,
  `level` int(11) NULL DEFAULT 1,
  `sort` int(11) NULL DEFAULT 99,
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_list
-- ----------------------------
INSERT INTO `a_flow_list` VALUES (1, 2, NULL, '测试demo', 'FlowDemo', 'flow_demo', 'num-Ymd-rand', 2, 0, 1, 99, 1, 1661139871, 1661311707, NULL);
INSERT INTO `a_flow_list` VALUES (2, 1, 1, '使用公章', 'gongzhang', 'gongzhang_flow', 'num-Ydm-rand', 2, 0, 1, 99, 1, 1661162440, 1661311721, 123);

-- ----------------------------
-- Table structure for a_flow_log
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_log`;
CREATE TABLE `a_flow_log`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL COMMENT '操作人',
  `u_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作人昵称',
  `flow_id` int(11) NULL DEFAULT NULL,
  `audit_ids` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '审核员记录id列表，多个用英文逗号分隔',
  `bill_id` int(11) NULL DEFAULT NULL COMMENT 'bill表id',
  `act_type` tinyint(2) NULL DEFAULT NULL,
  `act_type_text` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `act_result` tinyint(2) NULL DEFAULT NULL,
  `act_result_text` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `step_id` int(11) NULL DEFAULT NULL,
  `step_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `step_count` int(11) NULL DEFAULT NULL,
  `audit_form` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `ip` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 87 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_log
-- ----------------------------
INSERT INTO `a_flow_log` VALUES (1, 2, 8, 'test123', 1, '', 1, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1660989323, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (2, 2, 2, '管理员', 1, '2', 1, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核', 1, '{\"note\":{\"name\":\"意见\",\"value\":\"同意\"}}', '127.0.0.1', 1660989360, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (3, 2, 6, 'c2', 1, '3', 1, 2, '撤回到上一步', 1, '成功', 2, '副总经理审核', 2, '{\"note\":{\"name\":\"意见\",\"value\":\"不同意\"}}', '127.0.0.1', 1660989379, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (4, 2, 2, '管理员', 1, '4', 1, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核', 3, '{\"note\":{\"name\":\"意见\",\"value\":\"同意\"}}', '127.0.0.1', 1660989402, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (5, 2, 6, 'c2', 1, '5', 1, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 4, '{\"note\":{\"name\":\"意见\",\"value\":\"同意\"}}', '127.0.0.1', 1660989431, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (6, 2, 7, 'cc', 1, '6', 1, 3, '批准', 1, '成功', 3, '总经理审核', 5, '{\"percent\":{\"name\":\"让价比例\",\"value\":\"3%\"},\"note\":{\"name\":\"意见\",\"value\":\"同意\"}}', '127.0.0.1', 1660989742, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (7, 2, 1, '超级管理员', 1, '', 2, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661323634, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (8, 2, 2, '管理员', 1, '8', 2, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"意见\",\"value\":\"同意\"}}', '127.0.0.1', 1661331610, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (9, 2, 2, '管理员', 1, '', 3, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661388972, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (10, 2, 6, 'adminc2', 1, '10', 2, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 2, '{\"0\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"同意\"},\"1\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\",\"value\":\"认真些\"},\"note\":{\"name\":\"说明\",\"value\":\"同意\"}}', '127.0.0.1', 1661583855, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (11, 2, 7, 'admincc', 1, '11', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"对对对\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"3%以内\"}}', '127.0.0.1', 1661584476, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (12, 2, 7, 'admincc', 1, '12', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\"}}', '127.0.0.1', 1661584500, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (13, 2, 7, 'admincc', 1, '13', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"2\"}}', '127.0.0.1', 1661584607, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (14, 2, 7, 'admincc', 1, '14', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"2\"}}', '127.0.0.1', 1661584672, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (15, 2, 7, 'admincc', 1, '15', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"2\"}}', '127.0.0.1', 1661584714, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (16, 2, 7, 'admincc', 1, '16', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"2\"}}', '127.0.0.1', 1661584728, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (17, 2, 7, 'admincc', 1, '17', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"222\"}}', '127.0.0.1', 1661584984, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (18, 2, 7, 'admincc', 1, '18', 2, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"1\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"222\"}}', '127.0.0.1', 1661585056, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (19, 1, 1, '超级管理员', 1, '', 4, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661585605, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (20, 2, 2, '管理员', 1, '20', 4, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"让一些吧\"}}', '127.0.0.1', 1661585810, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (21, 2, 6, 'adminc2', 1, '21', 4, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 2, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"好的\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\",\"value\":\"5%以内\"}}', '127.0.0.1', 1661588843, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (22, 2, 7, 'admincc', 1, '22', 4, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"可以\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"3%\"}}', '127.0.0.1', 1661588968, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (23, 2, 8, 'test123', 1, '', 5, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661589818, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (24, 2, 2, '管理员', 1, '24', 3, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661589948, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (25, 2, 2, '管理员', 1, '25', 5, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"好的\"}}', '127.0.0.1', 1661590064, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (26, 2, 6, 'adminc2', 1, '26', 5, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 2, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"利润之内让利\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\",\"value\":\"10%利润空间\"}}', '127.0.0.1', 1661590135, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (27, 2, 7, 'admincc', 1, '27', 5, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"好的，同意\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"5%\"}}', '127.0.0.1', 1661590177, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (28, 2, 6, 'adminc2', 1, '28', 3, 2, '撤回到上一步', 1, '成功', 2, '副总经理审核', 2, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"不可以\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\"}}', '127.0.0.1', 1661590456, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (29, 2, 2, '管理员', 1, '29', 3, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"先退回一下\"}}', '127.0.0.1', 1661590550, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (30, 2, 6, 'adminc2', 1, '30', 3, 2, '撤回到上一步', 1, '成功', 2, '副总经理审核', 4, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"让修改\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\"}}', '127.0.0.1', 1661590600, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (31, 2, 2, '管理员', 1, '31', 3, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 5, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661590836, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (32, 2, 6, 'adminc2', 1, '32', 3, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 6, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\"}}', '127.0.0.1', 1661590869, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (33, 2, 7, 'admincc', 1, '33', 3, 4, '否决', 1, '成功', 3, '总经理审核', 7, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\"}}', '127.0.0.1', 1661590896, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (34, 2, 8, 'test123', 1, '', 6, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661591070, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (35, 2, 2, '管理员', 1, '35', 6, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"撤回\"}}', '127.0.0.1', 1661592491, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (36, 2, 8, 'test123', 1, '', 6, 0, '提交', 1, '成功', 0, NULL, 1, '', '127.0.0.1', 1661597189, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (37, 2, 8, 'test123', 1, '', 7, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661597591, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (38, 2, 2, '管理员', 1, '38', 7, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661597601, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (39, 2, 8, 'test123', 1, '', 7, 0, '提交', 1, '成功', 0, NULL, 2, '', '127.0.0.1', 1661597651, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (40, 2, 8, 'test123', 1, '', 8, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661597974, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (41, 2, 2, '管理员', 1, '41', 8, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"修改一下\"}}', '127.0.0.1', 1661598009, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (42, 2, 8, 'test123', 1, '', 8, 0, '提交', 1, '成功', 0, '编辑', 3, '', '127.0.0.1', 1661598041, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (43, 2, 8, 'test123', 1, '', 9, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661598260, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (44, 2, 2, '管理员', 1, '44', 9, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"修改下\"}}', '127.0.0.1', 1661598274, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (45, 2, 8, 'test123', 1, '', 9, 0, '提交', 1, '成功', 0, '编辑', 2, '', '127.0.0.1', 1661598288, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (46, 2, 8, 'test123', 1, '', 10, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661598992, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (47, 2, 2, '管理员', 1, '47', 10, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661599001, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (48, 2, 8, 'test123', 1, '', 10, 0, '提交', 1, '成功', 0, '编辑', 3, '', '127.0.0.1', 1661599083, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (49, 2, 8, 'test123', 1, '', 11, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661599172, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (50, 2, 2, '管理员', 1, '50', 11, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661599217, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (51, 2, 8, 'test123', 1, '', 11, 0, '提交', 1, '成功', 0, '编辑', 2, '', '127.0.0.1', 1661599231, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (52, 2, 2, '管理员', 1, '52', 11, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661599274, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (53, 2, 8, 'test123', 1, '', 11, 0, '提交', 1, '成功', 0, '编辑', 4, '', '127.0.0.1', 1661599282, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (54, 2, 2, '管理员', 1, '54', 11, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 5, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661599761, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (55, 2, 8, 'test123', 1, '', 12, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661599779, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (56, 2, 6, 'adminc2', 1, '56', 11, 2, '撤回到上一步', 1, '成功', 2, '副总经理审核', 6, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\"}}', '127.0.0.1', 1661599814, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (57, 2, 2, '管理员', 1, '57', 11, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 7, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661599843, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (58, 2, 2, '管理员', 1, '58', 12, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"让利10%\"}}', '127.0.0.1', 1661734837, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (59, 2, 6, 'adminc2', 1, '59', 12, 1, '下一步（放行）', 1, '成功', 2, '副总经理审核', 2, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"同意\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\",\"value\":\"尽量少一些\"}}', '127.0.0.1', 1661734881, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (60, 2, 7, 'admincc', 1, '60', 12, 3, '批准', 1, '成功', 3, '总经理审核', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\",\"value\":\"好的\"},\"percent\":{\"name\":\"让价比例\",\"field\":\"percent\",\"formType\":\"text\",\"value\":\"6%\"}}', '127.0.0.1', 1661738507, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (61, 2, 8, 'test123', 1, '', 13, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1661742088, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (62, 2, 2, '管理员', 1, '62', 13, 2, '撤回到上一步', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661742946, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (63, 2, 8, 'test123', 1, '', 13, 0, '提交', 1, '成功', 0, '编辑', 2, '', '127.0.0.1', 1661742961, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (64, 2, 2, '管理员', 1, '64', 13, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661742970, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (65, 2, 6, 'adminc2', 1, '65', 13, 2, '撤回到上一步', 1, '成功', 2, '副总经理审核', 4, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"},\"zf\":{\"name\":\"嘱咐\",\"field\":\"zf\",\"formType\":\"text\"}}', '127.0.0.1', 1661742993, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (66, 2, 8, 'test123', 1, '', 13, 0, '提交', 1, '成功', 0, '编辑', 5, '', '127.0.0.1', 1661743044, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (67, 2, 2, '管理员', 1, '67', 13, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 6, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1661743067, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (68, 2, 2, '管理员', 1, '', 14, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1662533893, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (69, 1, 1, '超级管理员', 1, '', 15, 0, '提交', 1, '成功', 0, '创建', 0, '', '127.0.0.1', 1689156392, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (70, 2, 2, '管理员', 1, '70,71', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 1, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689216568, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (71, 2, 8, 'test123', 1, '72', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 2, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689216686, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (72, 2, 2, '管理员', 1, '73,74', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 3, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689216936, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (73, 2, 8, 'test123', 1, '75', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 4, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689216950, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (74, 2, 2, '管理员', 1, '76,77', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 5, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689216986, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (75, 2, 8, 'test123', 1, '78', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 6, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689217010, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (76, 2, 2, '管理员', 1, '79,80', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 7, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689217866, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (77, 2, 8, 'test123', 1, '81', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 8, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689217881, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (78, 2, 2, '管理员', 1, '82,83', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 9, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689296110, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (79, 2, 8, 'test123', 1, '84', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 10, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689303044, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (80, 2, 2, '管理员', 1, '85,86', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 11, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689315117, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (81, 2, 8, 'test123', 1, '87', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 12, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689416172, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (85, 2, 2, '管理员', 1, '94,95', 15, 1, '下一步（放行）', 1, '成功', 1, '部门经理审核3', 13, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689416436, NULL, NULL);
INSERT INTO `a_flow_log` VALUES (86, 2, 8, 'test123', 1, '96', 15, 2, '退回', 1, '成功', 5, '随便谁审核', 14, '{\"note\":{\"name\":\"说明\",\"field\":\"note\",\"formType\":\"text\"}}', '127.0.0.1', 1689558111, NULL, NULL);

-- ----------------------------
-- Table structure for a_flow_step
-- ----------------------------
DROP TABLE IF EXISTS `a_flow_step`;
CREATE TABLE `a_flow_step`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `flow_id` int(11) NULL DEFAULT NULL COMMENT '流程id',
  `flow_num` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '流程编号',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `num` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '编号',
  `match_condition` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '匹配条件\r\n无条件：空文本\r\n条件判断：例如：name==\'ya\' and (age>10 or sex==1)\r\n函数判断：{类,方法}(其实也可以通过条件判断来实现，只是要注册为匿名函数)',
  `apply_scope` varchar(1500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '适用人员范围，用户id列表',
  `auditor_type` tinyint(2) NULL DEFAULT NULL COMMENT '审核人员类型\r\n1:直属上级\r\n2:部门负责人\r\n3:指定人员\r\n4:审核人员组(暂不实现，涉及修改较大)\r\n5:由上步指定\r\n6:自定义函数({类,方法})',
  `auditor_list` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '审核人员类型中指定的信息',
  `audit_form` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '{说明,note,text}' COMMENT '审核处理表单\r\n{说明,note,text}|{标题,字段,类型}',
  `signature` tinyint(2) NULL DEFAULT 0 COMMENT '是否需要签名',
  `audit_effect_num` tinyint(2) NULL DEFAULT 1 COMMENT '审核生效人数（没有测试）',
  `audit_auto_deal` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '超时处理（可选）',
  `audit_act_list` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '审核动作id列表\r\n0:创建\r\n1:下一步（放行）\r\n2:撤回到上一步\r\n3:批准\r\n4:否决',
  `pid` int(11) NULL DEFAULT 0 COMMENT '上级步骤',
  `level` int(11) NULL DEFAULT 1,
  `sort` int(11) NULL DEFAULT 99,
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_flow_step
-- ----------------------------
INSERT INTO `a_flow_step` VALUES (1, 2, 1, 1, 'FlowDemo', '部门经理审核3', NULL, NULL, NULL, 3, '2', '{说明,note,text}', 0, 1, NULL, '1,2', 0, 1, 99, 1, NULL, 1661155813, NULL);
INSERT INTO `a_flow_step` VALUES (2, 2, 1, 1, 'FlowDemo', '副总经理审核', NULL, 'name==\'副总经理审核\'', NULL, 3, '6', '{说明,note,text}|{嘱咐,zf,text}', 0, 1, NULL, '1,2', 1, 1, 1, 1, NULL, 1688191521, NULL);
INSERT INTO `a_flow_step` VALUES (3, 2, 1, 1, 'FlowDemo', '总经理审核', NULL, NULL, NULL, 3, '4,7', '{说明,note,text}|{让价比例,percent,text}', 0, 1, NULL, '3,4', 2, 1, 99, 1, NULL, 1688193984, NULL);
INSERT INTO `a_flow_step` VALUES (4, 2, 1, 1, 'FlowDemo', '测试', NULL, NULL, NULL, 2, '', '{说明,note,text}', 1, 1, NULL, '2', 3, 2, 1, 1, 1661157839, 1661585547, 1661585547);
INSERT INTO `a_flow_step` VALUES (5, 2, 1, 1, 'FlowDemo', '随便谁审核', '', '{FlowDemo,judge}', '6,7,1', 3, '8,7', '{说明,note,text}', 0, 1, NULL, '2,3,4', 1, 2, 2, 1, 1688191571, 1689315043, NULL);

-- ----------------------------
-- Table structure for a_group
-- ----------------------------
DROP TABLE IF EXISTS `a_group`;
CREATE TABLE `a_group`  (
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
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户组表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_group
-- ----------------------------
INSERT INTO `a_group` VALUES (1, 1, 1, '人员组1', 0, 1, 99, 1, 1657259882, 1657592711, NULL);

-- ----------------------------
-- Table structure for a_image_manage
-- ----------------------------
DROP TABLE IF EXISTS `a_image_manage`;
CREATE TABLE `a_image_manage`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `img_id` int(11) NULL DEFAULT NULL,
  `type` tinyint(3) NULL DEFAULT NULL COMMENT '数据字典 typeManage_imagesManage',
  `link` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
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
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '图片表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_image_manage
-- ----------------------------
INSERT INTO `a_image_manage` VALUES (1, 1, 1, 'ceshi', 1, 1, '123', 0, 1, 99, 1, 1641959937, 1649663577, NULL);

-- ----------------------------
-- Table structure for a_queue_jobsjobs
-- ----------------------------
DROP TABLE IF EXISTS `a_queue_jobsjobs`;
CREATE TABLE `a_queue_jobsjobs`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `attempts` int(11) NULL DEFAULT NULL,
  `reserve_time` int(11) NULL DEFAULT NULL,
  `available_time` int(11) NULL DEFAULT NULL,
  `create_time` int(11) NULL DEFAULT NULL,
  `payload` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '队列' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for a_role
-- ----------------------------
DROP TABLE IF EXISTS `a_role`;
CREATE TABLE `a_role`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `rule_ids` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '此字段只做参考作用，实际关联请看关联表',
  `level` tinyint(3) NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT 0,
  `superadmin` tinyint(1) NULL DEFAULT 0 COMMENT '0,1',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_role
-- ----------------------------
INSERT INTO `a_role` VALUES (1, '超级管理员', '*', 1, 0, 1, 1, 1633419251, NULL, NULL);
INSERT INTO `a_role` VALUES (2, '总站普通管理员', '1,22,33,20,2,13,21,23,26,27,28,18,19', 2, 1, 0, 1, 1633528349, 1661331441, NULL);
INSERT INTO `a_role` VALUES (3, '子站点管理员', '1,22,33,20,2,3,10,11,12,24,25,36,13,14,16,15,21,23,59,60,61,62,63,18,19,34,35', 2, 1, 0, 1, 1635154789, 1662607191, NULL);
INSERT INTO `a_role` VALUES (4, '子站普通管理员', '1,22,33,20,2,18,19', 3, 3, 0, 1, 1640001229, NULL, NULL);
INSERT INTO `a_role` VALUES (5, '测试', '1,22,33,20,42,43,2', 2, 1, 0, 1, NULL, 1644743816, NULL);
INSERT INTO `a_role` VALUES (6, '测试2', NULL, 3, 5, 0, 1, NULL, NULL, NULL);
INSERT INTO `a_role` VALUES (7, '测试3', NULL, 4, 6, 0, 1, NULL, NULL, NULL);
INSERT INTO `a_role` VALUES (8, '测试4', '1,22,33,20,42,43,2,3,5,37', 3, 5, 0, 1, NULL, 1644743717, NULL);
INSERT INTO `a_role` VALUES (9, '测试5', NULL, 4, 4, 0, 1, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for a_rule
-- ----------------------------
DROP TABLE IF EXISTS `a_rule`;
CREATE TABLE `a_rule`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `act_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '操作名称，若不为空，需确保唯一性，页面上判断权限时用的别名',
  `module` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `controller` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `action` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `href` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜单跳转地址，前后端不分离时一般设置为 /模块/控制器/方法',
  `icon` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `pid` int(11) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `level` tinyint(2) NULL DEFAULT NULL,
  `show` tinyint(1) NULL DEFAULT 1 COMMENT '0,1  是否显示',
  `verify` tinyint(1) NULL DEFAULT 1 COMMENT '0,1  是否需要验证权限',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 113 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '权限规则表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_rule
-- ----------------------------
INSERT INTO `a_rule` VALUES (1, '后台首页', '', 'admin', '', '', NULL, 'layui-icon-home', 0, 1, 1, 0, 1, 1, 1633419251, 1644661974, NULL);
INSERT INTO `a_rule` VALUES (2, '获取菜单', '', 'admin', 'Index', 'getMenu', NULL, '', 1, 3, 2, 0, 1, 1, 1633419251, NULL, NULL);
INSERT INTO `a_rule` VALUES (3, '权限管理', '', 'admin', '', NULL, NULL, 'el-icon-quanxianguanli', 0, 1, 1, 1, 1, 1, 1633419251, 1640830058, NULL);
INSERT INTO `a_rule` VALUES (4, '规则管理', '获取权限列表', 'admin', 'Rule', 'getRules', 'views/rule/ruleList.html', '', 3, 1, 2, 1, 1, 1, 1633419251, 1641451654, NULL);
INSERT INTO `a_rule` VALUES (5, '角色管理', '获取角色列表', 'admin', 'Role', 'getRoleInfo', 'views/role/roleList.html', '', 3, 2, 2, 1, 1, 1, 1633419251, NULL, NULL);
INSERT INTO `a_rule` VALUES (6, '保存角色信息', '', 'admin', 'Role', 'saveRoleInfo', NULL, '', 5, 1, 3, 0, 1, 1, 1633419251, NULL, NULL);
INSERT INTO `a_rule` VALUES (7, '删除角色信息', '', 'admin', 'Role', 'deleteRole', NULL, '', 5, 2, 3, 0, 1, 1, 1633419251, NULL, NULL);
INSERT INTO `a_rule` VALUES (8, '保存权限信息', '新增权限信息,保存权限信息', 'admin', 'Rule', 'saveRuleInfo', NULL, '', 4, 1, 3, 0, 1, 1, 1633419251, 1641451661, NULL);
INSERT INTO `a_rule` VALUES (9, '删除权限信息', '', 'admin', 'Rule', 'deleteRule', NULL, '', 4, 2, 3, 0, 1, 1, 1633419251, 1641451667, NULL);
INSERT INTO `a_rule` VALUES (10, '管理员管理', '', 'admin', 'Admin', 'getAdmins', 'views/admin/adminList.html', '', 3, 3, 2, 1, 1, 1, 1633513911, NULL, NULL);
INSERT INTO `a_rule` VALUES (11, '保存管理员信息', '', 'admin', 'Admin', 'saveAdminInfo', NULL, '', 10, 1, 3, 0, 1, 1, 1633570848, NULL, NULL);
INSERT INTO `a_rule` VALUES (12, '删除管理员信息', '', 'admin', 'Admin', 'deleteAdmin', NULL, '', 10, 2, 3, 0, 1, 1, 1633574382, NULL, NULL);
INSERT INTO `a_rule` VALUES (13, '系统管理', '', 'admin', '', '', NULL, 'el-icon-setting', 0, 3, 1, 1, 1, 1, 1633587790, NULL, NULL);
INSERT INTO `a_rule` VALUES (14, '网站信息', '', 'admin', 'System', 'getSiteInfo', 'views/system/siteInfo.html', '', 13, 2, 2, 1, 1, 1, 1633587840, 1644744055, NULL);
INSERT INTO `a_rule` VALUES (15, '其它配置', '', 'admin', 'System', 'getOtherInfo', 'views/system/otherInfo.html', '', 13, 2, 2, 1, 1, 1, 1633587929, NULL, NULL);
INSERT INTO `a_rule` VALUES (16, '保存网站信息', '', 'admin', 'System', 'saveSiteInfo', NULL, '', 14, 1, 3, 1, 1, 1, 1633615207, NULL, NULL);
INSERT INTO `a_rule` VALUES (17, '数据字典', '', 'admin', 'Dict', 'getDictList', 'views/dict/dictList.html', '', 13, 3, 2, 1, 1, 1, 1633913773, NULL, NULL);
INSERT INTO `a_rule` VALUES (18, '个人中心', '', 'admin', '', NULL, NULL, 'el-icon-gerenxinxi', 0, 4, 1, 1, 1, 1, 1634625222, 1640831705, NULL);
INSERT INTO `a_rule` VALUES (19, '修改密码', '', 'admin', 'Usercenter', '', 'views/userCenter/editPassword.html', '', 18, 1, 2, 1, 1, 1, 1634625286, 1647603448, NULL);
INSERT INTO `a_rule` VALUES (20, '检查token', '', 'admin', 'Login', 'checkToken', NULL, '', 22, 2, 2, 1, 0, 1, 1633419251, 1641451384, NULL);
INSERT INTO `a_rule` VALUES (21, '操作日志', '', 'admin', 'System', 'getActionLog', 'views/system/actionLog.html', '', 13, 4, 2, 1, 1, 1, 1634967760, NULL, NULL);
INSERT INTO `a_rule` VALUES (22, '登录', '', 'admin', 'Login', 'login', NULL, '', 1, 1, 2, 0, 0, 1, 1634968368, 1644661950, NULL);
INSERT INTO `a_rule` VALUES (23, '清空日志', '', 'admin', 'System', 'emptyActionLog', NULL, '', 21, 1, 3, 0, 1, 1, 1634968558, NULL, NULL);
INSERT INTO `a_rule` VALUES (24, '获取站点列表', '', 'admin', 'Admin', 'getSites', NULL, '', 10, 3, 3, 0, 1, 1, 1635150680, NULL, NULL);
INSERT INTO `a_rule` VALUES (25, '获取角色列表', '获取角色列表', 'admin', 'Admin', 'getRoleInfo', NULL, '', 10, 3, 3, 0, 1, 1, 1635155187, NULL, NULL);
INSERT INTO `a_rule` VALUES (26, '地区管理', '', 'admin', 'Area', 'getAreaList', 'views/area/areaList.html', '', 13, 5, 2, 1, 1, 1, 1636269893, NULL, NULL);
INSERT INTO `a_rule` VALUES (27, '保存地区信息', '', 'admin', 'Area', 'saveAreaInfo', NULL, '', 26, 1, 3, 0, 1, 1, 1636270532, NULL, NULL);
INSERT INTO `a_rule` VALUES (28, '删除地区信息', '', 'admin', 'Area', 'deleteArea', NULL, '', 26, 2, 3, 0, 1, 1, 1636271120, NULL, NULL);
INSERT INTO `a_rule` VALUES (29, '保存数据信息', '', 'admin', 'Dict', 'saveDataInfo', NULL, '', 17, 1, 3, 0, 1, 1, 1636271166, NULL, NULL);
INSERT INTO `a_rule` VALUES (30, '删除数据信息', '', 'admin', 'Dict', 'deleteData', NULL, '', 17, 2, 3, 0, 1, 1, 1636271180, NULL, NULL);
INSERT INTO `a_rule` VALUES (31, '用户管理', '', 'admin', 'User', 'getUserList', 'views/user/userList.html', '', 41, 4, 2, 1, 1, 1, 1636638950, 1640824676, NULL);
INSERT INTO `a_rule` VALUES (32, '保存用户信息', '', 'admin', 'User', 'saveUserInfo', NULL, '', 31, 1, 3, 0, 1, 1, 1636639800, NULL, NULL);
INSERT INTO `a_rule` VALUES (33, '获取站点信息', '', 'admin', 'Login', 'getSiteInfo', NULL, '', 22, 1, 3, 0, 1, 1, 1636822731, NULL, NULL);
INSERT INTO `a_rule` VALUES (34, '公共接口', '', 'admin', '', NULL, NULL, '', 0, 4, 1, 0, 1, 1, 1640092219, 1640749242, NULL);
INSERT INTO `a_rule` VALUES (35, '上传文件', '', 'admin', 'Upload', 'uploadFileAjax', NULL, '', 34, 1, 3, 0, 1, 1, 1640092308, 1640310528, NULL);
INSERT INTO `a_rule` VALUES (36, '更新字段信息', '', 'admin', 'Admin', 'updateField', NULL, '', 10, 5, 3, 0, 1, 1, 1640270407, NULL, NULL);
INSERT INTO `a_rule` VALUES (37, '更新字段信息', '', 'admin', 'Role', 'updateField', NULL, '', 5, 3, 3, 1, 1, 1, 1640309087, 1640309087, NULL);
INSERT INTO `a_rule` VALUES (38, '一键CURD', '', 'admin', 'curdMaker', NULL, 'views/curdMaker/options.html', '', 3, 5, 2, 1, 1, 1, 1640766824, 1640788124, NULL);
INSERT INTO `a_rule` VALUES (39, '获取配置信息', '', 'admin', 'curdMaker', 'getOptions', '', '', 38, 1, 3, 0, 1, 1, 1640766932, 1640766932, NULL);
INSERT INTO `a_rule` VALUES (40, '提交配置信息', '', 'admin', 'curdMaker', 'createFromForm', NULL, '', 38, 2, 3, 0, 1, 1, 1640787963, 1640787963, NULL);
INSERT INTO `a_rule` VALUES (41, '用户管理', '', 'admin', NULL, NULL, NULL, 'el-icon-yonghuguanli', 0, 6, 1, 1, 1, 1, 1640824659, 1640830684, NULL);
INSERT INTO `a_rule` VALUES (42, '刷新token', '', 'admin', 'Login', 'refreshToken', NULL, '', 22, 3, 3, 0, 1, 1, 1641451415, 1641451415, NULL);
INSERT INTO `a_rule` VALUES (43, '获取登录验证码', '', 'admin', 'Login', 'captcha', NULL, '', 22, 4, 3, 0, 1, 1, 1641451458, 1641451458, NULL);
INSERT INTO `a_rule` VALUES (44, '图片管理', '', 'admin', 'ImageManage', NULL, 'views/imageManage/imageManageList.html', '', 13, 6, 2, 1, 1, 1, 1641955994, 1643098040, NULL);
INSERT INTO `a_rule` VALUES (45, '获取图片列表', '', 'admin', 'ImageManage', 'getList', NULL, '', 44, 1, 3, 0, 1, 1, 1641955994, NULL, NULL);
INSERT INTO `a_rule` VALUES (46, '保存图片信息', '', 'admin', 'ImageManage', 'saveInfo', NULL, '', 44, 2, 3, 0, 1, 1, 1641955994, NULL, NULL);
INSERT INTO `a_rule` VALUES (47, '删除图片信息', '', 'admin', 'ImageManage', 'deleteInfo', NULL, '', 44, 3, 3, 0, 1, 1, 1641955994, NULL, NULL);
INSERT INTO `a_rule` VALUES (48, '获取图片类型', '', 'admin', 'ImageManage', 'getTypes', NULL, '', 44, 4, 3, 0, 1, 1, 1641970097, 1641970097, NULL);
INSERT INTO `a_rule` VALUES (49, '上传类型', '', 'admin', 'UploadFileConfig', NULL, 'views/uploadFileConfig/uploadFileConfigList.html', '', 13, 7, 2, 1, 1, 1, 1643103228, 1645534106, NULL);
INSERT INTO `a_rule` VALUES (50, '获取上传配置列表', '', 'admin', 'UploadFileConfig', 'getList', NULL, '', 49, 1, 3, 0, 1, 1, 1643103228, NULL, NULL);
INSERT INTO `a_rule` VALUES (51, '保存上传配置信息', '', 'admin', 'UploadFileConfig', 'saveInfo', NULL, '', 49, 2, 3, 0, 1, 1, 1643103228, NULL, NULL);
INSERT INTO `a_rule` VALUES (52, '删除上传配置信息', '', 'admin', 'UploadFileConfig', 'deleteInfo', NULL, '', 49, 3, 3, 0, 1, 1, 1643103228, NULL, NULL);
INSERT INTO `a_rule` VALUES (53, '获取上传配置信息', '', 'admin', 'UploadFileConfig', 'getInfo', NULL, '', 49, 4, 3, 0, 1, 1, 1643103228, NULL, NULL);
INSERT INTO `a_rule` VALUES (54, '站点管理', '', 'admin', 'Site', NULL, 'views/site/siteList.html', '', 13, 1, 2, 1, 1, 1, 1644302026, 1644744032, NULL);
INSERT INTO `a_rule` VALUES (55, '获取站点列表', '', 'admin', 'Site', 'getList', NULL, '', 54, 1, 3, 0, 1, 1, 1644302026, 1644302055, NULL);
INSERT INTO `a_rule` VALUES (56, '保存站点信息', '', 'admin', 'Site', 'saveInfo', NULL, '', 54, 2, 3, 0, 1, 1, 1644302026, 1644302059, NULL);
INSERT INTO `a_rule` VALUES (57, '删除站点信息', '', 'admin', 'Site', 'deleteInfo', NULL, '', 54, 3, 3, 0, 1, 1, 1644302026, 1644302064, NULL);
INSERT INTO `a_rule` VALUES (58, '获取站点信息', '', 'admin', 'Site', 'getInfo', NULL, '', 54, 4, 3, 0, 1, 1, 1644302026, 1644302068, NULL);
INSERT INTO `a_rule` VALUES (59, '部门管理', '', 'admin', 'Dept', NULL, 'views/dept/deptList.html', '', 13, 9, 2, 1, 1, 1, 1644661673, 1644663136, NULL);
INSERT INTO `a_rule` VALUES (60, '获取部门列表', '', 'admin', 'Dept', 'getList', NULL, '', 59, 1, 3, 0, 1, 1, 1644661695, 1644663591, NULL);
INSERT INTO `a_rule` VALUES (61, '保存部门信息', '', 'admin', 'Dept', 'saveInfo', NULL, '', 59, 2, 3, 0, 1, 1, 1644661749, 1644661749, NULL);
INSERT INTO `a_rule` VALUES (62, '删除部门信息', '', 'admin', 'Dept', 'deleteInfo', NULL, '', 59, 3, 3, 0, 1, 1, 1644661773, 1644661773, NULL);
INSERT INTO `a_rule` VALUES (63, '获取部门信息', '', 'admin', 'Dept', 'getInfo', NULL, '', 59, 3, 3, 0, 1, 1, 1644661773, 1644661814, NULL);
INSERT INTO `a_rule` VALUES (64, '保存密码', '', 'admin', 'Usercenter', 'updatePassword', NULL, '', 19, 1, 3, 0, 1, 1, 1647603016, 1647603016, NULL);
INSERT INTO `a_rule` VALUES (65, '用户组管理', '', 'admin', 'Group', NULL, 'views/group/groupList.html', '', 3, 4, 2, 1, 1, 1, 1657246257, 1657258892, NULL);
INSERT INTO `a_rule` VALUES (66, '获取用户组列表', '', 'admin', 'Group', 'getList', NULL, '', 65, 1, 3, 0, 1, 1, 1657246257, NULL, NULL);
INSERT INTO `a_rule` VALUES (67, '新增用户组信息', '', 'admin', 'Group', 'addInfo', NULL, '', 65, 2, 3, 0, 1, 1, 1657246257, NULL, NULL);
INSERT INTO `a_rule` VALUES (68, '更新用户组信息', '', 'admin', 'Group', 'updateInfo', NULL, '', 65, 3, 3, 0, 1, 1, 1657246257, NULL, NULL);
INSERT INTO `a_rule` VALUES (69, '删除用户组信息', '', 'admin', 'Group', 'deleteInfo', NULL, '', 65, 4, 3, 0, 1, 1, 1657246257, NULL, NULL);
INSERT INTO `a_rule` VALUES (70, '获取用户组信息', '', 'admin', 'Group', 'getInfo', NULL, '', 65, 5, 3, 0, 1, 1, 1657246257, NULL, NULL);
INSERT INTO `a_rule` VALUES (71, '工作流管理', '', 'admin', NULL, NULL, NULL, 'el-icon-workflow', 0, 7, 1, 1, 1, 1, 1661135717, 1661135717, NULL);
INSERT INTO `a_rule` VALUES (72, '流程管理', '', 'admin', 'Workflow', NULL, 'views/workflow/workflowList.html', '', 71, 1, 2, 1, 1, 1, 1661136213, 1661139695, 1661139695);
INSERT INTO `a_rule` VALUES (73, '获取流程列表', '', 'admin', 'Workflow', 'getList', NULL, '', 72, 1, 3, 0, 1, 1, 1661136213, 1661139691, 1661139691);
INSERT INTO `a_rule` VALUES (74, '新增流程信息', '', 'admin', 'Workflow', 'addInfo', NULL, '', 72, 2, 3, 0, 1, 1, 1661136213, 1661139687, 1661139687);
INSERT INTO `a_rule` VALUES (75, '更新流程信息', '', 'admin', 'Workflow', 'updateInfo', NULL, '', 72, 3, 3, 0, 1, 1, 1661136213, 1661139684, 1661139684);
INSERT INTO `a_rule` VALUES (76, '删除流程信息', '', 'admin', 'Workflow', 'deleteInfo', NULL, '', 72, 4, 3, 0, 1, 1, 1661136213, 1661139678, 1661139678);
INSERT INTO `a_rule` VALUES (77, '获取流程信息', '', 'admin', 'Workflow', 'getInfo', NULL, '', 72, 5, 3, 0, 1, 1, 1661136213, 1661139675, 1661139675);
INSERT INTO `a_rule` VALUES (78, '流程列表', '', 'admin', 'FlowList', NULL, 'views/workflow/flowList.html', '', 71, 1, 2, 1, 1, 1, 1661139463, 1661139764, NULL);
INSERT INTO `a_rule` VALUES (79, '获取流程列表列表', '', 'admin', 'FlowList', 'getList', NULL, '', 78, 1, 3, 0, 1, 1, 1661139463, NULL, NULL);
INSERT INTO `a_rule` VALUES (80, '新增流程列表信息', '', 'admin', 'FlowList', 'addInfo', NULL, '', 78, 2, 3, 0, 1, 1, 1661139463, NULL, NULL);
INSERT INTO `a_rule` VALUES (81, '更新流程列表信息', '', 'admin', 'FlowList', 'updateInfo', NULL, '', 78, 3, 3, 0, 1, 1, 1661139463, NULL, NULL);
INSERT INTO `a_rule` VALUES (82, '删除流程列表信息', '', 'admin', 'FlowList', 'deleteInfo', NULL, '', 78, 4, 3, 0, 1, 1, 1661139463, NULL, NULL);
INSERT INTO `a_rule` VALUES (83, '获取流程列表信息', '', 'admin', 'FlowList', 'getInfo', NULL, '', 78, 5, 3, 0, 1, 1, 1661139463, NULL, NULL);
INSERT INTO `a_rule` VALUES (84, '流程设计', '', 'admin', 'FlowStep', NULL, 'views/workflow/flowStepList.html', '', 71, 1, 2, 0, 1, 1, 1661148661, 1661149895, NULL);
INSERT INTO `a_rule` VALUES (85, '获取流程设计列表', '', 'admin', 'FlowStep', 'getList', NULL, '', 84, 1, 3, 0, 1, 1, 1661148661, NULL, NULL);
INSERT INTO `a_rule` VALUES (86, '新增流程设计信息', '', 'admin', 'FlowStep', 'addInfo', NULL, '', 84, 2, 3, 0, 1, 1, 1661148661, NULL, NULL);
INSERT INTO `a_rule` VALUES (87, '更新流程设计信息', '', 'admin', 'FlowStep', 'updateInfo', NULL, '', 84, 3, 3, 0, 1, 1, 1661148661, NULL, NULL);
INSERT INTO `a_rule` VALUES (88, '删除流程设计信息', '', 'admin', 'FlowStep', 'deleteInfo', NULL, '', 84, 4, 3, 0, 1, 1, 1661148661, NULL, NULL);
INSERT INTO `a_rule` VALUES (89, '获取流程设计信息', '', 'admin', 'FlowStep', 'getInfo', NULL, '', 84, 5, 3, 0, 1, 1, 1661148661, NULL, NULL);
INSERT INTO `a_rule` VALUES (90, '流程demo', '', 'admin', 'FlowDemo', NULL, 'views/workflow/flowDemo.html', '', 71, 1, 2, 1, 1, 1, 1661310642, 1661310875, NULL);
INSERT INTO `a_rule` VALUES (91, '获取流程demo列表', '', 'admin', 'FlowDemo', 'getList', NULL, '', 90, 1, 3, 0, 1, 1, 1661310642, NULL, NULL);
INSERT INTO `a_rule` VALUES (92, '新增流程demo信息', '', 'admin', 'FlowDemo', 'addInfo', NULL, '', 90, 2, 3, 0, 1, 1, 1661310642, NULL, NULL);
INSERT INTO `a_rule` VALUES (93, '更新流程demo信息', '', 'admin', 'FlowDemo', 'updateInfo', NULL, '', 90, 3, 3, 0, 1, 1, 1661310642, NULL, NULL);
INSERT INTO `a_rule` VALUES (94, '删除流程demo信息', '', 'admin', 'FlowDemo', 'deleteInfo', NULL, '', 90, 4, 3, 0, 1, 1, 1661310642, NULL, NULL);
INSERT INTO `a_rule` VALUES (95, '获取流程demo信息', '', 'admin', 'FlowDemo', 'getInfo', NULL, '', 90, 5, 3, 0, 1, 1, 1661310642, NULL, NULL);
INSERT INTO `a_rule` VALUES (96, '工作流', '', 'admin', 'WorkFlow', NULL, NULL, '', 34, 1, 2, 0, 1, 1, 1661328544, 1661328544, NULL);
INSERT INTO `a_rule` VALUES (97, '获取流程信息', '', 'admin', 'WorkFlow', 'getFlowInfo', NULL, '', 96, 1, 3, 0, 1, 1, 1661329435, 1661329435, NULL);
INSERT INTO `a_rule` VALUES (98, '获取业务流程现在状态', '', 'admin', 'WorkFlow', 'getFlowStatus', NULL, '', 96, 1, 3, 0, 1, 1, 1661331064, 1661331064, NULL);
INSERT INTO `a_rule` VALUES (99, '执行流程动作', '', 'admin', 'WorkFlow', 'doFlowAct', NULL, '', 96, 1, 3, 0, 1, 1, 1661331086, 1661331086, NULL);
INSERT INTO `a_rule` VALUES (100, '用户部门', '', 'admin', 'PublicApi', NULL, NULL, '', 34, 1, 2, 0, 1, 1, 1662196456, 1662196456, NULL);
INSERT INTO `a_rule` VALUES (101, '根据部门分组获取人员树形列表', '', 'admin', 'PublicApi', 'getUserTreeGroupByDept', NULL, '', 100, 1, 3, 0, 1, 1, 1662196515, 1662196515, NULL);
INSERT INTO `a_rule` VALUES (102, '部门树形列表', '', 'admin', 'PublicApi', 'getDeptTree', NULL, '', 100, 1, 3, 0, 1, 1, 1662196529, 1662196529, NULL);
INSERT INTO `a_rule` VALUES (103, '信息类', '', 'admin', 'PublicApi', NULL, NULL, '', 34, 1, 2, 0, 1, 1, 1662607135, 1662607135, NULL);
INSERT INTO `a_rule` VALUES (104, '数据字典，根据code值获取下级', '', 'admin', 'PublicApi', 'dict_getChildrenByCode', NULL, '', 103, 1, 3, 0, 1, 1, 1662607168, 1662607168, NULL);
INSERT INTO `a_rule` VALUES (105, '获取表字段注释解析', '', 'admin', 'PublicApi', 'getTableFieldsInfo', NULL, '', 103, 1, 3, 0, 1, 1, 1662607180, 1662607180, NULL);
INSERT INTO `a_rule` VALUES (106, '插件管理', '', 'admin', NULL, NULL, NULL, 'el-icon-crop', 0, 8, 1, 1, 1, 1, 1690263629, 1690264410, NULL);
INSERT INTO `a_rule` VALUES (107, '插件列表', '', 'admin', 'Addons', NULL, 'views/addons/addonsList.html', '', 106, 1, 2, 1, 1, 1, 1690263690, 1690264363, NULL);
INSERT INTO `a_rule` VALUES (108, '获取插件列表列表', '', 'admin', 'Addons', 'getList', NULL, '', 107, 1, 3, 0, 1, 1, 1690263690, NULL, NULL);
INSERT INTO `a_rule` VALUES (109, '新增插件列表信息', '', 'admin', 'Addons', 'addInfo', NULL, '', 107, 2, 3, 0, 1, 1, 1690263690, NULL, NULL);
INSERT INTO `a_rule` VALUES (110, '更新插件列表信息', '', 'admin', 'Addons', 'updateInfo', NULL, '', 107, 3, 3, 0, 1, 1, 1690263690, NULL, NULL);
INSERT INTO `a_rule` VALUES (111, '删除插件列表信息', '', 'admin', 'Addons', 'deleteInfo', NULL, '', 107, 4, 3, 0, 1, 1, 1690263690, NULL, NULL);
INSERT INTO `a_rule` VALUES (112, '获取插件列表信息', '', 'admin', 'Addons', 'getInfo', NULL, '', 107, 5, 3, 0, 1, 1, 1690263690, NULL, NULL);

-- ----------------------------
-- Table structure for a_site
-- ----------------------------
DROP TABLE IF EXISTS `a_site`;
CREATE TABLE `a_site`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '网站名称',
  `siteSecret` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '网站通信密钥，预留',
  `title` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '网站标题',
  `keyword` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '关键词',
  `logo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '图标 ico',
  `copyright` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '版权信息',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '网站描述',
  `wx_appid` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信公众号appid',
  `wx_appSecret` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信公众号appSecret',
  `wx_token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信公众号token',
  `wx_access_token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信公众号access_token',
  `wx_access_token_expired` int(11) NULL DEFAULT NULL COMMENT '微信公众号access_token过期时间',
  `wx_encodingAESKey` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '消息加密密钥由43位字符组成A-Z,a-z,0-9',
  `wx_pay_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信支付\r\n商户id',
  `wx_pay_key` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信支付\r\n密钥key',
  `wx_pay_cert_path` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信支付证书cer所在目录',
  `wx_pay_key_path` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信支付证书key所在目录',
  `wx_cache_path` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信sdk拓展用到的缓存目录',
  `wxapp_appid` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信小程序appid',
  `wxapp_appSecret` varchar(64) CHARACTER SET utf8 COLLATE utf8_danish_ci NULL DEFAULT NULL COMMENT '微信小程序appSecret',
  `wxapp_cache_path` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信sdk拓展用到的缓存目录',
  `wxapp_access_token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '微信小程序access_token',
  `wxapp_access_token_expired` int(11) NULL DEFAULT NULL COMMENT '微信小程序access_token过期时间',
  `aliyun_accessKeyId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '阿里云访问凭证id',
  `aliyun_accessKeySecret` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '阿里云凭证密钥',
  `visitlog` tinyint(1) NULL DEFAULT 1 COMMENT '0,1 是否记录操作日志',
  `captcha` tinyint(1) NULL DEFAULT 0 COMMENT '0,1 是否启用验证码，涉及到session，新版浏览器跨域不支持',
  `protocol_api` tinyint(2) NULL DEFAULT 1 COMMENT 'api协议（1:http,2:https,3:http或https）',
  `domain_api` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'api域名（暂时没有什么用处）',
  `protocol_page` tinyint(2) NULL DEFAULT 1 COMMENT '前端协议（1:http,2:https,3:http或https）',
  `domain_page` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '前端域名（前端每个应用都可以单独设置一个域名，这里没有区分，暂时默认前端应用都部署在同一个站点下）',
  `pid` int(11) NULL DEFAULT 0,
  `level` int(11) NULL DEFAULT 1,
  `sort` int(11) NULL DEFAULT 99,
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '站点表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_site
-- ----------------------------
INSERT INTO `a_site` VALUES (1, '总管理后台', 'c2q5m1y7g4y3s8d0s6s', '总管理后台', '后台', '', 'jamy|苏ICP备123456号-2', '前后分离', '1', '2', '3', NULL, NULL, '4', '5', '6', '7', '8', '../runtime/wechat_developer_cache/wx', '9', '10', '../runtime/wechat_developer_cache/wxapp', NULL, NULL, 'LTAI5tNjmZxPxmBTGQxUxtZx', 'V3Wti84MbWFgcFr75xfOO9245md4O', 1, 1, 3, 'jamyadmin.t.t', 1, 'jamyadmin.t.t', 0, 1, 1, 1, 1643384544, 1657596713, NULL);
INSERT INTO `a_site` VALUES (2, '子站点1', 'c2q5m1y7g4y3s8d0s6s', '子站点1', NULL, '', '', '哈哈哈', 'abc', 'efg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 1, 'jamyadmin.t.t', 1, 'admin.jamy.t', 0, 1, 99, 1, 1643384544, 1644303106, NULL);

-- ----------------------------
-- Table structure for a_upload_file
-- ----------------------------
DROP TABLE IF EXISTS `a_upload_file`;
CREATE TABLE `a_upload_file`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `cid` int(11) NULL DEFAULT NULL COMMENT 'file_config的id',
  `module` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `table` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '业务表',
  `rid` int(11) NULL DEFAULT NULL COMMENT '业务记录的id',
  `file_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_name_original` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_type` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_size` decimal(12, 4) NULL DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `img_thumb_path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `md5` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` tinyint(3) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '上传文件表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_upload_file
-- ----------------------------
INSERT INTO `a_upload_file` VALUES (1, 1, 1, 2, 'admin', NULL, NULL, '12ae4dea2eff44ed104e982c00b65fe4.jpg', 'logo.jpg', 'jpg', 26.6436, '/storage/uploads/1/image/common/20220411/12ae4dea2eff44ed104e982c00b65fe4.jpg', '/storage/uploads/1/image/common/20220411/12ae4dea2eff44ed104e982c00b65fe4.thumb.jpg', '8a13a3b43252b59ef66a90c9d28c3072', 1, 1649663575, NULL, NULL);

-- ----------------------------
-- Table structure for a_upload_file_config
-- ----------------------------
DROP TABLE IF EXISTS `a_upload_file_config`;
CREATE TABLE `a_upload_file_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `field` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'file',
  `file_type_limit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_size_limit` int(11) NULL DEFAULT 2048 COMMENT '大小限制，单位kb',
  `dir` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'uploads/{siteId}/image/ico' COMMENT 'uploads/{siteId}/image/ico，站点目录固定路径，文件类型：image、video、music、doc、other，类型下面可以细分文件后缀',
  `thumbImg` tinyint(3) NULL DEFAULT 0 COMMENT '0,1  缩略图，仅当文件类型为图片时可以使用',
  `sort` int(11) NULL DEFAULT 99,
  `status` tinyint(3) NULL DEFAULT 1 COMMENT '0,1',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '上传配置表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_upload_file_config
-- ----------------------------
INSERT INTO `a_upload_file_config` VALUES (1, 'ico图标', '网站图标', 'file', 'ico', 100, 'uploads/{siteId}/image/ico', 0, 99, 1, 1641955956, 1643104494, NULL);
INSERT INTO `a_upload_file_config` VALUES (2, '普通图片', '常用的图片类型', 'file', 'jpg,jpeg,png,bmp', 5120, 'uploads/{siteId}/image/common', 1, 99, 1, 1641955888, 1643104519, NULL);
INSERT INTO `a_upload_file_config` VALUES (3, 'mp4视频', 'mp4视频', 'file', 'mp4', 2048000, 'uploads/{siteId}/video/mp4', 0, 99, 1, 1641955689, 1643104588, NULL);
INSERT INTO `a_upload_file_config` VALUES (4, '压缩包', '压缩文件', 'file', 'zip,rar,7z', 20480, 'uploads/{siteId}/zip', 0, 99, 1, 1643104742, 1643105602, NULL);

-- ----------------------------
-- Table structure for a_user
-- ----------------------------
DROP TABLE IF EXISTS `a_user`;
CREATE TABLE `a_user`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `openid` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `role_id` int(11) NULL DEFAULT NULL,
  `mobile` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0失效1正常',
  `create_time` int(11) NULL DEFAULT NULL,
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `id`(`id`) USING BTREE,
  INDEX `openid`(`openid`) USING BTREE,
  INDEX `role_id`(`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '微信用户表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of a_user
-- ----------------------------
INSERT INTO `a_user` VALUES (1, 1, 'of9of57rRLEstj6H47R9PRTOVlQA', 'Chenzx2', NULL, '123456123456', 1, 1636634756, NULL, NULL);
INSERT INTO `a_user` VALUES (2, 1, 'of9of52uPtk2yhBclSVWVYlTZcaY', '随风', NULL, NULL, 1, 1636635915, NULL, NULL);
INSERT INTO `a_user` VALUES (3, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for a_visit_log
-- ----------------------------
DROP TABLE IF EXISTS `a_visit_log`;
CREATE TABLE `a_visit_log`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT 0,
  `user_id` int(11) NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `module` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `controller` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `action` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `action_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `method` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ip` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `browser` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `data` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `note` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `datetime` datetime(0) NULL DEFAULT NULL,
  `create_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `site_id`(`site_id`) USING BTREE,
  INDEX `module_controller_action```(`module`, `controller`, `action`) USING BTREE,
  INDEX `note`(`note`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '后台日志表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for a_wx_userinfo
-- ----------------------------
DROP TABLE IF EXISTS `a_wx_userinfo`;
CREATE TABLE `a_wx_userinfo`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `subscribe` tinyint(2) NULL DEFAULT NULL COMMENT '是否关注   0否1是',
  `openid` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sex` tinyint(2) NULL DEFAULT NULL COMMENT '0未知1男2女',
  `language` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `city` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `province` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `country` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `headimgurl` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `privilege` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `subscribe_time` int(11) NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `groupid` int(11) NULL DEFAULT NULL,
  `subscribe_scene` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '关注方式',
  `status` tinyint(2) NULL DEFAULT 1 COMMENT '0失效1正常',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) NULL DEFAULT NULL,
  `delete_time` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '微信用户表' ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
