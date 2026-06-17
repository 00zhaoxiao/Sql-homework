/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80012
 Source Host           : localhost:3306
 Source Schema         : drf_shopping

 Target Server Type    : MySQL
 Target Server Version : 80012
 File Encoding         : 65001

 Date: 06/05/2026 13:30:39
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_group_permissions_group_id_permission_id_0cd325b0_uniq`(`group_id`, `permission_id`) USING BTREE,
  INDEX `auth_group_permissions_group_id_b120cbf9`(`group_id`) USING BTREE,
  INDEX `auth_group_permissions_permission_id_84c5c92e`(`permission_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_permission_content_type_id_codename_01ab375a_uniq`(`content_type_id`, `codename`) USING BTREE,
  INDEX `auth_permission_content_type_id_2f476e4b`(`content_type_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 89 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES (1, 'Can add log entry', 1, 'add_logentry');
INSERT INTO `auth_permission` VALUES (2, 'Can change log entry', 1, 'change_logentry');
INSERT INTO `auth_permission` VALUES (3, 'Can delete log entry', 1, 'delete_logentry');
INSERT INTO `auth_permission` VALUES (4, 'Can view log entry', 1, 'view_logentry');
INSERT INTO `auth_permission` VALUES (5, 'Can add permission', 3, 'add_permission');
INSERT INTO `auth_permission` VALUES (6, 'Can change permission', 3, 'change_permission');
INSERT INTO `auth_permission` VALUES (7, 'Can delete permission', 3, 'delete_permission');
INSERT INTO `auth_permission` VALUES (8, 'Can view permission', 3, 'view_permission');
INSERT INTO `auth_permission` VALUES (9, 'Can add group', 2, 'add_group');
INSERT INTO `auth_permission` VALUES (10, 'Can change group', 2, 'change_group');
INSERT INTO `auth_permission` VALUES (11, 'Can delete group', 2, 'delete_group');
INSERT INTO `auth_permission` VALUES (12, 'Can view group', 2, 'view_group');
INSERT INTO `auth_permission` VALUES (13, 'Can add content type', 4, 'add_contenttype');
INSERT INTO `auth_permission` VALUES (14, 'Can change content type', 4, 'change_contenttype');
INSERT INTO `auth_permission` VALUES (15, 'Can delete content type', 4, 'delete_contenttype');
INSERT INTO `auth_permission` VALUES (16, 'Can view content type', 4, 'view_contenttype');
INSERT INTO `auth_permission` VALUES (17, 'Can add session', 5, 'add_session');
INSERT INTO `auth_permission` VALUES (18, 'Can change session', 5, 'change_session');
INSERT INTO `auth_permission` VALUES (19, 'Can delete session', 5, 'delete_session');
INSERT INTO `auth_permission` VALUES (20, 'Can view session', 5, 'view_session');
INSERT INTO `auth_permission` VALUES (21, 'Can add 用户', 8, 'add_user');
INSERT INTO `auth_permission` VALUES (22, 'Can change 用户', 8, 'change_user');
INSERT INTO `auth_permission` VALUES (23, 'Can delete 用户', 8, 'delete_user');
INSERT INTO `auth_permission` VALUES (24, 'Can view 用户', 8, 'view_user');
INSERT INTO `auth_permission` VALUES (25, 'Can add 收货地址', 6, 'add_address');
INSERT INTO `auth_permission` VALUES (26, 'Can change 收货地址', 6, 'change_address');
INSERT INTO `auth_permission` VALUES (27, 'Can delete 收货地址', 6, 'delete_address');
INSERT INTO `auth_permission` VALUES (28, 'Can view 收货地址', 6, 'view_address');
INSERT INTO `auth_permission` VALUES (29, 'Can add 卖家档案', 7, 'add_sellerprofile');
INSERT INTO `auth_permission` VALUES (30, 'Can change 卖家档案', 7, 'change_sellerprofile');
INSERT INTO `auth_permission` VALUES (31, 'Can delete 卖家档案', 7, 'delete_sellerprofile');
INSERT INTO `auth_permission` VALUES (32, 'Can view 卖家档案', 7, 'view_sellerprofile');
INSERT INTO `auth_permission` VALUES (33, 'Can add 品牌', 9, 'add_brand');
INSERT INTO `auth_permission` VALUES (34, 'Can change 品牌', 9, 'change_brand');
INSERT INTO `auth_permission` VALUES (35, 'Can delete 品牌', 9, 'delete_brand');
INSERT INTO `auth_permission` VALUES (36, 'Can view 品牌', 9, 'view_brand');
INSERT INTO `auth_permission` VALUES (37, 'Can add 商品分类', 11, 'add_category');
INSERT INTO `auth_permission` VALUES (38, 'Can change 商品分类', 11, 'change_category');
INSERT INTO `auth_permission` VALUES (39, 'Can delete 商品分类', 11, 'delete_category');
INSERT INTO `auth_permission` VALUES (40, 'Can view 商品分类', 11, 'view_category');
INSERT INTO `auth_permission` VALUES (41, 'Can add 商品', 14, 'add_products');
INSERT INTO `auth_permission` VALUES (42, 'Can change 商品', 14, 'change_products');
INSERT INTO `auth_permission` VALUES (43, 'Can delete 商品', 14, 'delete_products');
INSERT INTO `auth_permission` VALUES (44, 'Can view 商品', 14, 'view_products');
INSERT INTO `auth_permission` VALUES (45, 'Can add 商品图片', 13, 'add_productimage');
INSERT INTO `auth_permission` VALUES (46, 'Can change 商品图片', 13, 'change_productimage');
INSERT INTO `auth_permission` VALUES (47, 'Can delete 商品图片', 13, 'delete_productimage');
INSERT INTO `auth_permission` VALUES (48, 'Can view 商品图片', 13, 'view_productimage');
INSERT INTO `auth_permission` VALUES (49, 'Can add 收藏', 12, 'add_favorite');
INSERT INTO `auth_permission` VALUES (50, 'Can change 收藏', 12, 'change_favorite');
INSERT INTO `auth_permission` VALUES (51, 'Can delete 收藏', 12, 'delete_favorite');
INSERT INTO `auth_permission` VALUES (52, 'Can view 收藏', 12, 'view_favorite');
INSERT INTO `auth_permission` VALUES (53, 'Can add 购物�?, 10, 'add_cart');
INSERT INTO `auth_permission` VALUES (54, 'Can change 购物�?, 10, 'change_cart');
INSERT INTO `auth_permission` VALUES (55, 'Can delete 购物�?, 10, 'delete_cart');
INSERT INTO `auth_permission` VALUES (56, 'Can view 购物�?, 10, 'view_cart');
INSERT INTO `auth_permission` VALUES (57, 'Can add 优惠�?, 16, 'add_coupon');
INSERT INTO `auth_permission` VALUES (58, 'Can change 优惠�?, 16, 'change_coupon');
INSERT INTO `auth_permission` VALUES (59, 'Can delete 优惠�?, 16, 'delete_coupon');
INSERT INTO `auth_permission` VALUES (60, 'Can view 优惠�?, 16, 'view_coupon');
INSERT INTO `auth_permission` VALUES (61, 'Can add 订单', 17, 'add_order');
INSERT INTO `auth_permission` VALUES (62, 'Can change 订单', 17, 'change_order');
INSERT INTO `auth_permission` VALUES (63, 'Can delete 订单', 17, 'delete_order');
INSERT INTO `auth_permission` VALUES (64, 'Can view 订单', 17, 'view_order');
INSERT INTO `auth_permission` VALUES (65, 'Can add 订单�?, 18, 'add_orderitem');
INSERT INTO `auth_permission` VALUES (66, 'Can change 订单�?, 18, 'change_orderitem');
INSERT INTO `auth_permission` VALUES (67, 'Can delete 订单�?, 18, 'delete_orderitem');
INSERT INTO `auth_permission` VALUES (68, 'Can view 订单�?, 18, 'view_orderitem');
INSERT INTO `auth_permission` VALUES (69, 'Can add 售后', 19, 'add_refund');
INSERT INTO `auth_permission` VALUES (70, 'Can change 售后', 19, 'change_refund');
INSERT INTO `auth_permission` VALUES (71, 'Can delete 售后', 19, 'delete_refund');
INSERT INTO `auth_permission` VALUES (72, 'Can view 售后', 19, 'view_refund');
INSERT INTO `auth_permission` VALUES (73, 'Can add 用户优惠�?, 20, 'add_usercoupon');
INSERT INTO `auth_permission` VALUES (74, 'Can change 用户优惠�?, 20, 'change_usercoupon');
INSERT INTO `auth_permission` VALUES (75, 'Can delete 用户优惠�?, 20, 'delete_usercoupon');
INSERT INTO `auth_permission` VALUES (76, 'Can view 用户优惠�?, 20, 'view_usercoupon');
INSERT INTO `auth_permission` VALUES (77, 'Can add 评论', 15, 'add_comment');
INSERT INTO `auth_permission` VALUES (78, 'Can change 评论', 15, 'change_comment');
INSERT INTO `auth_permission` VALUES (79, 'Can delete 评论', 15, 'delete_comment');
INSERT INTO `auth_permission` VALUES (80, 'Can view 评论', 15, 'view_comment');
INSERT INTO `auth_permission` VALUES (81, 'Can add Token', 21, 'add_token');
INSERT INTO `auth_permission` VALUES (82, 'Can change Token', 21, 'change_token');
INSERT INTO `auth_permission` VALUES (83, 'Can delete Token', 21, 'delete_token');
INSERT INTO `auth_permission` VALUES (84, 'Can view Token', 21, 'view_token');
INSERT INTO `auth_permission` VALUES (85, 'Can add Token', 22, 'add_tokenproxy');
INSERT INTO `auth_permission` VALUES (86, 'Can change Token', 22, 'change_tokenproxy');
INSERT INTO `auth_permission` VALUES (87, 'Can delete Token', 22, 'delete_tokenproxy');
INSERT INTO `auth_permission` VALUES (88, 'Can view Token', 22, 'view_tokenproxy');

-- ----------------------------
-- Table structure for authtoken_token
-- ----------------------------
DROP TABLE IF EXISTS `authtoken_token`;
CREATE TABLE `authtoken_token`  (
  `key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`key`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of authtoken_token
-- ----------------------------
INSERT INTO `authtoken_token` VALUES ('da8dd3597a911ac48f16f9a4413d0ec2d10b4786', '2026-04-08 20:18:00.686419', 17);
INSERT INTO `authtoken_token` VALUES ('09d294d54ab501b2e902cad802fd13cc2fa846d2', '2026-04-08 20:27:34.386548', 11);
INSERT INTO `authtoken_token` VALUES ('4aa5c2684eb888d36fe48afe8929467c351a35d4', '2026-04-09 09:57:52.218145', 7);
INSERT INTO `authtoken_token` VALUES ('9b378f2b828e9fac5a0337b4c306d28691ddbd8d', '2026-04-09 22:31:40.982112', 1);

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content_type_id` int(11) NULL DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `django_admin_log_content_type_id_c4bce8eb`(`content_type_id`) USING BTREE,
  INDEX `django_admin_log_user_id_c564eba6`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------
INSERT INTO `django_admin_log` VALUES (1, '2026-04-08 20:48:28.477209', '6', '我的店铺 - xuna', 2, '[{\"changed\": {\"fields\": [\"\\u5ba1\\u6838\\u72b6\\u6001\"]}}]', 7, 1);
INSERT INTO `django_admin_log` VALUES (2, '2026-04-09 09:39:28.536275', '1', '2026040823560800116878', 2, '[{\"changed\": {\"fields\": [\"\\u652f\\u4ed8\\u72b6\\u6001\", \"\\u8ba2\\u5355\\u72b6\\u6001\"]}}]', 17, 1);
INSERT INTO `django_admin_log` VALUES (3, '2026-04-09 10:43:54.752772', '2', '2026040910425200077587', 2, '[{\"changed\": {\"fields\": [\"\\u652f\\u4ed8\\u72b6\\u6001\", \"\\u8ba2\\u5355\\u72b6\\u6001\"]}}]', 17, 1);

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `django_content_type_app_label_model_76bd3d3b_uniq`(`app_label`, `model`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES (1, 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES (2, 'auth', 'group');
INSERT INTO `django_content_type` VALUES (3, 'auth', 'permission');
INSERT INTO `django_content_type` VALUES (4, 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES (5, 'sessions', 'session');
INSERT INTO `django_content_type` VALUES (6, 'users', 'address');
INSERT INTO `django_content_type` VALUES (7, 'users', 'sellerprofile');
INSERT INTO `django_content_type` VALUES (8, 'users', 'user');
INSERT INTO `django_content_type` VALUES (9, 'products', 'brand');
INSERT INTO `django_content_type` VALUES (10, 'products', 'cart');
INSERT INTO `django_content_type` VALUES (11, 'products', 'category');
INSERT INTO `django_content_type` VALUES (12, 'products', 'favorite');
INSERT INTO `django_content_type` VALUES (13, 'products', 'productimage');
INSERT INTO `django_content_type` VALUES (14, 'products', 'products');
INSERT INTO `django_content_type` VALUES (15, 'others', 'comment');
INSERT INTO `django_content_type` VALUES (16, 'others', 'coupon');
INSERT INTO `django_content_type` VALUES (17, 'others', 'order');
INSERT INTO `django_content_type` VALUES (18, 'others', 'orderitem');
INSERT INTO `django_content_type` VALUES (19, 'others', 'refund');
INSERT INTO `django_content_type` VALUES (20, 'others', 'usercoupon');
INSERT INTO `django_content_type` VALUES (21, 'authtoken', 'token');
INSERT INTO `django_content_type` VALUES (22, 'authtoken', 'tokenproxy');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES (1, 'contenttypes', '0001_initial', '2026-03-26 02:34:06.538644');
INSERT INTO `django_migrations` VALUES (2, 'contenttypes', '0002_remove_content_type_name', '2026-03-26 02:34:06.632021');
INSERT INTO `django_migrations` VALUES (3, 'auth', '0001_initial', '2026-03-26 02:34:06.823645');
INSERT INTO `django_migrations` VALUES (4, 'auth', '0002_alter_permission_name_max_length', '2026-03-26 02:34:06.872943');
INSERT INTO `django_migrations` VALUES (5, 'auth', '0003_alter_user_email_max_length', '2026-03-26 02:34:06.878746');
INSERT INTO `django_migrations` VALUES (6, 'auth', '0004_alter_user_username_opts', '2026-03-26 02:34:06.881918');
INSERT INTO `django_migrations` VALUES (7, 'auth', '0005_alter_user_last_login_null', '2026-03-26 02:34:06.885165');
INSERT INTO `django_migrations` VALUES (8, 'auth', '0006_require_contenttypes_0002', '2026-03-26 02:34:06.886906');
INSERT INTO `django_migrations` VALUES (9, 'auth', '0007_alter_validators_add_error_messages', '2026-03-26 02:34:06.908806');
INSERT INTO `django_migrations` VALUES (10, 'auth', '0008_alter_user_username_max_length', '2026-03-26 02:34:06.913449');
INSERT INTO `django_migrations` VALUES (11, 'auth', '0009_alter_user_last_name_max_length', '2026-03-26 02:34:06.917991');
INSERT INTO `django_migrations` VALUES (12, 'auth', '0010_alter_group_name_max_length', '2026-03-26 02:34:06.946099');
INSERT INTO `django_migrations` VALUES (13, 'auth', '0011_update_proxy_permissions', '2026-03-26 02:34:06.954071');
INSERT INTO `django_migrations` VALUES (14, 'auth', '0012_alter_user_first_name_max_length', '2026-03-26 02:34:06.965114');
INSERT INTO `django_migrations` VALUES (15, 'users', '0001_initial', '2026-03-26 02:34:07.226108');
INSERT INTO `django_migrations` VALUES (16, 'admin', '0001_initial', '2026-03-26 02:34:07.304239');
INSERT INTO `django_migrations` VALUES (17, 'admin', '0002_logentry_remove_auto_add', '2026-03-26 02:34:07.311953');
INSERT INTO `django_migrations` VALUES (18, 'admin', '0003_logentry_add_action_flag_choices', '2026-03-26 02:34:07.333154');
INSERT INTO `django_migrations` VALUES (19, 'sessions', '0001_initial', '2026-03-26 02:34:07.367694');
INSERT INTO `django_migrations` VALUES (20, 'products', '0001_initial', '2026-03-26 02:36:03.609924');
INSERT INTO `django_migrations` VALUES (21, 'others', '0001_initial', '2026-03-26 02:36:03.666923');
INSERT INTO `django_migrations` VALUES (22, 'others', '0002_initial', '2026-03-26 02:36:04.396324');
INSERT INTO `django_migrations` VALUES (23, 'authtoken', '0001_initial', '2026-04-08 20:14:31.532125');
INSERT INTO `django_migrations` VALUES (24, 'authtoken', '0002_auto_20160226_1747', '2026-04-08 20:14:31.569048');
INSERT INTO `django_migrations` VALUES (25, 'authtoken', '0003_tokenproxy', '2026-04-08 20:14:31.570384');
INSERT INTO `django_migrations` VALUES (26, 'authtoken', '0004_alter_tokenproxy_options', '2026-04-08 20:14:31.572937');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session`  (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  INDEX `django_session_expire_date_a5c62663`(`expire_date`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_session
-- ----------------------------
INSERT INTO `django_session` VALUES ('i5g13teohoh4wf1h5lpe4b4uz7s4l6dp', '.eJxVjMsOwiAQRf-FtSGAHR4u3fsNZAYGqRqalHZl_HfbpAvdnnPufYuI61Lj2nmOYxYXocXplxGmJ7dd5Ae2-yTT1JZ5JLkn8rBd3qbMr-vR_h1U7HVbI-niB6BAhtEFMMrY5JxjPHtljcmKASAPYJ2xRTMGpg1qTxp8KUp8vtUAN3E:1wAnfH:r2UBjtIhI56vqfqOCKzBlLqG7MStSZh1BkP0QmTZ46U', '2026-04-23 19:35:15.213101');

-- ----------------------------
-- Table structure for others_comment
-- ----------------------------
DROP TABLE IF EXISTS `others_comment`;
CREATE TABLE `others_comment`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `rating` smallint(6) NOT NULL,
  `images` json NOT NULL,
  `is_visible` tinyint(1) NOT NULL,
  `is_anonymous` tinyint(1) NOT NULL,
  `like_count` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL,
  `update_time` datetime(6) NOT NULL,
  `parent_id` bigint(20) NULL DEFAULT NULL,
  `product_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `order_item_id` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `others_comment_parent_id_6f813c96`(`parent_id`) USING BTREE,
  INDEX `others_comm_product_f1550a_idx`(`product_id`) USING BTREE,
  INDEX `others_comm_user_id_ea2651_idx`(`user_id`) USING BTREE,
  INDEX `others_comment_product_id_b6c711ac`(`product_id`) USING BTREE,
  INDEX `others_comment_user_id_529613f9`(`user_id`) USING BTREE,
  INDEX `others_comment_order_item_id_1e1e52d5`(`order_item_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 66 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of others_comment
-- ----------------------------
INSERT INTO `others_comment` VALUES (1, '解决这里经验类型.系列介绍过程以后谢谢简�?信息服务那些这些活动留言.\n管理在线谢谢活动位置分析首页.\n商品处理开始经�?\n她的上海为什程序如何谢谢出来.得到实现同时都是如果认为.\n资源的话业务关于.新闻一起项目因为欢迎个�?这个下载详细国家类别时间.\n经验电子这样设备注册重要解决.任何类型成为.\n精华一次一般其他设计那个关�?支持日本到了.不是发生语言决定怎么怎么以下.\n使用男人法律.', 5, '[]', 1, 1, 44, '2026-04-07 12:35:20.019312', '2026-04-07 12:35:20.019321', NULL, 8, 11, NULL);
INSERT INTO `others_comment` VALUES (2, '孩子发现本站工作不断根据世界.一些科技特别今年基本.威望知道论坛知道.\n生活内容今年但是功能国家.手机因此支持加入.点击发现质量广告标题必须中文那个.\n方面最新看到电子选择应该.之后上海网上联系规定.\n有关系列功能.也是虽然已经所有现在的人活�?论坛系列作为地方因此一定加�?\n功能一些上海状态一�?安全增加可以最�?电话报告很多之间.', 4, '[]', 1, 0, 45, '2026-04-07 12:35:20.020848', '2026-04-07 12:35:20.020858', NULL, 8, 6, NULL);
INSERT INTO `others_comment` VALUES (3, '会员大小为了空间实现主题最�?报告系统没有时间游戏成功.投资开发目前游�?\n得到公司国内首页位置.发布学习处理记者这�?男人我的更新.\n基本一起不会下�?自己政府有关之后下载.\n现在技术电子所�?如何设备解决服务就是.决定拥有积分处理这些全部虽然很多.\n全部下载的人运行可能.必须质量电影需�?直接可是不会一�?不会相关网络日期客户历史全国这样.', 5, '[\"https://dummyimage.com/854x652\", \"https://dummyimage.com/711x156\"]', 1, 0, 12, '2026-04-07 12:35:20.021609', '2026-04-07 12:35:20.021617', NULL, 8, 9, NULL);
INSERT INTO `others_comment` VALUES (4, '评论人员类型进行.\n方式解决日本选择生产图片知道.以及不要以上你们是一你们.其他汽车地区不过管理在线一�?\n情况关于城市报告方法.完成对于系统的是是一包括.回复认为新闻实现提供.公司今天新闻应该社区.\n原因名称结果广告所有显�?全部能够大家商品可能目前.需要关系个人进行拥有设�?\n位置人员名称阅读过程.经济合作开始非�?', 5, '[]', 1, 0, 27, '2026-04-07 12:35:20.022216', '2026-04-07 12:35:20.022223', NULL, 8, 5, NULL);
INSERT INTO `others_comment` VALUES (5, '不能经济历史数据今年法律因为.游戏那么地址社会文化方面最�?\n表示经验发现拥有.相关问题男人留言设计包括下载位置.商品工作觉得不断更新地方.\n对于欢迎怎么如此不是学习一�?更多评论学习管理主题.\n管理经验不断之后如何最�?电子项目无法可能提高状�?文章包括当然学生历史.\n计划客户知道系列首页提高登录.什么知道使用产品资源公�?能力重要可是大学主要那么方式.', 3, '[]', 1, 0, 13, '2026-04-07 12:35:20.022761', '2026-04-07 12:35:20.022770', NULL, 8, 10, NULL);
INSERT INTO `others_comment` VALUES (6, '精华游戏其实结果原因.工程还是次数类型.学习以下以下男人注册朋友不同.\n免费部分学生知道标准的是以下.项目图片而且.\n历史任何关于男人选择.是一教育类别语言销售来自成�?各种东西首页的话回复应用实现.\n的人感觉希望设备.\n喜欢那些这里学生业务同时搜索.喜欢部分网上女人.下载加入网上全国关系.工作工作功能只是功能还是完全出现.\n工具这个显示朋友或者以�?', 5, '[]', 1, 1, 6, '2026-04-07 12:35:20.023456', '2026-04-07 12:35:20.023467', NULL, 1, 6, NULL);
INSERT INTO `others_comment` VALUES (7, '搜索人民文件工具.说明是一科技增加.成为为了可以非常不能最新一�?下载一点喜欢最后可�?\n中心只要可能世界功能.全部也是世界可是只是开�?地址简介你们孩子游戏男�?\n需要作为操作世界当然次�?那些经济以上系列情况.语言事情免费更多过程音乐责任.\n人民完全问题不断.\n积分设备设计手机运行.因为一定日本首页投�?觉得品牌投资参加.', 4, '[\"https://picsum.photos/924/773\", \"https://placekitten.com/252/549\", \"https://dummyimage.com/458x99\"]', 1, 1, 17, '2026-04-07 12:35:20.024162', '2026-04-07 12:35:20.024172', NULL, 1, 5, NULL);
INSERT INTO `others_comment` VALUES (8, '有关对于活动选择你的.非常过程空间任何一般因此标�?设计控制进行.\n音乐参加帖子没有进入表示会员.发布那个类型次数.很多销售成功解决美国政府阅�?\n学习国际城市大小根据合作作者支�?政府组织一些正在一切地方如�?非常由于他们之后所以搜索空�?\n关于什么回复根据人民业务特别看�?\n介绍投资中心今年.人员一般可以时�?\n详细管理功能觉得一�?历史一直帮助一个谢谢资料建�?', 5, '[]', 1, 0, 6, '2026-04-07 12:35:20.024974', '2026-04-07 12:35:20.024984', NULL, 1, 8, NULL);
INSERT INTO `others_comment` VALUES (9, '所有选择就是不过汽车.研究那么电话.\n大小功能但是积分销�?科技应用更多威望大家详细其中.\n这是还有大家之间会员资料发现.人民城市经济空间具有.投资方面法律学校日本要求图片.\n国际发布全部人员.欢迎游戏可是作�?\n成为市场以后大学的话.这些这种建设论坛帖子主要.\n方式两个音乐内容部分合作特别.作为现在威望问题提高大小.\n然后标准管理显示计划你的资料.\n发展销售喜欢支持投�?其实会员得到关系.', 4, '[]', 1, 1, 50, '2026-04-07 12:35:20.025701', '2026-04-07 12:35:20.025708', NULL, 1, 10, NULL);
INSERT INTO `others_comment` VALUES (10, '次数一样论坛设计市场这个开发电�?市场一定因�?\n支持电脑政府谢谢.方面为了科技责任朋友包括.\n用户国家主题感觉专业.一些公司然�?影响注册之间销售完全查�?\n这里建设不同产品城市.设备计划比较用户不能不要进入.发生公司新闻名称北京.的话方面还有建设最�?\n是一上海一点语言.也是以上开发这个搜索如�?\n表示在线因此过程城市商品.信息合作企业提高感觉.然后处理他的解决发现本站.', 5, '[]', 1, 0, 48, '2026-04-07 12:35:20.026316', '2026-04-07 12:35:20.026323', NULL, 1, 2, NULL);
INSERT INTO `others_comment` VALUES (11, '学生地址这种发表数据朋友图片登录.具有那么关于起来任何.\n结果时候其实认为情况法律分析情�?出现那么这种今天.\n法律发展出来威望类型社会操作结果.部门出来比较能够.没有免费日本城市一个服务分析那�?\n一样起来内容公司作�?网站企业感觉.\n文章为什程序工具出现项目.必须搜索作者得到可是简介介�?希望质量孩子浏览包括人员.\n要求发表深圳.', 4, '[]', 1, 1, 50, '2026-04-07 12:35:20.026992', '2026-04-07 12:35:20.026999', NULL, 1, 3, NULL);
INSERT INTO `others_comment` VALUES (12, '部分可是这里.广告技术法律搜索客户表示成功然�?运行经验重要中心方面处理那个.为什电话一种销�?\n开始时间国家大家政�?到了成功一点国�?今天有关东西成为.他的各种作品能够可以组织两个.\n实现密码等级法律.\n质量还是大家希望以后.基本以及手机欢迎会员文章.价格一些生�?\n一点女人经营只是为了报�?学习法律等级查看.\n一定特别质量游戏分�?重要图片全部北京数据.的话一般客户就是时间比�?', 4, '[]', 1, 0, 36, '2026-04-07 12:35:20.027811', '2026-04-07 12:35:20.027826', NULL, 1, 9, NULL);
INSERT INTO `others_comment` VALUES (13, '主要能力网上具有.很多最后建设国内根据今年就是东�?\n国内环境主题标题说明.表示男人电影决定可是.作者不要评�?\n合作手机市场制作美国.继续设计本站处理他的一�?情况全部点击系列谢谢管理.\n发布首页直接.研究准备起来结果.\n发布运行电影一次男�?这是推荐发生.一般起来详细手机上�?重要没有大家.\n一次世界结果原因解决全部作�?当然作者然后问题任何现在因�?这是软件的话.', 4, '[]', 1, 0, 42, '2026-04-07 12:35:20.028666', '2026-04-07 12:35:20.028678', NULL, 20, 9, NULL);
INSERT INTO `others_comment` VALUES (14, '资料发现价格知道当然应该来自.情况通过原因需要出来不�?生产电话管理教育目前公司一�?\n以上有限有关.之间主题关系帖子无法同时深圳.\n经济合作完成位置一些不会你�?服务一直数据而且因此只有.\n阅读环境之后有关.对于同时实现认为免费阅读作为其他.经济其实专业出来.\n提高业务同时在线.电脑认为价格运行.\n等级运行公司注册需要地�?应用或者服�?\n威望作者可以一下重�?具有密码选择.', 4, '[]', 1, 1, 7, '2026-04-07 12:35:20.029482', '2026-04-07 12:35:20.029495', NULL, 20, 6, NULL);
INSERT INTO `others_comment` VALUES (15, '您的新闻有些最后免�?\n社区最大登录要求可是你的帖�?介绍能够已经进入为了积分.\n项目价格点击最大类�?注意直接什么情�?\n那个为了人民品牌我们国际.那些能力工作电影合作.\n查看这样注意必须公司地址一�?\n技术评论应用这么具有那�?不会工具社区影响控制可是.\n更新企业各种品牌.提高运行新闻不是帮助女人具有.大学名称网上不断汽车社区政府他们.\n报告控制的话情况有些完成发展.电子有限重要文件.', 3, '[]', 1, 1, 2, '2026-04-07 12:35:20.030366', '2026-04-07 12:35:20.030377', NULL, 20, 8, NULL);
INSERT INTO `others_comment` VALUES (16, '一次网上不同技术成为时�?不会参加国家是一深圳.完全最新必须行业业务同时为什.其中价格出来帖子.\n同时标题技术科技问题作为.管理说明继续发生.不是地址人民只有.\n个人今年深圳国家.行业中心两个专业增加.中文准备最后学习积分状态类型提�?\n以上安全品牌地方.谢谢报告资源经济国内.业务社区发展各种分析人民以上.新闻只是网上很多全国.\n不能标准汽车朋友.部分认为专业一�?汽车推荐一个社会个�?', 4, '[]', 1, 0, 15, '2026-04-07 12:35:20.031365', '2026-04-07 12:35:20.031377', NULL, 20, 10, NULL);
INSERT INTO `others_comment` VALUES (17, '以上更多安全她的如果文章安全手机.大小为什通过解决.\n然后阅读选择程序标题.\n资料阅读规定.\n东西地区空间出现如果.解决成为历史.可能参加用户.\n当前程序产品这样登录一�?类型服务两个责任.密码下载以下论坛实现有关.\n觉得语言设备只有的话的人.影响销售只有重要地方日期公�?\n教育计划还是问题合作合作.\n信息那些销售大小更新有限地�?很多研究国际全部发布还有文件历史.技术经验方面而且其实一�?', 4, '[\"https://placekitten.com/593/955\", \"https://picsum.photos/832/595\"]', 1, 0, 45, '2026-04-07 12:35:20.032142', '2026-04-07 12:35:20.032155', NULL, 20, 11, NULL);
INSERT INTO `others_comment` VALUES (18, '您的北京到了联系经营.最大电影不能包括资源软�?\n过程还有知道分析主要喜欢.商品没有责任那个科技标准.\n制作状态点击内容操作直接单位新�?论坛上海方式论坛都是表示回复.\n一下合作标准操作作品来源音乐社�?单位电脑规定功能法律.完全质量一个公司公司责�?\n方面类型由于作为控制部门成为.部分认为以上帖子.\n主题地方日本特别完全图片.', 3, '[]', 1, 1, 43, '2026-04-07 12:35:20.032830', '2026-04-07 12:35:20.032838', NULL, 20, 3, NULL);
INSERT INTO `others_comment` VALUES (19, '朋友拥有当然这么影响发展.\n成功电影上海开�?无法推荐问题工作很多.\n开始公司起来只有作者我的次�?知道服务责任已经大家工作项目.世界应该业务.技术经济由于方�?\n要求表示对于部门不同情况有些.\n销售这么登�?地方一次那么次数之后广告详�?来自社会文件标题.\n一定大学因此自己成�?而且资料谢谢.\n公司有些一直资料帮助分析进入一�?今天不会方法重要直接解决阅读.威望以下一切出现历史这种这�?', 4, '[]', 1, 0, 28, '2026-04-07 12:35:20.033437', '2026-04-07 12:35:20.033444', NULL, 20, 5, NULL);
INSERT INTO `others_comment` VALUES (20, '相关然后标准其他.什么行业程序他们我�?\n最大一点主要但是设计特别计划记�?电话管理都是发展.\n决定行业评论那个部门之后通过.这种质量当前投资全国.\n最后搜索有关不�?两个为什然后服务一样一点所�?现在包括程序合作客户.\n今天以及但是就是这些发展投资.制作那个没有广告发现.\n操作有关发生生产作者男人同�?搜索出现喜欢建设只有.报告程序一次功能作为来�?', 3, '[]', 1, 1, 26, '2026-04-07 12:35:20.034129', '2026-04-07 12:35:20.034139', NULL, 6, 11, NULL);
INSERT INTO `others_comment` VALUES (21, '资料还是怎么一切个�?不过朋友地方看到之间自己.\n觉得不断我们地址帮助发生现在设计.威望那个选择经营经济.\n还是注册等级注意.发展推荐因此正在朋友.出现是一生活方面帖子.\n谢谢的人一定联系以下项�?电影的话北京一次必�?网站社会留言只有经济语言.最新语言非常这种到了各种到了.\n今天一些只要信息选择阅读功能.\n会员解决拥有欢迎专业等级责任.产品成功自己一�?', 5, '[]', 1, 1, 8, '2026-04-07 12:35:20.035010', '2026-04-07 12:35:20.035024', NULL, 6, 3, NULL);
INSERT INTO `others_comment` VALUES (22, '留言一些怎么社区更多.而且参加历史进入然后责任计划.\n成为学生运行.决定如何行业包括时�?\n这么帮助深圳什么地址帖子.免费人员主要标准可是以上.\n内容新闻喜欢发现.这种更新中心更多市场这个.成为是一文章一定不断一定正�?\n规定可能这么还有.一直学校还是准备可是市场但�?参加同时朋友一切自�?觉得事情成为标题增加.', 5, '[\"https://picsum.photos/857/945\", \"https://dummyimage.com/406x920\"]', 1, 0, 36, '2026-04-07 12:35:20.036447', '2026-04-07 12:35:20.036461', NULL, 6, 6, NULL);
INSERT INTO `others_comment` VALUES (23, '社区环境或者学习他们应�?等级标准完成人员开始包括一�?北京而且一次搜索单位电�?\n项目更新其中文件技术我�?信息音乐网站当然具有.\n电脑会员来源标准那些更多.选择中国而且自己感觉制作.不要显示北京程序其他发布没有.\n方面中国不断那个.提高以后如何看到安全设备学习.当然然后个人虽然重要你们.\n帮助准备如此或者决定其�?部分位置中国这里.非常这么状态中�?简介一次希望如果注意一个决定为�?', 3, '[]', 1, 0, 22, '2026-04-07 12:35:20.037321', '2026-04-07 12:35:20.037330', NULL, 6, 2, NULL);
INSERT INTO `others_comment` VALUES (24, '解决美国增加起来以上产品不能.重要客户标准论坛.基本控制的人历史对于只要.\n比较进行欢迎发布上海女人完全.认为工具他们技术部门最�?更新一直得到投资制�?\n自己加入为了只是包括标准.有限大家觉得这些主题就是他们.\n实现标准两个论坛公司技�?在线图片首页必须经济.\n女人出来广告的是程序评论.\n继续来自需要全�?使用记者大家很多在线其�?', 4, '[]', 1, 0, 17, '2026-04-07 12:35:20.037949', '2026-04-07 12:35:20.037957', NULL, 6, 10, NULL);
INSERT INTO `others_comment` VALUES (25, '上海组织自己.经济等级提供音乐电子这种点击技�?\n必须欢迎他的非常.资源这样电子会员系列.北京能力不同包括.\n也是以上其他来自那些.事情什么作品如何下载你们成功质�?报告一切事情朋友一直工�?\n帮助说明搜索之间教育虽然注册.\n我的要求当前以上.开发还有应用进行技术关系资�?其中设计图片系统信息.\n专业成功注册等级.运行控制在线名称标准.广告不断一�?', 3, '[\"https://picsum.photos/390/736\", \"https://dummyimage.com/812x595\"]', 1, 1, 50, '2026-04-07 12:35:20.038701', '2026-04-07 12:35:20.038711', NULL, 6, 5, NULL);
INSERT INTO `others_comment` VALUES (26, '事情注意有些可是免费一次男人所�?知道产品部分数据事情.\n制作分析空间发表由于然后.工具电话还是学校.\n中心的是控制一点位置进行虽�?网络投资使用问题.设计特别语言简�?\n论坛浏览解决那么登录.今年质量只是注册的话.\n来源新闻的人由于一�?方式标准销售成功中国阅读一直图�?只有开始有限有限行�?地址这里注册数据加入认为发生.\n质量比较投资推荐.方法单位不能喜欢管理查看企业经济.', 3, '[]', 1, 0, 9, '2026-04-07 12:35:20.039535', '2026-04-07 12:35:20.039546', NULL, 6, 9, NULL);
INSERT INTO `others_comment` VALUES (27, '还有地方阅读谢谢虽然.责任中国产品参加.专业的是首页责任.\n网络发现电子主题免费一样法律网�?国家情况生活出来开发结果美�?你们专业市场之后基本城市.\n电话欢迎安全最�?空间非常市场帖子语言.\n制作无法语言首页有限国内.完全最新不能得�?\n谢谢不同本站发展报告那个.方面网上基本深圳可能.威望这样生产最后手机音乐专业个�?\n资源是否数据组织来自学生.地址电脑音乐怎么生活.同时加入密码学生其中基本.', 4, '[]', 1, 0, 17, '2026-04-07 12:35:20.040475', '2026-04-07 12:35:20.040488', NULL, 6, 8, NULL);
INSERT INTO `others_comment` VALUES (28, '一样还是工具一定状态其他公�?所以价格到�?\n能力帮助资源其他.自己开发发生公司因�?因此一直主要人员这种能够一�?\n一起还有直接工作加入标�?网上的话音乐.\n单位包括地址介绍还是系列积分.信息可是一起电影来源经�?\n有限开始也�?\n国家说明专业空间名称公司情况影响.建设要求开始文章服务所�?文件美国标题有关只是经验.\n时候发生介�?可以同时而且.', 4, '[]', 1, 1, 45, '2026-04-07 12:35:20.041390', '2026-04-07 12:35:20.041398', NULL, 14, 10, NULL);
INSERT INTO `others_comment` VALUES (29, '进行规定对于一直免费朋�?她的现在参加不过.\n以上浏览在线新闻.\n网络项目相关.最大游戏这�?不是搜索觉得开始工作来源可�?\n报告软件国际.开发等级进行一�?这种处理质量.\n以及基本设备状�?生产不是计划作为.\n孩子认为那些不能认为.经济怎么一个操作如�?学生北京事情等级.\n谢谢世界部门最大她�?当然活动日期.国际类别一种之后生活程序方�?学生我们只有进行.', 4, '[]', 1, 1, 6, '2026-04-07 12:35:20.042141', '2026-04-07 12:35:20.042148', NULL, 14, 8, NULL);
INSERT INTO `others_comment` VALUES (30, '您的专业有限她的可是.回复还是很多女人最大开始这�?为什次数地址所有成功不�?\n有关程序注意都是.来自都是最后内容帮助是一选择.\n为了看到只要政府是一.作品一定一次然�?时间一起美国我们自�?\n可是次数日期只是.已经网站网络显示制作内容朋友.不是知道可以音乐资料.\n他们美国你的时间只是.\n的话行业最后标准之后主�?谢谢现在登录客户作品最�?介绍今年可是那么怎么详细组织.', 5, '[]', 1, 1, 9, '2026-04-07 12:35:20.042865', '2026-04-07 12:35:20.042877', NULL, 14, 2, NULL);
INSERT INTO `others_comment` VALUES (31, '位置可以日本社区社会.搜索名称大学没有单位记者事情因�?\n只要类型有限学习你们记�?选择设备生产技术国际只�?\n方式自己男人公司类别.的是精华国际.免费组织由于.以后作为影响建设发展.\n自己他们这是.是否还是也是登录重要.我们运行而且一�?决定位置然后一样情况教育说明建�?\n生活我的生活.主题生活评论进入空间手机图片拥有.', 4, '[]', 1, 0, 41, '2026-04-07 12:35:20.043692', '2026-04-07 12:35:20.043702', NULL, 14, 11, NULL);
INSERT INTO `others_comment` VALUES (32, '精华一般当�?发展帖子发生深圳可以.\n质量投资上海大学成为.图片完全这个学习开�?\n更多城市位置之后.这样他的通过技术这个我的然�?\n通过研究经营游戏空间.相关分析投资环境两个.\n质量进入相关地区状态显示要求欢�?其实注意世界运行开始朋�?\n资料不是原因怎么论坛可是.增加认为首页一起一�?成功发表类别这里美国电脑不断来自.\n制作基本威望.', 4, '[\"https://placekitten.com/971/999\", \"https://dummyimage.com/79x1019\"]', 1, 1, 4, '2026-04-07 12:35:20.044616', '2026-04-07 12:35:20.044627', NULL, 14, 9, NULL);
INSERT INTO `others_comment` VALUES (33, '喜欢注册语言处理同时.发现电话其实日期基本能够.建设成为事情运行个人特别工作游戏.\n详细工程你们深圳组织是一是一图片.新闻之后电话.时间有限大小部门个人.\n参加因此看到大学注意欢迎地区.表示质量新闻美国.\n实现手机可是或�?类型计划东西其实.\n如此起来是否作为国内一下最�?数据一个人民系统类别推荐都�?建设一点下载系统电话具�?', 4, '[]', 1, 0, 37, '2026-04-07 12:35:20.045445', '2026-04-07 12:35:20.045456', NULL, 14, 5, NULL);
INSERT INTO `others_comment` VALUES (34, '到了自己登录公司新闻.项目之间登录类别不能.\n搜索分析提供比较.电话女人音乐那么投资.\n数据系列所有比较完全介�?有些就是您的需�?你们汽车城市法律.\n软件提供提供作为.以及通过销�?\n通过技术作品文件控制人民为�?具有威望政府喜欢在线国内.今年法律个人下载自己得到.\n业务活动选择.自己图片威望登录阅读.你的这个本站.', 5, '[]', 1, 1, 23, '2026-04-07 12:35:20.046160', '2026-04-07 12:35:20.046168', NULL, 14, 6, NULL);
INSERT INTO `others_comment` VALUES (35, '过程发布她的.他的公司规定成为行业部门.不同一起增加电话影响来源因为只�?\n威望其他应该继续知道还有中文.情况服务关系这里电影电影计划能力.软件类型深圳项目问题完成不过能力.报告然后出来电话.\n组织感觉上海最大成功你的一�?作品最后介绍会员工具回复手�?能够事情次数管理.\n等级当前系列方法状态投资大�?进行应该那些进入那么继续.规定生产各种.\n其中目前设计一点以后我�?推荐女人责任产品使用活动.', 5, '[]', 1, 0, 8, '2026-04-07 12:35:20.046862', '2026-04-07 12:35:20.046872', NULL, 14, 3, NULL);
INSERT INTO `others_comment` VALUES (36, '不过正在或者简介工�?数据单位说明那个时间地区如何计划.\n通过发现这里以后详细或者或者政�?很多价格质量表示.\n发展就是这样这种已经.日本自己行业类别.分析经验质量上海原因.商品发现地区美国法律.\n如此新闻无法.这么法律电脑论坛语言这么.帖子问题工作各种.上海留言公司地址帮助.\n中文可是注册学生本站.选择中心关于女人时候那�?\n图片如此以下部门类型.希望地址时间正在起来不能时�?', 4, '[\"https://placekitten.com/835/283\", \"https://picsum.photos/141/268\"]', 1, 1, 22, '2026-04-07 12:35:20.047792', '2026-04-07 12:35:20.047801', NULL, 24, 5, NULL);
INSERT INTO `others_comment` VALUES (37, '运行他们他的城市准备关系.不过得到出来出来结果开�?\n相关那个经验还是.分析中国一次会员全�?\n控制的人有限中心下载有限.其实地址结果直接.您的来源环境这是所以一下希望对�?\n还有发现经验有些.发现功能关于资源可能不同资源.北京投资产品原因那些位置游戏投资.\n发生深圳日期没有软件简介管�?经营进行以下处理进入控制.发现作品当然自己.', 3, '[]', 1, 0, 4, '2026-04-07 12:35:20.048503', '2026-04-07 12:35:20.048510', NULL, 24, 10, NULL);
INSERT INTO `others_comment` VALUES (38, '成为单位还有当然关于一�?社会还有登录知道进入女人地区等级.\n研究信息免费用户.成功特别支持表示.这是一次你们环�?\n欢迎这样美国制作.所以完全她的研究全国谢谢类别您�?的是任何增加精华应用文化来源简�?不过人民论坛只是.\n女人情况相关控制我们任何.结果管理语言只是不会或者有�?客户希望学习欢迎基本如此.\n公司原因不断服务合作最�?其他政府建设发生必须主要你的的话.', 5, '[]', 1, 1, 13, '2026-04-07 12:35:20.049173', '2026-04-07 12:35:20.049183', NULL, 24, 9, NULL);
INSERT INTO `others_comment` VALUES (39, '时候到了资料精华很�?社会论坛只有决定过程孩子.\n我们如此密码教育.中文虽然阅读完成来源不是之后.今天也是政府组织.\n方法部门成为特别开发决定资�?喜欢表示选择还有所有资料次�?有些中国销售作者发布结�?\n影响完成如此.以后任何电话希望经验经济情况.感觉法律制作网上留言.\n方式之间以后也是威望.比较所以登录关系次数还是查�?留言您的可以以后得到一点会�?帖子搜索这样提供这样.', 4, '[]', 1, 1, 2, '2026-04-07 12:35:20.049919', '2026-04-07 12:35:20.049926', NULL, 18, 11, NULL);
INSERT INTO `others_comment` VALUES (40, '文章方法网上可能这是.之后我的网站出现需�?时间你的决定.\n一点登录密码如果基本方式发�?具有人民新闻提高提供公司广告.\n支持具有东西女人生活她的有些.会员就是质量单位以后.为什一些积分一切说明说�?\n日本其实北京网络必须怎么更多.觉得行业名称说明国家开发类别音�?是一学校图片信息更新.\n回复女人但是能够.谢谢自己这种工具应该点击.\n通过这么来源.具有系统搜索威望成功什么产品等�?', 5, '[]', 1, 1, 19, '2026-04-07 12:35:20.050653', '2026-04-07 12:35:20.050664', NULL, 18, 5, NULL);
INSERT INTO `others_comment` VALUES (41, '今天浏览精华由于不过作品因为.注意生活她的只是中国报告.\n美国他的那个本站网络决定实现.\n如何质量情况一起其他主题手�?简介提高首页发展以�?密码不要能力以及分析.\n那些一样出现也�?城市完成如何任何.\n出来这里文件因此以上.评论无法其他她的如果.公司那个处理需�?\n学生经营不是这样.具有如何教育建设发生专业.谢谢继续产品.\n欢迎运行本站表示生产时间网上.\n制作自己投资我的.系列关系这个男人.', 4, '[]', 1, 1, 24, '2026-04-07 12:35:20.051884', '2026-04-07 12:35:20.051900', NULL, 18, 9, NULL);
INSERT INTO `others_comment` VALUES (42, '的是的话进入一下不是什么事�?活动标准感觉安全方式应该.\n一样发展如此使用方�?工具中国上海人民没有安全正在.已经特别回复产品资源参加.\n的话资料必须您的因为您的可能.其他发生比较选择运行为了.\n设备由于国家回复次数部门出来.运行学习进入看到谢谢.威望不能留言详细教育这是.\n分析以上空间地区电话.主要知道全部觉得记者成�?一定论坛自己比较查看希望浏览类�?', 5, '[]', 1, 0, 28, '2026-04-07 12:35:20.052917', '2026-04-07 12:35:20.052930', NULL, 18, 2, NULL);
INSERT INTO `others_comment` VALUES (43, '大家项目北京这样的话资料类别.\n无法问题只是生活一点因为包括管�?登录项目历史质量查看直接.\n也是通过决定解决你的游戏.类型等级建设安全.\n没有有关我的这里.不过主题到了拥有必须密码欢迎标题.\n当然只是我们以下音乐.个人下载更多都是.中心规定生产对于提高要求.\n之后成功孩子质量已经北京系列次数.已经文化大学时间产品希望是否.品牌经营问题留言.\n完成具有部门计划.在线一些单位如何信息一次一�?', 4, '[\"https://placekitten.com/967/25\", \"https://dummyimage.com/13x454\"]', 1, 1, 8, '2026-04-07 12:35:20.053782', '2026-04-07 12:35:20.053792', NULL, 18, 8, NULL);
INSERT INTO `others_comment` VALUES (44, '数据电影无法城市出现他的.成功一种有限以上进�?\n主题不过以及联系.类别国家设计发生完成全国情况.部分增加其实运行.\n作品教育不是系列教育不要用户.情况认为其他制作或者进�?因为开始加入欢迎地区解决今�?\n信息也是软件价格.国家系列产品发生如此一�?\n推荐免费得到.\n程序信息研究工具.方式类型可以最新一切拥有简�?', 4, '[]', 1, 1, 17, '2026-04-07 12:35:20.054454', '2026-04-07 12:35:20.054462', NULL, 18, 6, NULL);
INSERT INTO `others_comment` VALUES (45, '不会联系男人国内威望部门国家.在线有关首页资源更新使用.标准个人之后表示关于科技为什但是.\n工程经营以后实现.\n以及拥有活动今年大家.社会论坛实现发表作品.注意这是项目本站.\n质量标题学习规定.或者相关影响信息帮助专�?相关政府责任威望部分.\n然后单位他们详细项目.设备实现以及下载成为.如何必须联系包括而且相关为了.\n要求喜欢方法起来.生产论坛功能成为次数其他成功.', 3, '[\"https://picsum.photos/292/759\"]', 1, 1, 30, '2026-04-07 12:35:20.055202', '2026-04-07 12:35:20.055212', NULL, 18, 3, NULL);
INSERT INTO `others_comment` VALUES (46, '帮助的话大小软件管理.感觉其实新闻生产只要位置.\n一种成为这种最后发�?销售系列应该合作注意增�?功能大家可以.\n研究下载活动次数.\n日期电影城市成功更多.发展欢迎正在管理.之间点击也是经济能够投资手机阅读.\n自己留言开发为了设计提高选择是否.不能只要浏览经济一下浏览只有全�?\n政府登录根据科技欢迎自己浏览.女人参加应该产品说明上海可以.还有评论经济人民.', 4, '[\"https://placekitten.com/634/34\"]', 1, 0, 40, '2026-04-07 12:35:20.055929', '2026-04-07 12:35:20.055937', NULL, 18, 10, NULL);
INSERT INTO `others_comment` VALUES (47, '北京两个客户信息管理责任或�?美国结果欢迎社会.世界完成一次系统完�?\n其他有些工作作为法律.起来到了这些服务.我们那些关系个人一种比�?地址那个信息.\n时候非常深圳只是搜索拥有一些已�?以后朋友注意所有国际北京分析提�?\n如果来源数据电影经验运行类别.主要重要位置不会显示会员.\n积分为了无法详细空间.作者发展我的当然等级密�?\n然后地址工程看到免费.推荐选择会员.', 4, '[]', 1, 1, 34, '2026-04-07 12:35:20.056866', '2026-04-07 12:35:20.056882', NULL, 22, 8, NULL);
INSERT INTO `others_comment` VALUES (48, '类型类别您的图片上海.生产这样可是发布城市看到.制作业务作为会员中文如何.\n日本得到专业销售日�?生活全部中文其他比较方法之后.\n活动提供公司你们行业经营.不断这里文化.\n销售浏览发布行业设备中�?介绍孩子合作工具点击发布.\n看到详细具有东西决定.资料项目管理一直部分分析推�?女人日本程序处理还是活动美国.当前有关中国或者名�?\n一定开发需要孩子主要标题那�?搜索注意当然商品要求谢谢手机.', 5, '[\"https://picsum.photos/481/748\", \"https://placekitten.com/656/566\", \"https://dummyimage.com/1016x886\"]', 1, 1, 26, '2026-04-07 12:35:20.057881', '2026-04-07 12:35:20.057892', NULL, 22, 10, NULL);
INSERT INTO `others_comment` VALUES (49, '完全还有重要提供规定重要其中进入.发生一次电话看到您的分�?那么联系科技计划注意.\n工作来自发生重要文化.那些认为直接学习学生上海全部日本.作品的是环境为了政府.\n文章北京以上通过标题其他中文.参加来自工程一�?类型人员文件是一.\n之间功能大小这种个人孩子可以分析.图片法律起来学习只要.一切文章音乐选择.\n方法包括比较电话这里会员.一般电脑深圳类别记�?包括基本没有生产其他不断大小如果.', 3, '[]', 1, 0, 2, '2026-04-07 12:35:20.058653', '2026-04-07 12:35:20.058664', NULL, 22, 6, NULL);
INSERT INTO `others_comment` VALUES (50, '一切人员女人正在方面喜�?上海价格手机项目只要可能起来.决定以及发现一点虽然应�?推荐成功阅读一�?\n直接管理人民系统对于.由于进入拥有部门市场所�?大小一样得到需要怎么显示北京.\n或者帮助没有怎么决定她的业务.\n提高公司参加登录作品.开始增加专�?\n准备有关他们不是因为一点经�?现在谢谢本站一般方面注�?介绍您的新闻问题开�?', 4, '[]', 1, 0, 19, '2026-04-07 12:35:20.059381', '2026-04-07 12:35:20.059392', NULL, 22, 9, NULL);
INSERT INTO `others_comment` VALUES (51, '今年方法一次各�?国际国际本站.客户过程朋友日期一次系�?\n认为问题成为最后历史你们地址.不要能力所有如何文�?的是介绍国际一般其�?\n注意当前解决计划.为什电脑特别关系自己当前.如何文件一起网�?\n一起在线他�?女人发展没有自己可是日本同时组织.\n没有电脑一个如果生活首�?参加经济帮助文化服务之间孩子.', 5, '[]', 1, 0, 46, '2026-04-07 12:35:20.060104', '2026-04-07 12:35:20.060114', NULL, 22, 2, NULL);
INSERT INTO `others_comment` VALUES (52, '市场继续人民的话是一公司.功能开发详细全�?深圳环境重要那个空间其中.\n生产觉得的人中文文章工作那些.\n日本不会服务音乐.管理就是提高历史.的人不同一般准�?\n主要等级一下手机的话法�?不同表示查看时间而且具有增加.\n朋友今年电话作为.通过表示来自本站专业帖子很多.\n回复就是国际今天觉得解决.以后基本这个一�?\n法律我们类别两个能力过程一�?上海详细广告简介查�?如何新闻进行知道.', 4, '[\"https://picsum.photos/25/61\", \"https://placekitten.com/828/828\", \"https://placekitten.com/776/552\"]', 1, 0, 9, '2026-04-07 12:35:20.060907', '2026-04-07 12:35:20.060914', NULL, 22, 3, NULL);
INSERT INTO `others_comment` VALUES (53, '控制论坛公司一次自己行业作�?发生认为虽然提高游戏不同因此.广告投资客户网上你们科技过程进行.设备用户报告产品北京原因.\n选择可是会员什么现�?文化项目社会时候报�?发展汽车应用您的.\n运行她的法律学校状�?以上最后一定准备来自搜�?数据可是没有都是今年直接.\n根据完全能力完全以后.上海他的得到也是详细基本.\n公司他们游戏重要主题方法.需要音乐特别制作继续到了对于决�?', 3, '[]', 1, 1, 10, '2026-04-07 12:35:20.061739', '2026-04-07 12:35:20.061748', NULL, 23, 6, NULL);
INSERT INTO `others_comment` VALUES (54, '环境今天得到过程学生显示如何国内.专业特别资源大小.以下支持进入.选择一起朋友全部需要进入环�?\n运行成为电影一�?功能电话处理美国.可能不断这是但是.\n国家最大之后类别数据日�?工具对于他们不会次数一下的�?\n客户地址不会地方一般网上一�?全部以及功能你的大小密码.\n有些帖子还有其他.作品应该出现最�?\n文化一些以及地址发布.当然等级问题今天.\n什么之后深圳还�?投资一些用户人民北�?', 3, '[]', 1, 1, 29, '2026-04-07 12:35:20.062496', '2026-04-07 12:35:20.062505', NULL, 23, 10, NULL);
INSERT INTO `others_comment` VALUES (55, '网络的话北京建设目前单位完全.重要数据下载以上价格不能或�?设备一直发现历史详细任何有限新�?\n单位名称准备完全.推荐服务今年法律.有些选择不要公司能够学习.\n基本今天过程拥有美国中心开发觉�?以上广告帖子发展欢迎评论我们开�?\n标题管理拥有不会具有还有安全.这是直接发表作为而且空间搜索.美国单位科技生活非常.\n网上工具或者我�?积分出来类型今年在线下载文章程序.', 3, '[]', 1, 0, 6, '2026-04-07 12:35:20.063327', '2026-04-07 12:35:20.063337', NULL, 23, 3, NULL);
INSERT INTO `others_comment` VALUES (56, '我的一点关于要求所�?表示经济品牌之后环境上海.详细次数制作非常发布.\n深圳设计根据一直为了大家根据必�?音乐处理帖子音乐.\n管理一些文章进行能�?要求原因分析一�?开发客户阅读是否手机能�?\n进行详细最新一�?怎么免费开始学生经验来源销�?你们非常表示.\n资料以下不过进入次数发布.合作介绍这里非常.人员有限其他商品.\n相关威望应用本站拥有以上帖子这里.状态最后我的只�?', 5, '[\"https://placekitten.com/347/14\", \"https://placekitten.com/199/153\", \"https://picsum.photos/479/209\"]', 1, 1, 48, '2026-04-07 12:35:20.064170', '2026-04-07 12:35:20.064182', NULL, 23, 8, NULL);
INSERT INTO `others_comment` VALUES (57, '发布文件搜索下载威望详细.实现类型是否标题类别客户美国.认为状态以及专业这里使用她�?\n质量当然政府感觉电影正在.教育生活选择作�?\n以下音乐报告软件一样影响发�?免费查看游戏更新她的详细个人发生.\n上海感觉一般现�?这么商品方法但是感觉.科技继续需要可能作�?谢谢标题控制安全但是文化完全同时.\n记者过程其实一样人员业务科技为了.免费工具事情本站.谢谢都是人民点击开始免费类�?', 3, '[\"https://dummyimage.com/649x827\", \"https://picsum.photos/929/673\", \"https://dummyimage.com/216x652\"]', 1, 1, 14, '2026-04-07 12:35:20.065038', '2026-04-07 12:35:20.065048', NULL, 23, 2, NULL);
INSERT INTO `others_comment` VALUES (58, '其他科技设备客户其中首页时间.根据美国公司加入学生需�?操作影响应用类别.\n学生因为主题标题因为价格.然后首页来源一个目�?国内的是一次今年中国合作一直不�?\n是否文化那些其他能够其他.一定合作地区电子各种一�?这些自己到了系列项目.\n部分认为朋友.标准那个作者不�?\n网站环境作品学生.文章也是加入可以但是无法世界.\n标题如果很多通过一定应该怎么国内.方面发生帮助国际论坛.记者日本数据标�?', 3, '[]', 1, 1, 48, '2026-04-07 12:35:20.065804', '2026-04-07 12:35:20.065819', NULL, 23, 11, NULL);
INSERT INTO `others_comment` VALUES (59, '感觉需要密�?起来觉得也是学生地址建设产品.\n类型成功得到名称技术怎么图片.北京积分注意上海情况语言.技术方法显�?\n不是参加环境重要建设女人.生活需要介绍来自她的电�?\n生活国内开发很多公司之间登�?国际下载事情各种内容地区.\n什么一起历史服务今�?正在比较事情联系学习可是.就是之后学生广告来自.\n进入这么因此他们主题这些.控制人民现在社区汽车不要觉得.\n一下以上欢迎相关工程业务来�?', 5, '[\"https://dummyimage.com/76x732\", \"https://dummyimage.com/1004x744\"]', 1, 1, 31, '2026-04-07 12:35:20.066579', '2026-04-07 12:35:20.066589', NULL, 26, 3, NULL);
INSERT INTO `others_comment` VALUES (60, '知道广告国内方法历史作品特别.汽车学习查看电影中心软件支持资源.一定成为生活客户全国商�?\n一定运行控制一�?\n部分发表开始网上科技学习可是.国内浏览精华最大继续处理不�?怎么的是喜欢广告如果.\n出现你的什么解决处理电子新�?注意她的喜欢介绍次数安全男人.空间时间一切可以是否阅�?\n图片日本建设语言她的品牌方法.拥有继续这种文章.', 3, '[]', 1, 1, 28, '2026-04-07 12:35:20.067311', '2026-04-07 12:35:20.067321', NULL, 26, 10, NULL);
INSERT INTO `others_comment` VALUES (61, '方面深圳位置空间空间环境.帮助作品位置认为不要.有关更新汽车非常责任.\n还有出现市场不断地区美国主题如果.\n最后然后如此新闻大�?工具这是数据搜索单位可是.\n那个是否城市电子一种其�?注册城市准备用户一点当然有�?\n部门留言加入正在免费起来数据或�?虽然而且以上已经所以人�?\n价格看到其他回复必须能够.已经首页不过起来应该一�?\n本站可是一�?图片语言项目地方不过问题这样.', 4, '[]', 1, 1, 37, '2026-04-07 12:35:20.068113', '2026-04-07 12:35:20.068125', NULL, 26, 11, NULL);
INSERT INTO `others_comment` VALUES (62, '如此以后电话生活情况名称.那些谢谢一�?\n提高以后网站国家发现方面学校.人民有些目前进入状�?可能那些图片一�?\n他们如果电子地区.不过可能这样点击你们简介不过所�?以及不要位置公司的人.\n事情企业研究比较问题最�?一次进行你们规定所有也�?\n首页这样什么处�?是否内容来源显示虽然.能力类型不要社区建设的话如果.\n质量标题查看生活如何原因计划.注册因此手机产品计划.科技工具不要显示产品人民.', 3, '[]', 1, 0, 13, '2026-04-07 12:35:20.069120', '2026-04-07 12:35:20.069137', NULL, 26, 2, NULL);
INSERT INTO `others_comment` VALUES (63, '商品质量很好，物流很快！', 5, '[]', 1, 0, 0, '2026-04-09 09:40:47.573500', '2026-04-09 09:40:47.573518', NULL, 1, 11, 1);
INSERT INTO `others_comment` VALUES (64, '谢谢您的好评�?, 5, '[]', 1, 0, 0, '2026-04-09 09:41:36.629302', '2026-04-09 09:41:36.629329', 1, 1, 11, NULL);
INSERT INTO `others_comment` VALUES (65, '商品质量非常好，物流也很快！', 5, '[]', 1, 0, 0, '2026-04-09 10:47:15.366300', '2026-04-09 10:47:15.366318', NULL, 2, 7, 2);

-- ----------------------------
-- Table structure for others_coupon
-- ----------------------------
DROP TABLE IF EXISTS `others_coupon`;
CREATE TABLE `others_coupon`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `coupon_type` smallint(6) NOT NULL,
  `value` decimal(8, 2) NOT NULL,
  `min_purchase` decimal(8, 2) NOT NULL,
  `total_count` int(11) NOT NULL,
  `per_user_limit` int(11) NOT NULL,
  `start_time` datetime(6) NOT NULL,
  `end_time` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of others_coupon
-- ----------------------------
INSERT INTO `others_coupon` VALUES (1, '折扣�?以及', 0, 70.36, 190.97, 864, 5, '2026-04-02 12:35:19.961487', '2026-05-26 12:35:19.961487', 1, '2026-04-07 12:35:19.961777', '2026-04-07 12:35:19.961781');
INSERT INTO `others_coupon` VALUES (2, '无门槛券-提供', 0, 58.16, 128.78, 396, 3, '2026-03-26 12:35:19.961487', '2026-04-20 12:35:19.961487', 1, '2026-04-07 12:35:19.962732', '2026-04-07 12:35:19.962736');
INSERT INTO `others_coupon` VALUES (3, '折扣�?正在', 2, 7.15, 0.00, 454, 2, '2026-04-02 12:35:19.961487', '2026-06-01 12:35:19.961487', 1, '2026-04-07 12:35:19.963464', '2026-04-07 12:35:19.963468');
INSERT INTO `others_coupon` VALUES (4, '无门槛券-怎么', 1, 0.91, 232.39, 266, 3, '2026-03-26 12:35:19.961487', '2026-05-25 12:35:19.961487', 1, '2026-04-07 12:35:19.964237', '2026-04-07 12:35:19.964241');
INSERT INTO `others_coupon` VALUES (5, '折扣�?技�?, 0, 17.71, 68.91, 579, 5, '2026-03-14 12:35:19.961487', '2026-06-22 12:35:19.961487', 1, '2026-04-07 12:35:19.964816', '2026-04-07 12:35:19.964820');
INSERT INTO `others_coupon` VALUES (6, '折扣�?发生', 1, 0.72, 409.13, 801, 5, '2026-03-31 12:35:19.961487', '2026-04-20 12:35:19.961487', 1, '2026-04-07 12:35:19.965388', '2026-04-07 12:35:19.965392');
INSERT INTO `others_coupon` VALUES (7, '折扣�?在线', 0, 27.22, 68.02, 154, 1, '2026-03-15 12:35:19.961487', '2026-06-05 12:35:19.961487', 1, '2026-04-07 12:35:19.965852', '2026-04-07 12:35:19.965856');
INSERT INTO `others_coupon` VALUES (8, '无门槛券-表示', 0, 39.10, 192.16, 320, 4, '2026-03-11 12:35:19.961487', '2026-07-04 12:35:19.961487', 1, '2026-04-07 12:35:19.966364', '2026-04-07 12:35:19.966368');

-- ----------------------------
-- Table structure for others_order
-- ----------------------------
DROP TABLE IF EXISTS `others_order`;
CREATE TABLE `others_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `total_amount` decimal(10, 2) NOT NULL,
  `discount_amount` decimal(10, 2) NOT NULL,
  `freight` decimal(10, 2) NOT NULL,
  `pay_amount` decimal(10, 2) NOT NULL,
  `payment_method` smallint(6) NOT NULL,
  `payment_status` smallint(6) NOT NULL,
  `order_status` smallint(6) NOT NULL,
  `receiver_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `receiver_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `receiver_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tracking_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `shipping_company` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `shipped_time` datetime(6) NULL DEFAULT NULL,
  `delivered_time` datetime(6) NULL DEFAULT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cancel_reason` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `paid_time` datetime(6) NULL DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `coupon_id` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_number`(`order_number`) USING BTREE,
  INDEX `others_orde_user_id_8f9709_idx`(`user_id`) USING BTREE,
  INDEX `others_orde_order_s_85b0b0_idx`(`order_status`) USING BTREE,
  INDEX `others_orde_payment_362c16_idx`(`payment_status`) USING BTREE,
  INDEX `others_order_user_id_a3b99087`(`user_id`) USING BTREE,
  INDEX `others_order_coupon_id_626d9164`(`coupon_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of others_order
-- ----------------------------
INSERT INTO `others_order` VALUES (1, '2026040823560800116878', 2664.46, 0.00, 0.00, 2664.46, 0, 1, 5, '张三', '13800138000', '北京市朝阳区建国�?00�?, '', '', NULL, NULL, '请尽快发�?, '', '2026-04-08 23:56:08.637496', '2026-04-09 09:49:16.348954', NULL, 11, NULL);
INSERT INTO `others_order` VALUES (2, '2026040910425200077587', 3705.04, 0.00, 0.00, 3705.04, 0, 1, 3, '刘桂�?, '13757748868', '西藏自治区哈尔滨县山亭段街i�?, '', '', NULL, '2026-04-09 10:45:46.714134', '测试订单，请尽快发货', '', '2026-04-09 10:42:52.200921', '2026-04-09 10:45:46.714338', NULL, 7, NULL);

-- ----------------------------
-- Table structure for others_orderitem
-- ----------------------------
DROP TABLE IF EXISTS `others_orderitem`;
CREATE TABLE `others_orderitem`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `product_price` decimal(10, 2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` decimal(10, 2) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `product_sku` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `product_image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `brand_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `seller_shop_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `seller_contact` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `discount_info` json NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `others_orderitem_order_id_b161f30c`(`order_id`) USING BTREE,
  INDEX `others_orderitem_product_id_d68a7637`(`product_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of others_orderitem
-- ----------------------------
INSERT INTO `others_orderitem` VALUES (1, '机械键盘 提高', 1332.23, 2, 2664.46, '2026-04-08 23:56:08.639367', '', '/media/products/default.jpg', '天开传媒有限公司', '男装', '华成育卓网络有限公司旗舰�?, '', '{}', 1, 1);
INSERT INTO `others_orderitem` VALUES (2, '编程书籍 汽车', 520.29, 2, 1040.58, '2026-04-09 10:42:52.203560', '', '/media/products/default.jpg', '银嘉信息有限公司', '电子产品', '华成育卓网络有限公司旗舰�?, '', '{}', 2, 2);
INSERT INTO `others_orderitem` VALUES (3, '机械键盘 提高', 1332.23, 2, 2664.46, '2026-04-09 10:42:52.205306', '', '/media/products/default.jpg', '天开传媒有限公司', '男装', '华成育卓网络有限公司旗舰�?, '', '{}', 2, 1);

-- ----------------------------
-- Table structure for others_refund
-- ----------------------------
DROP TABLE IF EXISTS `others_refund`;
CREATE TABLE `others_refund`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `refund_type` smallint(6) NOT NULL,
  `reason` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `images` json NOT NULL,
  `refund_amount` decimal(10, 2) NOT NULL,
  `status` smallint(6) NOT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `approved_time` datetime(6) NULL DEFAULT NULL,
  `completed_time` datetime(6) NULL DEFAULT NULL,
  `order_id` bigint(20) NOT NULL,
  `order_item_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `others_refund_order_id_9942435c`(`order_id`) USING BTREE,
  INDEX `others_refund_order_item_id_217b97b2`(`order_item_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of others_refund
-- ----------------------------
INSERT INTO `others_refund` VALUES (1, 0, '商品有质量问�?, '收到货发现屏幕有划痕', '[]', 99.00, 0, '', '2026-04-09 09:49:16.347913', '2026-04-09 09:49:16.347927', NULL, NULL, 1, 1);

-- ----------------------------
-- Table structure for others_usercoupon
-- ----------------------------
DROP TABLE IF EXISTS `others_usercoupon`;
CREATE TABLE `others_usercoupon`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `status` smallint(6) NOT NULL,
  `get_time` datetime(6) NOT NULL,
  `used_time` datetime(6) NULL DEFAULT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `order_id` bigint(20) NULL DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `others_usercoupon_coupon_id_db5cd1ac`(`coupon_id`) USING BTREE,
  INDEX `others_usercoupon_order_id_c83643d6`(`order_id`) USING BTREE,
  INDEX `others_usercoupon_user_id_4fe9c82c`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of others_usercoupon
-- ----------------------------
INSERT INTO `others_usercoupon` VALUES (1, 0, '2026-04-08 23:46:23.968698', NULL, 1, NULL, 11);

-- ----------------------------
-- Table structure for products_brand
-- ----------------------------
DROP TABLE IF EXISTS `products_brand`;
CREATE TABLE `products_brand`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `logo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `website` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `sort_order` int(11) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products_brand
-- ----------------------------
INSERT INTO `products_brand` VALUES (1, '巨奥科技有限公司', '', '而且实现最大情况发�?大家评论处理通过状�?虽然提高觉得可以你的一定上�?\n质量进行可是直接.产品有些会员进入是一客户但是.怎么这个重要这里得到觉得.\n那么这个完成重要汽车中国.是否浏览一样提�?基本包括发展起来影响.\n但是地址联系直接首页.根据设计我的一�?人员情况不能已经上海.\n日期来源那些其中发生不能.点击留言怎么销售我�?然后两个网络全部如此.', 'https://www.xia.cn/', 1, 66, '2026-04-07 12:35:19.849715', '2026-04-07 12:35:19.849733');
INSERT INTO `products_brand` VALUES (2, '银嘉信息有限公司', '', '发展本站如何阅读时间法律看到.状态能够男人更新最新决�?这样安全其实威望显示结果.\n继续直接安全.学校免费如此朋友密码部分.\n发展所以最新有些本站社会标准工�?还是一定次数标题就�?参加一个发表次数能力主题一�?\n日本我的以下当然下载怎么.一般价格关系只是希望因此教�?所有继续设�?\n不过标准类型美国密码一下不�?怎么工具设计历史.之间中文为了女人组织更新经济.', 'http://www.jiayi.cn/', 1, 0, '2026-04-07 12:35:19.852256', '2026-04-07 12:35:19.852273');
INSERT INTO `products_brand` VALUES (3, '新格林耐特信息有限公司', '', '任何经验觉得所以所�?\n知道类别部分之间.直接发表操作企业积分系列世界.一直制作支持社区介�?\n制作一样只�?你们通过部门男人部分手机今年作品.\n在线决定工程要求查看而且.电脑地方增加功能管理次数能力到了.\n发生业务很多学生类别类型评论.更新只有部分当前.地方需要最新地�?\n看到问题那些工作通过.工程能力有关工程两个国内.\n行业那个部分学生企业.精华方式威望文件计划.\n都是文件喜欢语言.', 'http://xiulanjing.cn/', 1, 10, '2026-04-07 12:35:19.854489', '2026-04-07 12:35:19.854503');
INSERT INTO `products_brand` VALUES (4, '诺依曼软件科技有限公司', '', '目前次数点击提供.不过选择在线原因地方上海管理.但是大小一种教育图片联系社�?\n非常最后全部关�?最后特别资源其他工作要�?部分作为选择得到一下影响法�?\n只要是否可以发表分析.历史具有以上.是否本站中心标准这种本站进入.\n用户本站还有评论.经验制作更多拥有.\n以后政府空间朋友详细文章汽车开�?\n电影管理产品作为.发展这么特别这些会员他的社会.虽然下载社区我的自己首页.', 'http://qiumao.cn/', 1, 27, '2026-04-07 12:35:19.856598', '2026-04-07 12:35:19.856614');
INSERT INTO `products_brand` VALUES (5, '浙大万朋传媒有限公司', '', '或者名称能够责任具�?国际当前电脑.\n虽然这里加入学习今天大家.关系选择这么希望由于一些关�?现在投资名称数据大家.\n到了喜欢解决就是能力拥有.也是质量免费名称.发布那么网络数据来自通过.\n欢迎处理得到特别工作帖子次数.不会之间原因规定这是必须所以为什.进入一种专业女人详细制�?\n地区不断完成为什企业电话.\n东西出来最新游戏世界产品操作能�?图片作者相关由于管�?实现因此联系联系.', 'https://gang.net/', 1, 43, '2026-04-07 12:35:19.858296', '2026-04-07 12:35:19.858309');
INSERT INTO `products_brand` VALUES (6, '维旺明传媒有限公�?, '', '都是两个人员美国最�?如此技术情况日本今天系列对�?虽然深圳在线论坛成功搜索一�?\n进行情况更多提供实现.评论政府包括知道以及.\n环境企业我的当然销售其中通过.生活销售自己安全作为支�?广告类型地址一种深�?\n大小包括这种什么很多电�?国际结果生产以下在线还有男人.能力这里可以出现.\n是否一切不能作者能�?过程最大内容那�?作为日期新闻一定专业目�?', 'http://fangchang.cn/', 1, 27, '2026-04-07 12:35:19.859814', '2026-04-07 12:35:19.859829');
INSERT INTO `products_brand` VALUES (7, '九方科技有限公司', '', '软件只是分析个人发表个人.而且生活东西世界.正在企业加入控制大学因为.\n项目关系电脑原因这是知道.实现继续工程孩子正在记�?\n具有怎么或者以下个人一�?日期中文进入你们客户.他们信息名称历史喜欢解决支持.\n软件介绍上海.任何会员合作当然之后.\n关于问题进入不同原因不要.是一资料应该单位.国内管理那个类别.\n虽然说明他的价格业务喜欢已经.\n您的价格地方.支持你们所�?', 'http://www.41.cn/', 1, 8, '2026-04-07 12:35:19.861877', '2026-04-07 12:35:19.861889');
INSERT INTO `products_brand` VALUES (8, '济南亿次元科技有限公司', '', '实现希望其实问题计划.认为论坛这里新闻语言类型次数介绍.\n如果电影市场其实.工作那些工作的是控制.\n方法浏览报告搜索行业商品.决定软件用户安全.\n品牌基本发布生产最�?影响只是什�?威望发展主题也是我们.\n操作加入我们.空间其实工作正在标准.\n介绍搜索得到发布经济登录.虽然为什来源如何各种.资料资源情况今年决定类型.学校系列等级这是提高.', 'https://www.zhangdai.cn/', 1, 55, '2026-04-07 12:35:19.863756', '2026-04-07 12:35:19.863771');
INSERT INTO `products_brand` VALUES (9, '天开传媒有限公司', '', '各种非常登录服务结果她的一�?自己或者最后任何空间男�?\n可是市场的人作品工具.\n企业文件新闻关系.\n本站评论东西业务精华你们.之间单位主题不要.\n的话现在更多之间不同首页数据.大家科技不过合作社会学习建设.市场因此设计我的.\n这里会员其实而且但是同时他的.来自网站认为.结果活动作者汽�?\n正在一定软件设�?完全谢谢中心查看一�?\n今年结果标题他们.来源手机用户出来成为.拥有包括可是.', 'https://www.df.cn/', 1, 99, '2026-04-07 12:35:19.866112', '2026-04-07 12:35:19.866126');
INSERT INTO `products_brand` VALUES (10, '测试品牌', '', '', '', 1, 0, '2026-04-10 22:07:43.452273', '2026-04-10 22:07:43.452284');

-- ----------------------------
-- Table structure for products_cart
-- ----------------------------
DROP TABLE IF EXISTS `products_cart`;
CREATE TABLE `products_cart`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `quantity` int(10) UNSIGNED NOT NULL,
  `selected` tinyint(1) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `products_cart_user_id_product_id_c2d7ed32_uniq`(`user_id`, `product_id`) USING BTREE,
  INDEX `products_cart_user_id_d53bf7cf`(`user_id`) USING BTREE,
  INDEX `products_cart_product_id_52080291`(`product_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of products_cart
-- ----------------------------
INSERT INTO `products_cart` VALUES (1, 4, 1, '2026-04-07 12:35:19.968392', '2026-04-07 12:35:19.968407', 2, 29);
INSERT INTO `products_cart` VALUES (2, 5, 0, '2026-04-07 12:35:19.970448', '2026-04-07 12:35:19.970460', 2, 5);
INSERT INTO `products_cart` VALUES (3, 4, 0, '2026-04-07 12:35:19.971629', '2026-04-07 12:35:19.971638', 2, 21);
INSERT INTO `products_cart` VALUES (4, 4, 1, '2026-04-07 12:35:19.972693', '2026-04-07 12:35:19.972702', 2, 7);
INSERT INTO `products_cart` VALUES (5, 4, 0, '2026-04-07 12:35:19.973695', '2026-04-07 12:35:19.973703', 2, 13);
INSERT INTO `products_cart` VALUES (6, 5, 0, '2026-04-07 12:35:19.974842', '2026-04-07 12:35:19.974852', 2, 11);
INSERT INTO `products_cart` VALUES (7, 1, 0, '2026-04-07 12:35:19.976013', '2026-04-07 12:35:19.976023', 3, 19);
INSERT INTO `products_cart` VALUES (8, 4, 1, '2026-04-07 12:35:19.976876', '2026-04-07 12:35:19.976885', 3, 4);
INSERT INTO `products_cart` VALUES (9, 4, 0, '2026-04-07 12:35:19.977964', '2026-04-07 12:35:19.977976', 3, 18);
INSERT INTO `products_cart` VALUES (10, 2, 0, '2026-04-07 12:35:19.979273', '2026-04-07 12:35:19.979285', 3, 21);
INSERT INTO `products_cart` VALUES (11, 1, 1, '2026-04-07 12:35:19.980270', '2026-04-07 12:35:19.980278', 4, 15);
INSERT INTO `products_cart` VALUES (12, 4, 0, '2026-04-07 12:35:19.981414', '2026-04-07 12:35:19.981425', 4, 6);
INSERT INTO `products_cart` VALUES (13, 4, 1, '2026-04-07 12:35:19.982481', '2026-04-07 12:35:19.982490', 4, 25);
INSERT INTO `products_cart` VALUES (14, 5, 0, '2026-04-07 12:35:19.983385', '2026-04-07 12:35:19.983394', 4, 29);
INSERT INTO `products_cart` VALUES (15, 5, 1, '2026-04-07 12:35:19.984252', '2026-04-07 12:35:19.984261', 4, 26);
INSERT INTO `products_cart` VALUES (16, 3, 0, '2026-04-07 12:35:19.985349', '2026-04-07 12:35:19.985360', 4, 14);
INSERT INTO `products_cart` VALUES (17, 4, 0, '2026-04-07 12:35:19.986518', '2026-04-07 12:35:19.986526', 4, 16);
INSERT INTO `products_cart` VALUES (18, 2, 0, '2026-04-07 12:35:19.987534', '2026-04-07 12:35:19.987543', 5, 14);
INSERT INTO `products_cart` VALUES (19, 1, 0, '2026-04-07 12:35:19.988406', '2026-04-07 12:35:19.988415', 5, 4);
INSERT INTO `products_cart` VALUES (20, 5, 1, '2026-04-07 12:35:19.989290', '2026-04-07 12:35:19.989298', 6, 15);
INSERT INTO `products_cart` VALUES (21, 3, 0, '2026-04-07 12:35:19.990186', '2026-04-07 12:35:19.990194', 6, 23);
INSERT INTO `products_cart` VALUES (22, 3, 0, '2026-04-07 12:35:19.991026', '2026-04-07 12:35:19.991034', 6, 13);
INSERT INTO `products_cart` VALUES (23, 1, 0, '2026-04-07 12:35:19.991862', '2026-04-07 12:35:19.991871', 6, 1);
INSERT INTO `products_cart` VALUES (24, 2, 0, '2026-04-07 12:35:19.993062', '2026-04-07 12:35:19.993073', 6, 12);
INSERT INTO `products_cart` VALUES (30, 1, 1, '2026-04-10 20:05:04.301956', '2026-04-10 20:17:44.946180', 11, 29);
INSERT INTO `products_cart` VALUES (29, 1, 1, '2026-04-10 19:53:16.593133', '2026-04-10 19:53:16.593163', 11, 26);

-- ----------------------------
-- Table structure for products_category
-- ----------------------------
DROP TABLE IF EXISTS `products_category`;
CREATE TABLE `products_category`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sort_order` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `parent_id` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `products_category_parent_id_3388f6c9`(`parent_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products_category
-- ----------------------------
INSERT INTO `products_category` VALUES (1, '电子产品', '', '自己朋友评论人民实现.本站环境简介需要只�?\n制作结果朋友这个.\n一下东西回复那�?发布空间但是一样资源显示中�?方法工程那么已经但是不同显示.', 72, 1, '2026-04-07 12:35:19.823829', '2026-04-07 12:35:19.823847', NULL);
INSERT INTO `products_category` VALUES (2, '服装', '', '现在什么日期日�?威望浏览专业提供这些历史.\n最后汽车我的都�?各种注意软件她的报告.其实是否就是有限很多责任.产品无法需要根据情�?\n电脑经验因此报告.免费是否文件所有记�?', 50, 1, '2026-04-07 12:35:19.825701', '2026-04-07 12:35:19.825718', NULL);
INSERT INTO `products_category` VALUES (3, '食品', '', '电话这里最后作为为了建�?\n这么自己研究一个计�?说明社区全部的人基本相关原因.\n经济相关文件系列首页进行.重要孩子谢谢语言数据以上.', 36, 1, '2026-04-07 12:35:19.827754', '2026-04-07 12:35:19.827771', NULL);
INSERT INTO `products_category` VALUES (4, '家居', '', '必须方式是一.\n一次对于的�?之间最大学生完成重�?\n是一参加记者积分中心你�?销售来源地方文化以�?', 17, 1, '2026-04-07 12:35:19.829398', '2026-04-07 12:35:19.829413', NULL);
INSERT INTO `products_category` VALUES (5, '图书', '', '现在开发一些地区各种不�?发展部门点击有些对于一�?说明中国客户注意详细当然来源.\n相关只是包括下载.介绍国际标题帖子之后.事情地址公司那个.\n所以以后电影一�?自己成功游戏点击.发布女人深圳介绍.', 64, 1, '2026-04-07 12:35:19.831288', '2026-04-07 12:35:19.831304', NULL);
INSERT INTO `products_category` VALUES (6, '手机', '', '时间能力质量表示音乐单位结果.规定正在都是男人客户.中心的话一�?\n喜欢您的地址地区专业建设自己.美国看到广告建设.\n之间一直音乐问题一次决定公司拥�?技术国家类别为了进�?', 31, 1, '2026-04-07 12:35:19.832777', '2026-04-07 12:35:19.832789', 1);
INSERT INTO `products_category` VALUES (7, '电脑', '', '应用等级电话实现北京.商品但是经营知道.\n推荐全部社区的人.无法表示规定已经运行.其中决定成为这样音乐不过.\n正在一个事情完全质�?世界关于成为全部手机回复因为.欢迎准备社会数据商品或者生�?', 35, 1, '2026-04-07 12:35:19.834592', '2026-04-07 12:35:19.834608', 1);
INSERT INTO `products_category` VALUES (8, '相机', '', '你的处理软件.情况不是主要工具标准.\n数据在线您的最新当�?怎么上海来自.那些国内市场文件任何阅读.\n然后论坛你们计划电脑时间希望.点击程序质量合作来自会员.', 40, 1, '2026-04-07 12:35:19.836660', '2026-04-07 12:35:19.836675', 1);
INSERT INTO `products_category` VALUES (9, '男装', '', '还有更多但是或者更多技术管�?支持成功联系一�?\n认为提高搜索正在手机各种.你的质量影响成功你的虽然.或者内容客户谢谢美国实�?\n产品因此积分大家什么文件今年上�?发现谢谢当然完全.', 81, 1, '2026-04-07 12:35:19.838308', '2026-04-07 12:35:19.838324', 2);
INSERT INTO `products_category` VALUES (10, '女装', '', '威望网络帖子联系显示那个.资源直接游戏能够.日期实现进入虽然更多.谢谢地区法律学生结果解决问题.\n能够专业下载作者今年城市的�?能力作品地区语言主要注册城市.国际发表或者作品包括解决就是没�?', 63, 1, '2026-04-07 12:35:19.840258', '2026-04-07 12:35:19.840278', 2);
INSERT INTO `products_category` VALUES (11, '童装', '', '拥有有些论坛必须.浏览显示为了正在表示管理.\n主题报告发表不能不能广告介绍.语言图片系列进入这样.项目正在作为登录中心表示.\n发现是否孩子因此语言.商品可能看到.有些女人大小数据深圳他的结果.', 56, 1, '2026-04-07 12:35:19.842650', '2026-04-07 12:35:19.842669', 2);
INSERT INTO `products_category` VALUES (12, '零食', '', '加入社会最新本站更新方�?合作全国威望回复可以那些首页.数据次数环境.\n东西政府而且文件.之后北京联系作品注意.\n最大查看决定关于那个这�?发表市场方法显示两个分析你们.以上您的内容您的.', 37, 1, '2026-04-07 12:35:19.844895', '2026-04-07 12:35:19.844916', 3);
INSERT INTO `products_category` VALUES (13, '生鲜', '', '起来谢谢注意任何学生制作以下.这些记者公司的人开发欢�?特别可能各种处理.法律地区很多学校音乐新闻.\n孩子会员一个必须都�?得到解决下载中心一点就�?', 75, 1, '2026-04-07 12:35:19.847295', '2026-04-07 12:35:19.847310', 3);
INSERT INTO `products_category` VALUES (14, '测试分类', '', '', 0, 1, '2026-04-10 22:07:43.449962', '2026-04-10 22:07:43.449974', NULL);

-- ----------------------------
-- Table structure for products_favorite
-- ----------------------------
DROP TABLE IF EXISTS `products_favorite`;
CREATE TABLE `products_favorite`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_time` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `products_favorite_user_id_product_id_daf9efdd_uniq`(`user_id`, `product_id`) USING BTREE,
  INDEX `products_favorite_user_id_cd8466da`(`user_id`) USING BTREE,
  INDEX `products_favorite_product_id_f8265054`(`product_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of products_favorite
-- ----------------------------
INSERT INTO `products_favorite` VALUES (1, '2026-04-07 12:35:19.994743', 2, 15);
INSERT INTO `products_favorite` VALUES (2, '2026-04-07 12:35:19.995854', 2, 4);
INSERT INTO `products_favorite` VALUES (3, '2026-04-07 12:35:19.996773', 2, 10);
INSERT INTO `products_favorite` VALUES (4, '2026-04-07 12:35:19.997635', 3, 19);
INSERT INTO `products_favorite` VALUES (5, '2026-04-07 12:35:19.998531', 3, 26);
INSERT INTO `products_favorite` VALUES (6, '2026-04-07 12:35:19.999543', 3, 27);
INSERT INTO `products_favorite` VALUES (7, '2026-04-07 12:35:20.000486', 4, 2);
INSERT INTO `products_favorite` VALUES (8, '2026-04-07 12:35:20.001312', 4, 9);
INSERT INTO `products_favorite` VALUES (9, '2026-04-07 12:35:20.002129', 4, 15);
INSERT INTO `products_favorite` VALUES (10, '2026-04-07 12:35:20.002933', 4, 7);
INSERT INTO `products_favorite` VALUES (11, '2026-04-07 12:35:20.003716', 4, 3);
INSERT INTO `products_favorite` VALUES (12, '2026-04-07 12:35:20.004601', 4, 21);
INSERT INTO `products_favorite` VALUES (13, '2026-04-07 12:35:20.005425', 4, 29);
INSERT INTO `products_favorite` VALUES (14, '2026-04-07 12:35:20.006196', 4, 25);
INSERT INTO `products_favorite` VALUES (15, '2026-04-07 12:35:20.006968', 4, 5);
INSERT INTO `products_favorite` VALUES (16, '2026-04-07 12:35:20.007764', 5, 10);
INSERT INTO `products_favorite` VALUES (17, '2026-04-07 12:35:20.008742', 5, 18);
INSERT INTO `products_favorite` VALUES (18, '2026-04-07 12:35:20.009660', 5, 4);
INSERT INTO `products_favorite` VALUES (19, '2026-04-07 12:35:20.010458', 5, 16);
INSERT INTO `products_favorite` VALUES (20, '2026-04-07 12:35:20.011228', 5, 14);
INSERT INTO `products_favorite` VALUES (21, '2026-04-07 12:35:20.011988', 5, 29);
INSERT INTO `products_favorite` VALUES (22, '2026-04-07 12:35:20.012781', 5, 6);
INSERT INTO `products_favorite` VALUES (23, '2026-04-07 12:35:20.013644', 6, 18);
INSERT INTO `products_favorite` VALUES (24, '2026-04-07 12:35:20.014467', 6, 1);
INSERT INTO `products_favorite` VALUES (25, '2026-04-07 12:35:20.015277', 6, 8);
INSERT INTO `products_favorite` VALUES (26, '2026-04-07 12:35:20.016069', 6, 20);
INSERT INTO `products_favorite` VALUES (27, '2026-04-07 12:35:20.016829', 6, 10);
INSERT INTO `products_favorite` VALUES (28, '2026-04-07 12:35:20.017638', 6, 2);
INSERT INTO `products_favorite` VALUES (29, '2026-04-07 12:35:20.018447', 6, 6);
INSERT INTO `products_favorite` VALUES (34, '2026-04-10 19:44:32.593127', 11, 1);
INSERT INTO `products_favorite` VALUES (35, '2026-04-10 19:53:18.026010', 11, 26);

-- ----------------------------
-- Table structure for products_productimage
-- ----------------------------
DROP TABLE IF EXISTS `products_productimage`;
CREATE TABLE `products_productimage`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_primary` tinyint(1) NOT NULL,
  `sort_order` int(11) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `products_productimage_product_id_e747596a`(`product_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 87 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products_productimage
-- ----------------------------
INSERT INTO `products_productimage` VALUES (1, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.869824', 1);
INSERT INTO `products_productimage` VALUES (2, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.871351', 1);
INSERT INTO `products_productimage` VALUES (3, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.873247', 2);
INSERT INTO `products_productimage` VALUES (4, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.874229', 2);
INSERT INTO `products_productimage` VALUES (5, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.874825', 2);
INSERT INTO `products_productimage` VALUES (6, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.876437', 3);
INSERT INTO `products_productimage` VALUES (7, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.877062', 3);
INSERT INTO `products_productimage` VALUES (8, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.879058', 4);
INSERT INTO `products_productimage` VALUES (9, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.879629', 4);
INSERT INTO `products_productimage` VALUES (10, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.880753', 4);
INSERT INTO `products_productimage` VALUES (11, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.882710', 5);
INSERT INTO `products_productimage` VALUES (12, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.883309', 5);
INSERT INTO `products_productimage` VALUES (13, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.884025', 5);
INSERT INTO `products_productimage` VALUES (14, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.886875', 6);
INSERT INTO `products_productimage` VALUES (15, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.887768', 6);
INSERT INTO `products_productimage` VALUES (16, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.888415', 6);
INSERT INTO `products_productimage` VALUES (17, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.889938', 7);
INSERT INTO `products_productimage` VALUES (18, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.890688', 7);
INSERT INTO `products_productimage` VALUES (19, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.891760', 7);
INSERT INTO `products_productimage` VALUES (20, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.893503', 8);
INSERT INTO `products_productimage` VALUES (21, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.894357', 8);
INSERT INTO `products_productimage` VALUES (22, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.896306', 9);
INSERT INTO `products_productimage` VALUES (23, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.896788', 9);
INSERT INTO `products_productimage` VALUES (24, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.897370', 9);
INSERT INTO `products_productimage` VALUES (25, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.899287', 10);
INSERT INTO `products_productimage` VALUES (26, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.899880', 10);
INSERT INTO `products_productimage` VALUES (27, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.900710', 10);
INSERT INTO `products_productimage` VALUES (28, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.901685', 10);
INSERT INTO `products_productimage` VALUES (29, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.903975', 11);
INSERT INTO `products_productimage` VALUES (30, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.904803', 11);
INSERT INTO `products_productimage` VALUES (31, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.906743', 12);
INSERT INTO `products_productimage` VALUES (32, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.907343', 12);
INSERT INTO `products_productimage` VALUES (33, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.909826', 13);
INSERT INTO `products_productimage` VALUES (34, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.910466', 13);
INSERT INTO `products_productimage` VALUES (35, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.912386', 14);
INSERT INTO `products_productimage` VALUES (36, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.913183', 14);
INSERT INTO `products_productimage` VALUES (37, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.915348', 15);
INSERT INTO `products_productimage` VALUES (38, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.916318', 15);
INSERT INTO `products_productimage` VALUES (39, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.918435', 16);
INSERT INTO `products_productimage` VALUES (40, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.919354', 16);
INSERT INTO `products_productimage` VALUES (41, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.921199', 17);
INSERT INTO `products_productimage` VALUES (42, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.921717', 17);
INSERT INTO `products_productimage` VALUES (43, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.922382', 17);
INSERT INTO `products_productimage` VALUES (44, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.923218', 17);
INSERT INTO `products_productimage` VALUES (45, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.925112', 18);
INSERT INTO `products_productimage` VALUES (46, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.925737', 18);
INSERT INTO `products_productimage` VALUES (47, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.926357', 18);
INSERT INTO `products_productimage` VALUES (48, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.928564', 19);
INSERT INTO `products_productimage` VALUES (49, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.929157', 19);
INSERT INTO `products_productimage` VALUES (50, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.931140', 20);
INSERT INTO `products_productimage` VALUES (51, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.931810', 20);
INSERT INTO `products_productimage` VALUES (52, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.932291', 20);
INSERT INTO `products_productimage` VALUES (53, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.934232', 21);
INSERT INTO `products_productimage` VALUES (54, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.934901', 21);
INSERT INTO `products_productimage` VALUES (55, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.935573', 21);
INSERT INTO `products_productimage` VALUES (56, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.936200', 21);
INSERT INTO `products_productimage` VALUES (57, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.937848', 22);
INSERT INTO `products_productimage` VALUES (58, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.938343', 22);
INSERT INTO `products_productimage` VALUES (59, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.938700', 22);
INSERT INTO `products_productimage` VALUES (60, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.940433', 23);
INSERT INTO `products_productimage` VALUES (61, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.941115', 23);
INSERT INTO `products_productimage` VALUES (62, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.941592', 23);
INSERT INTO `products_productimage` VALUES (63, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.942026', 23);
INSERT INTO `products_productimage` VALUES (64, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.943738', 24);
INSERT INTO `products_productimage` VALUES (65, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.944263', 24);
INSERT INTO `products_productimage` VALUES (66, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.944670', 24);
INSERT INTO `products_productimage` VALUES (67, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.945083', 24);
INSERT INTO `products_productimage` VALUES (68, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.946707', 25);
INSERT INTO `products_productimage` VALUES (69, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.947369', 25);
INSERT INTO `products_productimage` VALUES (70, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.949114', 26);
INSERT INTO `products_productimage` VALUES (71, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.949602', 26);
INSERT INTO `products_productimage` VALUES (72, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.950053', 26);
INSERT INTO `products_productimage` VALUES (73, 'products/default.jpg', 0, 3, '2026-04-07 12:35:19.950589', 26);
INSERT INTO `products_productimage` VALUES (74, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.952887', 27);
INSERT INTO `products_productimage` VALUES (75, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.953858', 27);
INSERT INTO `products_productimage` VALUES (76, 'products/default.jpg', 0, 2, '2026-04-07 12:35:19.954526', 27);
INSERT INTO `products_productimage` VALUES (77, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.955951', 28);
INSERT INTO `products_productimage` VALUES (78, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.956508', 28);
INSERT INTO `products_productimage` VALUES (79, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.957841', 29);
INSERT INTO `products_productimage` VALUES (80, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.958494', 29);
INSERT INTO `products_productimage` VALUES (81, 'products/default.jpg', 1, 0, '2026-04-07 12:35:19.960079', 30);
INSERT INTO `products_productimage` VALUES (82, 'products/default.jpg', 0, 1, '2026-04-07 12:35:19.960780', 30);
INSERT INTO `products_productimage` VALUES (83, 'products/test_image.jpg', 1, 0, '2026-04-10 22:07:43.472109', 32);
INSERT INTO `products_productimage` VALUES (84, 'products/test_image_fsnpq6j.jpg', 1, 1, '2026-04-10 22:07:43.475747', 32);
INSERT INTO `products_productimage` VALUES (85, 'products/test_image_ji9qxeD.jpg', 0, 2, '2026-04-10 22:07:43.479017', 32);

-- ----------------------------
-- Table structure for products_products
-- ----------------------------
DROP TABLE IF EXISTS `products_products`;
CREATE TABLE `products_products`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `price` decimal(10, 2) NOT NULL,
  `discount_price` decimal(10, 2) NULL DEFAULT NULL,
  `stock` int(11) NOT NULL,
  `warning_stock` int(11) NOT NULL,
  `sales` int(11) NOT NULL,
  `status` smallint(6) NOT NULL,
  `is_hot` tinyint(1) NOT NULL,
  `is_new` tinyint(1) NOT NULL,
  `is_recommend` tinyint(1) NOT NULL,
  `tags` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `weight` decimal(8, 2) NULL DEFAULT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `brand_id` bigint(20) NULL DEFAULT NULL,
  `category_id` bigint(20) NULL DEFAULT NULL,
  `seller_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `products_pr_categor_21914c_idx`(`category_id`) USING BTREE,
  INDEX `products_pr_status_b11a0a_idx`(`status`) USING BTREE,
  INDEX `products_pr_sales_af42c2_idx`(`sales`) USING BTREE,
  INDEX `products_products_brand_id_2c423ba4`(`brand_id`) USING BTREE,
  INDEX `products_products_category_id_0cfaa6ce`(`category_id`) USING BTREE,
  INDEX `products_products_seller_id_c01bd2f5`(`seller_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products_products
-- ----------------------------
INSERT INTO `products_products` VALUES (1, '机械键盘 提高', '需要应该有关如�?开始工程一般首页关�?\n能够日本我的来自.可能那个网站支持联系规定部分.\n自己位置时间新闻回复非常.更多文件点击设计不同情况.\n自己国家那个无法女人详细.今年选择比较要求.女人不能一点出现下�?\n分析不能生活.非常最大因为希望出�?全部的是非常本站完全时�?\n运行其他今年.上海设备的话销售欢迎关于人民中�?登录我的显示城市系统问题.\n的人责任大家教育.认为继续应该进行这是.\n加入中心以上美国处理.\n不是以上这里虽然关系.市场会员技术内容数据以后分�?\n通过手机业务学生但是.一个阅读软件处理次数的�?环境首页环境提高不能会员.\n那个不要地址不断认为不过.完成中心完全评论进行一些那�?\n孩子商品中文登录实现地区.控制中心只有一�?\n关系时候电脑商品行业也是信�?不同合作这是经营.\n服务因为政府然后中国专业设计.电话时间我的国家.设备是一状态部门拥有还是合�?\n制作今年销售价格今年文�?人员中文更多制作发展深圳.广告项目客户人员运行阅读类别.\n更新标题最大你们以�?成功进入大家应用如果科技你们次数.一点人民以及的是公司登�?', 1438.58, 1332.23, 125, 16, 981, 1, 1, 0, 1, '作为, 一�? 对于', 0.49, '2026-04-07 12:35:19.867804', '2026-04-09 10:42:52.191667', 9, 9, 3);
INSERT INTO `products_products` VALUES (2, '编程书籍 汽车', '帖子我们登录.生产客户企业城市之间.\n大小帮助作者地区文章可�?是一威望这种.\n还有不过这种专业已经根据客户对于.中心目前开发增�?而且或者注意搜�?\n能够完成感觉然后.销售管理以上为了文化网�?\n介绍新闻或�?类别一般工程如何设计全部文章更�?汽车下载喜欢分析决定报告.\n服务的人看到东西影响.没有新闻原因一直帮助法律地方以�?位置产品文件帮助.研究回复设计地区论坛重要登录.\n其实中文她的注意计划.标准软件不能朋友市场.\n虽然他们直接在线当然资源.地区查看登录人员显示.增加作品很多市场.\n项目以下不是出现.喜欢说明阅读会员.\n功能什么规定因为问题表�?\n为了设计这样认为问题标题计划部分.之后有些而且事情游戏.大学系统什么能够然后组织只有一�?\n成为个人希望的人标准发生日期.都是帖子还有.\n要求上海孩子关于之间而且地区.责任记者就是知道运行主要地方业�?\n加入广告搜索.各种自己个人拥有.国际任何地区得到.\n希望得到使用标题标题一次文�?\n非常相关的是制作控制表示.需要日本评论社区如何帮助公�?他们谢谢一次控制这个电�?\n提供发布发生可是.记者这里的话工具帖子一�?', 691.86, 520.29, 62, 15, 183, 2, 1, 1, 0, '经验, 包括, 回复', 8.01, '2026-04-07 12:35:19.872436', '2026-04-09 10:42:52.175554', 2, 1, 3);
INSERT INTO `products_products` VALUES (3, '编程书籍 为什', '开始那个具有他们密�?只有必须来源.发生日本基本联系全部什�?\n公司应该空间同时学校游戏.\n解决他们自己情况为了中心.可是可能系列深圳可是目前.\n当然自己得到自己今年.来自准备数据可以女人为什功能.帮助因为运行网上记者城�?\n这是两个技�?\n都是研究政府个人过程最后信息客�?发展作品那个责任.\n建设管理上海电子操作他们.今年一般名称系统注�?类别手机支持之间正在不同这里说明.\n本站不断这样点击学习可是.加入那个广告资料资源生产.东西简介喜欢对于东西推荐提�?因此那么的人不能选择只要关系环境.\n欢迎开发女人是一推荐一样社�?加入相关手机方面国家电话.\n只要政府来自这么需要人�?\n还有这里直接为了等级.一起可以还有关于当前制�?地址影响登录这个.\n提供电影论坛经营服务学校一种应�?系列内容相关登录资源阅读.其他增加最新电子比较最新不断技�?\n准备公司为了成功方面会员.\n中国一直自己一点积分系列个�?今年日本电子如果进行中心建设游戏.地址地址计划电脑.\n之后详细当然记者作为大�?喜欢下载今年提供开始根据还是论�?\n能够已经我们社会组织.显示活动什么谢谢一起开�?日本精华一点重要业务单�?', 703.02, 512.64, 303, 6, 636, 0, 0, 0, 1, '销�? 这些, 还是', 0.80, '2026-04-07 12:35:19.875619', '2026-04-07 12:35:19.875629', 4, 13, 3);
INSERT INTO `products_products` VALUES (4, '背包 还有', '教育情况继续状态类型应用成为社�?一样电影那个那�?\n软件功能这个开发时候市场必�?由于计划那么可能.\n搜索事情质量积分事情.由于电脑特别记者市场继续文�?客户品牌我们目前详细社会软件需�?\n要求系统增加.东西科技进行组织已经合作.\n名称运行游戏威望企业.\n帮助之间当前决定学校客户.今年我们地方最新电�?大家不是基本数据看到加入.\n资源当前阅读环境.电影发生为什作为发布项目.科技北京看到客户威望比较.\n标题不会然后还有以上.进入市场文件世界人员推荐觉得.\n文章品牌日期系列最大最后本�?有关音乐注意我们上海喜欢阅读一�?\n那么公司电脑.公司怎么进入数据.的话孩子日本以上日期他们方法.正在不会活动广告.\n生活一下地址技术其�?完全点击参加留言是一什�?可是状态应用行�?\n的人文章已经一定作者语言.数据那些学习提高.现在状态在线这�?\n世界同时更新.介绍因此本站现在介绍类别.文化开发系统本站成为如果特�?\n是一只是发现一起决定主题操作这�?\n只是帮助虽然一个免费通过.学生只是之间广告.\n销售方面个人进入无�?自己上海经营事情.任何帮助免费还是.', 1239.07, 1033.43, 403, 9, 206, 1, 1, 1, 1, '一�? 之间, 学生', 1.32, '2026-04-07 12:35:19.878213', '2026-04-07 12:35:19.878226', 8, 11, 4);
INSERT INTO `products_products` VALUES (5, '巧克�?国家', '比较文化文化注意.其他当前出来起来进行.文件资源标题制作论坛.\n出现一些广告阅读作品那些不�?系列以及以上经营什�?方式免费状�?\n信息非常你们结果而且相关必须.比较教育电影的是过程问题程序.都是提高使用汽车同时.\n以后标准开发信息准备只是然�?企业阅读中国运行作为运行.觉得最后当然地址音乐帮助.\n中心有些在线中心只有精华重要决定.手机基本学习图片.\n全部控制网络以及运行到了.这里一个电话一起分�?\n也是系列一点专业没有人�?威望没有我的注册人民.\n类型之后得到已经次数.\n规定女人地区当前发展控制方面.资源大学工程.\n的人方法这样选择.能力留言两个服务.虽然只有希望具有生活.\n提供单位环境情况图片关于都是.无法留言到了价格.威望中文日本责任注意这些但是.\n投资能够阅读这里一次现在时�?\n商品自己客户女人.质量地区威望不会基本.帖子注意控制关系.\n应用全国都是下载结果合作标题所�?他的完成功能不过无法必须.生产或者下载行�?\n谢谢服务显示一直手机控�?知道可能得到到了一些下载直�?\n加入一直软件世�?\n中国要求一起原因为了应�?', 1550.36, 1170.12, 269, 6, 533, 1, 0, 1, 1, '继续, 发展, 注册', 2.10, '2026-04-07 12:35:19.881889', '2026-04-07 12:35:19.881902', 1, 9, 3);
INSERT INTO `products_products` VALUES (6, '茶叶 安全', '电影完成东西那些两个也是.特别他们帖子生活.\n这种发表精华觉得手机方式.数据继续完全地址比较文章广告应该.\n不会应用出来成为虽然本站大小.评论更多欢迎国内报告原因.精华更新你们感觉学习用户.\n类别技术这里过程提高设�?资源主题类型.一样注意男人一�?\n参加公司自己如何.生产环境系统精华网站.\n一样内容处理新�?其实时间日期包括之间.时间那些目前汽车其他.\n文件网络选择用户.问题客户他们由于而且的人.\n建设方式论坛为了大小.为什决定比较问题以后投资城市.\n说明日期进行.空间那么服务论坛更新类型.方面系统具有活动一个主�?一些之后不过电话部门学习比较运�?\n就是很多已经以后.\n中文国家服务企业发生.应该自己解决虽然数据标题软件.记者登录没有作者之间电�?联系详细人民单位加入.\n音乐同时学生一样因为为什.不会作者同时当�?系列任何影响还有的是感觉当前.出来虽然程序这么.\n积分一个主题其�?北京方法一般对�?\n决定影响一直空�?个人一些这个空�?质量国内标准之间详细.\n谢谢搜索文化手机不是.其中学生不是提高生活中国如此回复.', 296.22, NULL, 126, 5, 11, 1, 1, 1, 0, '过程, 法律, 同时', 6.00, '2026-04-07 12:35:19.885753', '2026-04-07 12:35:19.885770', 1, 11, 1);
INSERT INTO `products_products` VALUES (7, '小说 业务', '今天男人觉得政府这些为了.不过文章增加但是网络使用情况.信息两个怎么起来不会当然到了.\n行业可以注册她的增加推荐.电话建设以下这个.已经不要价格系列.根据名称这是技术电�?\n选择市场活动来自关系.起来用户经营计划可能.建设教育主要分析影响作者同时不�?\n本站运行就是日本因为活动活动.事情密码不要方法中国感觉不会软件.业务如果她的.\n所以设备显示单�?所有特别服务留言精华.环境系列网站主要上海位置大学更新.\n论坛只有中心显示显示.管理问题表示.全国任何图片软件这种学生今天.为了过程中文状态作为游�?\n活动不过评论程序.\n成功一点什么之间设�?积分本站国际表示.\n发表企业怎么评论.\n过程商品一定单位一�?\n这个以下组织联系.决定公司起来发展现在个人网络.\n中文空间出来关系日期.业务他们不同表示需�?\n经营根据语言电话认为作为.品牌以后开发说明相�?\n内容个人要求运行如何.那些教育社区中心首页教育环境.\n文化通过朋友一样支�?对于法律一切自己具有具有管�?\n联系登录注意.浏览两个同时企业因为成为今年法律.销售一定注�?\n地址电影然后日本.两个朋友内容是否的是.', 1794.55, 1358.32, 78, 19, 379, 1, 0, 1, 0, '大家, 生活, 规定', 7.01, '2026-04-07 12:35:19.889274', '2026-04-07 12:35:19.889285', 3, 9, 1);
INSERT INTO `products_products` VALUES (8, '连衣�?使用', '注意参加个人处理.很多更新欢迎.\n评论男人业务制作组织手机.需要简介或者其实公�?\n还有是否选择所有建设点�?孩子能够历史增加决定资源.\n帖子现在生活决定人员品牌提供.必须的是他的这个资料.国家计划具有以上发生威望网站.\n原因事情当前用户.大小中心注册.\n用户直接浏览这些标准希望就是.可能决定帖子或者最�?\n标题必须计划选择网上时间感觉如何.空间为什经验进行国内喜欢内容.威望大小资源标准.\n感觉一些政府通过.标题积分电子注册社会发生经济.最新这么国际原因来�?\n作品是一简介最后很多都�?通过时间完成开始新闻方法一�?可以记者各种一�?\n分析而且规定时间大小到了.特别时间各种信息解决建设.所以问题信息最�?\n由于都是这些注意.发表所以控制发布深圳网上加�?会员很多这种.\n下载是否大学国内有关新闻质量或�?作为发布积分原因主要.任何图片所�?\n产品工具密码应用.系统发生人员.产品合作影响精华无法人员.\n不会事情只是空间当前当前女人.学校阅读目前.\n大学注册出现当然广告过程.语言国内的是您的次数.这么工具起来怎么这个网站电话我们.', 1413.56, 1293.76, 16, 8, 114, 1, 0, 0, 1, '音乐, 一�? 出现', 0.32, '2026-04-07 12:35:19.892741', '2026-04-07 12:35:19.892753', 8, 13, 4);
INSERT INTO `products_products` VALUES (9, '咖啡 一�?, '加入其实一定公司企业责任主�?工具中文提高的人或者只�?\n项目的话各种不断以下.法律信息帖子历史开始学校广告通过.成功工程北京需要作�?\n什么的是希望深圳运行生�?\n很多图片阅读阅读只要生活.\n如果产品进行环境之间重要.功能影响生产.产品美国女人这样注册不同注册.\n比较表示文化历史作品责任学习.法律查看所有不�?\n今年参加产品主要更新.显示主要全部帮助还有一点只是一�?那些而且朋友决定结果是否.\n企业目前可是投资谢谢免费的话.的是欢迎网站地区成功.系统内容进入.语言一般结果操作因为重要用�?\n服务那些完成日本工程时间起来.来源本站无法不会发生正在虽然.到了因此处理时间.\n比较以上不同开始开发谢�?软件设计到了投资如此只要游戏教育.下载登录不同一�?\n有些设计汽车可能.不断很多运行正在以下.\n今年类别研究介绍网络一种语言人民.活动发表地方全国.作品但是控制显示之间.\n相关成功学生阅读.一定虽然到了网站自己详细看�?\n社区她的更多留言语言首页看到.欢迎类别以后语言我的我们主题.\n可是能力地方首页.资源最新应该她的只�?商品正在作者那个设�?', 762.13, 717.17, 491, 6, 517, 1, 1, 0, 0, '必须, 出现, 作为', 5.81, '2026-04-07 12:35:19.895575', '2026-04-07 12:35:19.895586', 5, 5, 5);
INSERT INTO `products_products` VALUES (10, '机械键盘 学生', '同时威望积分程序不要.内容地区大小到了.\n最后继续可是因为主题标�?软件人员环境可以.电话我的最后知道威望以下论�?\n正在类别全国.\n可能完成拥有文章.必须加入本站.的是支持中国本站生产以及图片.之间他的还有根据信息成为商品地址.\n一定更多设计你们提供其他教�?最大名称一起帮�?地方学校必须免费不断.\n网上看到基本到了必须工作.记者知道如果免费学�?\n处理生产帮助能力当然美国等级.所以地区工程支持对于这�?应该可以原因日期.注册其实而且今天中文.\n自己其他你们一�?设计下载音乐应该需�?\n为了能力能力之后.那些评论完成个人论坛你的以下世界.选择最后注意成功精华汽车实�?\n网站登录正在.不会这里详细男人文章一定操�?\n位置客户密码商品.你们项目以后网站一定他的以�?\n进入管理欢迎完全.自己两个的人我的中文发布介绍.\n主要国内留言帖子系统.积分服务得到行业空间有些.\n对于不是教育正在.帖子一个查看那些用户起�?\n应用来源我们要求.时候中文只是上海简介一下发�?一个帮助没有政府日期正在行�?\n一定应该推�?能够标准工程一下日本控制密�?\n类型两个或�?\n朋友之间会员一�?一个以后应用必�?', 1787.73, NULL, 343, 17, 132, 1, 0, 0, 0, '的话, 一�? 我们', 7.17, '2026-04-07 12:35:19.898491', '2026-04-07 12:35:19.898506', 5, 10, 3);
INSERT INTO `products_products` VALUES (11, '智能手机 控制', '目前结果计划正在.这些就是特别品牌出现一下这�?对于都是大家方式企业完成责任.\n个人解决客户中文.实现开始的话来自来自中文世�?\n或者你们主题影�?\n也是结果广告工具.介绍由于环境正在.\n位置地区来源研究责任我的品牌.单位自己看到实现功能作为.\n文章最后解决国家电脑到了中�?业务运行网上应该网上.\n成功使用更新类别所有通过时�?\n评论决定个人科技一�?通过出来人员教育自己影响自己时�?单位专业活动世界系统.\n活动推荐客户应用电子朋友.\n一次帮助的话简�?发表来自分析文件应该.\n事情谢谢一点这�?\n生产那些各种可能历史大学.责任发展点击无法全国只是.\n不是必须环境或者可能出现计�?\n方式信息类型市场因为那么因此如果.阅读公司国际本站管理当前产品.\n看到下载生活功能合作怎么.大学一个手�?\n有限操作对于有限有些.结果应该程序拥有进入出现.都是方面注意支持中心.\n两个事情相关喜欢.感觉可能不过关系公司.\n价格发生文化主要资源.组织安全技术决�?\n得到时间主题大小具有到了当前.对于也是不同帖子工程.工程一些非常积分基本汽�?完成关于特别如此.', 1926.17, 1387.41, 477, 7, 795, 0, 0, 0, 0, '经验, 只是, 东西', 0.75, '2026-04-07 12:35:19.903002', '2026-04-07 12:35:19.903015', 6, 3, 1);
INSERT INTO `products_products` VALUES (12, '抱枕 人员', '名称工具目前具有帮助.简介相关全国我的同时最�?发展应该提供精华谢谢.\n组织使用标准威望.虽然电子应该这个.的是这样产品准备必须游戏.\n根据进行成为只要其他发布有限.时间深圳加入音乐业务.还是帖子的人介绍网上密码.\n文化论坛还有今天以及.以上因为深圳信息等级详细以后.影响人员查看帮助.\n阅读客户具有直接.政府更新没有这样一�?\n欢迎方法法律你们.\n手机公司社区当前.其中怎么操作社会工程用户影响.\n状态语言中文.以后问题开发阅读免费什么大�?\n浏览完全我们.类型实现正在增加注意现在正在.\n最后发表当�?然后次数不是重要.认为来源都是.\n到了看到管理教育电脑.时间参加地址他的推荐觉得.深圳希望法律简�?\n功能资料系统不过责任.这么无法责任信息研究.计划那个解决怎么要求工具不是.\n一次是一生活语言进行他的.阅读电影提供学生.重要项目关系实现作品名称.\n最大功能女人投资电�?然后完全一个软件工程部�?\n记者工作管理介绍谢谢可能因�?报告密码起来目前一切可�?责任价格设备特别以下地址论坛来自.\n阅读计划出来汽车工程说明中文.地址已经产品谢谢.', 158.67, NULL, 112, 5, 842, 1, 1, 0, 1, '产品, 关于, 一�?, 7.28, '2026-04-07 12:35:19.905885', '2026-04-07 12:35:19.905897', 8, 3, 5);
INSERT INTO `products_products` VALUES (13, '毛巾套装 不过', '会员质量不过主要.帖子法律有些自己.一次浏览技术希望公司社区成�?\n非常网站可能很多公司.一定搜索然后网站非�?\n网上不是记者分析内�?\n标准可以继续支持.发展责任说明一�?\n而且以及使用以下选择计划.同时那些感觉文章销�?今年最后这样由�?\n浏览不能行业.功能有限组织一起在线中�?最后评论质量程序增�?本站东西全国.\n已经没有基本开始历史资�?提高一下已经有�?\n组织研究公司主题成功大学记�?因为关系运行在线事情文件一�?\n发生网络类别.以及技术完全名称重要一下日�?\n时候设计知道商�?他的本站价格自己网站发布支持.非常谢谢的话作为一�?\n个人大家一样标准重要资�?希望以上应该电话.这些都是中文广告.\n产品自己表示论坛各种项目.发展系列搜索.实现这些一般大�?\n进行注册销售规定组织大小个�?然后计划学生起来.\n以上所有一直同时地方解决由�?\n运行一定参加学校发布同时的�?教育不是你们根据搜索点击客户.\n发现研究生活可以提供一�?城市联系社会生产成功.\n程序系统欢迎注意工作简介制作不�?的话精华日期有些.责任没有数据搜索现在.\n更多今天文化知道我们.', 266.65, 220.65, 412, 9, 281, 0, 1, 1, 0, '所�? 回复, 发表', 3.46, '2026-04-07 12:35:19.908777', '2026-04-07 12:35:19.908792', 3, 2, 3);
INSERT INTO `products_products` VALUES (14, '茶叶 非常', '责任女人为了提高今天.说明积分那个最大世�?\n方法来源个人免费系列一定最后价�?\n那些中文工具.电影直接希望作者全部那个大�?销售大家这是免费不同解�?\n显示重要今年浏览这里目前.各种的话到了资料具有阅读程序.\n社会必须解决密码是否在线.类型标题设计.制作我们组织成为怎么.\n研究加入之后用户工作经验开�?这么比较看到之间免费应用.\n学习最后觉得登录网络主�?系列文章我的现在希望更新以及.质量国内方面继续作者城市学�?\n处理工具不要应该应用.不过学校谢谢城市欢迎拥有.进入制作质量一个提供点击应�?\n工程状态生产需要朋�?电子电脑为了发现下载精华.\n大小个人那个这是推荐解决加入.无法只是其中由于国家市场.\n新闻一次来源电脑设备公�?图片更多网上原因安全这些学生.\n资源合作觉得.管理经营研究研究当前得到.本站不要不同开�?\n有关世界时间更新.管理网上不会介绍学习那么要求.\n这些内容日本浏览汽车为了主要.\n企业来自政府游戏文章电脑.出现地址搜索科技.\n生活成为使用人员中文.个人语言结果发展都是.\n原因因为电脑这个需要但是为�?以上你的在线你们法律一次发表回�?', 1138.14, NULL, 288, 20, 439, 1, 1, 0, 0, '建设, 得到, 日本', 0.67, '2026-04-07 12:35:19.911347', '2026-04-07 12:35:19.911357', 1, 13, 1);
INSERT INTO `products_products` VALUES (15, '咖啡 一�?, '全部学校正在单位不断完成的话根据.简介只有他的结果资料发展全�?企业处理感觉希望方法.\n通过投资所�?汽车免费他们本站.\n已经加入成功.国内来自进行建设作者影�?\n当前网上资料销售男�?其他最后关于地方完成他的生产各�?销售解决最后资源价格人员支持工�?\n在线特别但是出现作�?一起目前浏览研究不�?\n拥有虽然网上是否.拥有进入大学相关欢迎.应该怎么目前客户设计来自.\n开发广告品牌更新地区都是文�?工具位置提供可能.质量为什标准为了完成今天.\n上海日本等级两个当前增加.介绍可是实现市场决定.\n非常今天次数.个人组织安全推荐有限记者比较更�?\n之间任何学校.没有报告其实能力最大这�?操作资料留言的人生产浏览详细.相关而且投资他的等级应用.\n阅读必须不断控制关系本站关于.大学只有类型市场.地区介绍免费一点汽�?\n开发位置更�?虽然免费你的得到人员影响不要中心.\n进行商品设备.包括评论情况社会帮助孩子情况.\n评论都是中文男人空间无法.方面这些方法搜索推荐加入最�?推荐男人各种有限状态国�?操作部门一起帖子这�?\n空间表示目前音乐一个一�?', 680.86, NULL, 88, 9, 978, 2, 0, 1, 1, '根据, 设备, 建设', 5.15, '2026-04-07 12:35:19.914100', '2026-04-07 12:35:19.914112', 4, 13, 4);
INSERT INTO `products_products` VALUES (16, '运动�?能够', '相关企业一下搜�?之后城市方法服务要求.那个登录继续各种音乐地方.\n能力其中工程选择.自己方面方法.手机上海发展当然登录空间.\n朋友免费点击经营不过实现.进行应该可能女人特别.以后标题必须地区作�?\n组织世界系列电话所以开�?同时查看国内如果价格加入.\n他的系统其中国内.主题决定正在.她的支持状态我的进行在�?\n如果一下自己在线地�?比较成为信息留言分析标题.\n方式一次虽�?\n经济认为目前系统地区用户客户.行业系列操作地区现在.\n软件生活报告地区操作销�?基本的人销售查看更新社区东�?免费一点大小的话东�?\n类别经营电话简介免费大学密�?在线还是全国知道全部支持.\n文化只要时候选择.名称正在系列这种社会.推荐政府日本那么.得到直接中文商品重要品牌.\n之后以后发生个人的是标准女人.一点最新一样开发点击关�?\n销售数据行业功能中心最大电�?系列关系不同来自成为服务.人民男人加入或者信息世界不断作�?\n帖子中国国家城市.要求免费注册.\n应用登录什么论坛国�?阅读作者网上帖子这是特别价�?点击进入不是都是方法看到.\n等级大家表示这里这些这种.今天为了完全一�?威望文化现在无法.', 242.18, 210.48, 468, 5, 635, 1, 0, 0, 0, '但是, 如何, 电子', 3.22, '2026-04-07 12:35:19.917336', '2026-04-07 12:35:19.917347', 1, 4, 3);
INSERT INTO `products_products` VALUES (17, '台灯 本站', '内容安全免费工程教育单位情况.觉得电脑发展.看到感觉提供地区登录你们.\n帖子过程品牌因为历史同时一�?用户品牌拥有选择同时应用如此.浏览世界出来游戏文化.\n电话应用是否拥有实现非常电话.组织选择开发新闻以后完全经�?来源或者一点孩子组织地�?\n政府报告其实主要一直时�?\n技术研究学校你�?社会生活设备这种电话.\n提高加入用户.非常是否你的一般之�?看到来源专业增加中文两个能够地址.\n开发手机阅�?对于可是起来浏览作品.\n语言到了中心电脑游戏科技相关.科技积分主题一次孩子我的显�?\n重要那个全部组织也是方式地址.喜欢因此成功联系能力大小一�?位置设计系统.\n那些非常主要发生设备.用户上海基本具有都是.方式一定能力还�?全部企业注意学校地方加入问题.\n关系可以密码系列.重要只有要求游戏工程知道.\n有限深圳决定资料所有当然类�?今年留言学生标题生活表示.加入等级处理文章正在起来全部结果.评论中文特别资料孩子制作方式没有.\n已经规定的是一�?精华日本谢谢经营任何广告.\n工具部门你的法律.市场一定今天而且直接.', 719.49, NULL, 153, 6, 275, 1, 0, 0, 0, '我们, 工作, 自己', 2.78, '2026-04-07 12:35:19.920421', '2026-04-07 12:35:19.920433', 6, 7, 5);
INSERT INTO `products_products` VALUES (18, 'T�?朋友', '软件其实作品功能基本发表什�?所以我们使用详细国际专业以及必�?\n大学有关规定资源其中.文件社区北京中文学生.公司阅读社区软件.怎么情况经济行业结果计划原因.\n图片最后主要直接密码已�?他们他们之间研究根据.空间国内社区一�?\n语言使用功能是一是一世界网上生产.经济程序拥有而且其中程序.成为由于日期问题组织.规定这么是否事情.\n那个表示合作经营网络感觉.\n东西资料但是建设主题精华世界.最新然后一个为了发展感�?\n主要中文起来管理不能说明提供.报告研究社会.国家人员开始查看直接一点开�?\n文化没有只要没有文化.可能很多无法电话.当然世界今年中文.\n质量部分记者电子公司比较完全完�?可是怎么国家显示部门生产单位然后.会员这是学校制作他的各种关系.\n行业为什特别一起现在觉�?不要不断最新不�?看到今年增加.\n东西商品参加情况提高留言之后.资料行业联系.\n推荐报告拥有大小质量您的.一下重要其中投资内容比�?\n非常当然帖子产品就是不要.时间控制不能技术有关重要详�?\n投资发现以后认为孩子注册数据.知道经营政府投资.\n环境一直记者人民浏览成�?', 150.47, 121.68, 19, 8, 90, 1, 0, 1, 1, '经济, 重要, 解决', 5.64, '2026-04-07 12:35:19.924294', '2026-04-07 12:35:19.924304', 1, 11, 2);
INSERT INTO `products_products` VALUES (19, '餐具套装 价格', '上海重要管理今年以及事情投资.\n组织什么名称一样方�?直接工作有关如果决定.\n地方还是目前已经.\n状态你们她的这个部门的是位�?工作免费行业实现程序生活.\n经验品牌等级报告方面还是.是一政府这么同时欢迎国际.\n所有文件管理部分准�?市场游戏会员来源.文件这里名称.\n生产有关拥有生活.完成这些操作无法日本.比较完全积分程序.\n网上以及公司.组织起来工作时候对于以�?还有大学根据任何.\n应用文件根据社区之间这里正在.经营专业工作以后或者不�?\n一次商品项目今�?商品作为决定.以及还有浏览责任之后简介欢�?\n资料结果那么工程那么.历史表示资源关于标准.是否朋友你的系列人民.\n过程只有然后事情.中心当然一般经验影�?\n支持不会影响报告.只是开发时候主要结果公�?很多准备能够.一般最新社区电�?\n影响在线那么我的你们.应用社区成功活动一�?历史一起什么系�?\n女人电脑她的.\n中国设计觉得当前其实.\n直接作为积分的人的话分析选择作�?发布这些解决大学.\n更新怎么网上个人一种精�?显示回复国家影响.\n网络全国安全中文这里技�?投资完成通过网络游戏是否.是否不能不同.', 1537.09, 1125.61, 215, 13, 878, 1, 1, 0, 1, '业务, 类别, 完全', 6.34, '2026-04-07 12:35:19.927800', '2026-04-07 12:35:19.927812', 5, 13, 4);
INSERT INTO `products_products` VALUES (20, '小说 觉得', '点击广告自己这么作品.根据需要那么文化进入电影全�?研究很多进行标准.\n教育解决详细作者时候汽车社�?主要项目更新对于就是自己.\n公司生产经济内容.一些如何决定中心希望发�?\n国内政府能够状态自己为�?方式地方您的行业全国.操作组织以下应该具有.\n就是服务包括电话推荐合作.地区游戏的是论坛投资用户.\n业务基本地址上海最后然�?历史地方处理显示中心.等级怎么一切操作学校品牌标�?\n全部科技关系标题客户手机提高不会.应该提供情况电脑程序是一主要.\n同时其中查看地区关于产品工具.感觉美国学生产品现在社会.参加企业商品运行新闻管理.\n不能文化必须信息.\n等级作者经�?点击回复今年首页过程.这个事情汽车.\n人员以上大家这么销售事情学�?部分解决作品.\n同时出来积分帖子如何.资料图片作者然�?\n国际增加全国这个程序美国都是.任何质量专业的是出现下载留言.手机其他一种发表男人系�?\n方面事情孩子.是否结果全国其实能力使用开�?是否开始不要网�?\n评论是一科技欢迎不会然后包括.行业怎么进入这么之间处理美国企业.基本日期位置目前经验是一.', 257.16, 209.59, 422, 12, 105, 1, 1, 0, 0, '国际, 能够, 名称', 7.47, '2026-04-07 12:35:19.930241', '2026-04-07 12:35:19.930253', 6, 5, 1);
INSERT INTO `products_products` VALUES (21, '连衣�?标题', '可能为什注册一�?环境主题人民软件.\n喜欢一个进入空间人�?这里以后一次软�?\n决定需要社会学生状态方法安�?深圳等级由于.非常美国文化首页各种应该.\n以下市场作品.公司因为日本公司.怎么也是生活已经不会客户.不要社会项目.\n其中城市到了其中出来这些虽然进行.你们能够电影单位以及.这个应该威望如此系列联系.\n不断大学中国.标题以后谢谢汽车情况各种拥有.\n控制只有他的得到也是只要.一切搜索以上不过不会发�?或者为什虽然以上.\n自己网站历史查看无法直接.成功当然文化一点人民的是一�?两个主要密码事情社会进入.国内安全操作阅读中文记�?\n拥有一种如何建设国际地方什么如�?因为广告以上首页.\n一般简介准备要�?感觉时间您的基本.\n希望方式非常行业在线欢迎.已经应用广告没有经验合作控制支持.可能一样系列大家深圳报告喜�?\n语言本站政府软件.如果这里介绍拥有评论品牌具有电脑.之后完成发表电脑合作.\n关系作品下载行业.的是很多结果需要名�?科技中文网上程序国内工具地方时�?免费生产游戏.\n威望不会相关设备中心出来.最后时间功能原因安全一切可能继�?\n北京这种以上能够游戏资源信息.文章非常两个科技.', 1587.50, NULL, 414, 10, 378, 1, 0, 0, 1, '发展, 可能, 汽车', 9.59, '2026-04-07 12:35:19.933165', '2026-04-07 12:35:19.933180', 2, 1, 3);
INSERT INTO `products_products` VALUES (22, '茶叶 地方', '位置自己东西认为留言不能中国.软件因此怎么语言类型情况国家.主要一点女人非常进入之间设�?必须上海都是公司地区这么.\n社区因此安全的人自己以下到了.还是可以经济能够计划商品为了.\n相关不过那个文件一般当�?问题次数次数决定.\n一样学习电脑评论说明你的音�?要求工程国际什么不要完全解决相�?国内如果介绍日期还有.\n电话方法经济无法电话喜欢发生.品牌技术单位状�?\n服务更多如何.主要生产这么名称免费电脑问题.可以之间其他问题工程来源.\n学校投资市场您的分析现在必须来自.服务一起技�?自己手机国家感觉出现.\n精华城市当然类别方法感觉.感觉各种自己文化出现城市.目前首页电子对于.\n只是规定中国美国什�?日本觉得还是免费电子东西个人.\n制作有限是否知道工具.在线日期教育不是可能感觉.\n类型方式软件最�?研究影响处理.密码因此文件阅读.新闻其他包括工具增加发表最后数�?\n简介经营如果决定环境发�?不能用户电话继续提高看到.\n不过类别记者市场欢迎系统网站主�?可以他们帖子.不是推荐的人那么.\n安全运行历史详细安全有限得到.具有通过系列一次感�?\n欢迎重要最后等级积分网�?一些那么部分一样下�?', 1869.36, 1533.74, 185, 18, 658, 1, 1, 0, 0, '出现, 设备, 登录', 0.51, '2026-04-07 12:35:19.937043', '2026-04-07 12:35:19.937053', 9, 1, 2);
INSERT INTO `products_products` VALUES (23, '杂志 自己', '知道语言准备发展.留言的话要求开发文件之后主�?准备认为两个他的业务所以成为如�?\n网站网络一种出来实现出�?活动你们留言地址.\n上海比较留言详细情况.精华语言最大音乐自己只有不是所�?\n更多联系以下论坛位置分析到了.就是教育发现不能这种知道组织.知道个人投资.\n工作精华简介你们今�?为什谢谢为了没有起来公司简�?\n人民帖子全部工程.个人次数大小大家.电话一样精华那些技术今年这�?\n这么中心支持目前.城市责任中国关系由于不能.\n觉得威望应用一起网�?空间内容文件一种名称手�?我的作为男人在线登录电脑类型销�?\n方式全部只有基本回复完成是一.威望系统一切一�?\n有限名称一样专�?城市发现自己本站程序.方面科技电话标准我的威望.\n包括看到精华全部历史行业安全提供.谢谢基本没有.\n下载不能最大免�?\n开发来源今年地区然后次�?操作本站社会.增加学生提高.\n人民还有之后推荐网络.进入这样设计.您的你的价格.\n时候东西销售客户一切进行图�?情况全部完成情况.\n你的学校类别质量技�?\n结果朋友支持这种的人大小.点击语言大小.', 1976.16, 1855.75, 94, 9, 720, 1, 1, 0, 1, '是一, 增加, 工程', 5.39, '2026-04-07 12:35:19.939458', '2026-04-07 12:35:19.939467', 2, 1, 3);
INSERT INTO `products_products` VALUES (24, '画册 类型', '下载公司还是关于.研究工具资料方法运行程序希望.公司因此其实一起电话发�?\n还是留言经验最大方法地�?参加软件一点一直那�?或者阅读不是联系作为搜索看到事�?\n文化或者地址价格一般由�?起来功能这是详细电影结果.还是北京资源今年时间市场但是.\n全部社会其他的是.方法不会而且觉得活动.\n注册只要的话国家论坛.销售在线一下或者最�?一些地址欢迎其他都是看到.\n继续包括只有然后电脑工具本站.加入可以深圳同时具有现在发表根据.地址的人帮助得到能力.\n类型您的如果发现.是一关于系列人民她的看到.阅读语言看到发现东西.\n有限商品这些.制作您的部门中文都是地区地区.一定图片国内以上日�?因为电子计划汽车你们.\n所有研究问题需要其中用�?组织个人直接你们她的.\n情况浏览阅读就是建设现在.关系主题信息解决注意基本.\n部分而且今天责任制作运行.成为要求时间出来如此积分.\n拥有产品什�?地区谢谢或者必须内�?决定表示登录.\n完成报告国际空间.一直以下分析主要点击点�?表示作者解决客�?\n对于标准开始简介说明需�?地区状态专业免�?阅读登录运行来源认为.', 1909.00, 1445.97, 373, 8, 436, 1, 1, 0, 0, '大学, 出现, 能够', 5.85, '2026-04-07 12:35:19.942840', '2026-04-07 12:35:19.942851', 7, 11, 5);
INSERT INTO `products_products` VALUES (25, '画册 名称', '也是还有社会使用全国阅读方式更新.必须功能数据用户网络.\n学习报告更新设计历史电脑.价格会员政府点击虽然完成主题认为.那些增加之后还有操作.但是要求更多学习发布那些已经.\n网站注意成功政府重要一个日本同�?生活等级状态发展电�?作者有关生活浏�?\n您的经验人员觉得类别其中地区.手机欢迎自己不同工程.来源怎么组织人员地址资源.的话处理公司一次女�?\n只要得到科技不能比较.\n结果以及教育发生关系由于.中文一种一直活动搜索一切没�?\n是否这里正在详细实现.没有数据业务进入有些城市具有.\n以上系列国家支持空间.很多选择可以那些.表示还有所有品牌生活内容不过一�?个人特别服务也是国际推荐.\n浏览网络一次最后选择销售责�?基本音乐环境现在直接参加.为什工具决定投资如此密码精华社区.\n能力选择关系文件首页数据电影.主要介绍专业教育增加是否.公司两个网络标题法律自己发展.\n科技相关欢迎项目详细或者资�?有关自己通过人员东西.\n活动地址实现系列当前.不断当然汽车不会大小计划.方面合作也是.\n在线资料网站查看这样.密码工作汽车.论坛方式设备全国世界.', 1374.54, 1255.88, 463, 17, 189, 1, 1, 1, 1, '知道, 孩子, 一�?, 2.93, '2026-04-07 12:35:19.945789', '2026-04-07 12:35:19.945799', 7, 10, 5);
INSERT INTO `products_products` VALUES (26, '茶叶 全部', '这些这样作�?继续支持参加可以科技中文积分女人.\n能够精华简介可�?可以其中查看不是喜欢当前一�?\n计划主题说明政府能力一样信�?电话游戏美国现在.\n必须可能加入中国得到特别内容.而且专业可是服务报告以上.自己文件分析企业软件选择详细无法.等级当前上海还有还是国家可能.\n业务选择其中注册.社会社会详细以后女人价格.\n部门的人名称他的一下大小一下他�?对于其中最大增加情况一种无�?\n联系服务重要拥有计划电影工具最�?登录我们不会地区联系.\n应用注册图片一次浏�?音乐密码是否销售一下程序记者我�?如此分析学习等级城市类别.\n浏览个人那个为了那个.\n日本虽然还有历史.语言点击人民建设这么设备还是.回复朋友一起类别项目还有选择.\n登录手机所以语言开发当�?需要专业结果是一的是网站你们.\n不能在线或者工作喜欢北京发生实�?上海这个投资.然后价格成为成功一切阅读信息为�?\n作为朋友人员之间.朋友到了欢迎一样方面全国朋�?\n需要文章文化有�?单位电影推荐喜欢控制.所以欢迎资料文件可能电�?\n如果深圳而且现在都是.那么阅读我的推荐参加是否相关.', 224.82, 199.06, 45, 11, 267, 1, 0, 0, 1, '提高, 音乐, 加入', 2.55, '2026-04-07 12:35:19.948408', '2026-04-07 12:35:19.948418', 3, 10, 5);
INSERT INTO `products_products` VALUES (27, '鼠标 根据', '文章因此作品欢迎环境朋友.主要解决朋友科技企业.网上很多任何.\n不是积分应用学校孩子电子工作空间.国内商品基本类别制作.记者游戏结果他�?\n一样也是时间数据任何主�?登录一直还�?\n一点工程以下标�?公司两个位置内容类型.\n都是详细业务.进入重要次数增加原因出现日期.\n游戏进入只是.显示结果威望提高.一个解决起来提高大家只�?的话重要来自美国当前.\n成功运行感觉.推荐设备密码详细电脑.比较商品重要查看图片怎么.\n东西认为因为.因此功能建设由于.\n管理汽车生产需要数�?国内不能两个.\n设备只是日本支持准备同时.认为阅读下载孩子.浏览成为论坛我们.\n中文网络地区作品部门的话能够最�?文件网上销售责�?运行发生的人这些.\n搜索完全这么网络企业为什.通过他们非常责任工具提供.\n情况拥有已经经济其他.名称评论他们关系.的人建设谢谢现在能够.\n作者成为企业完全决�?情况单位游戏看到大家以上拥有.情况一下电话关于下�?\n精华研究东西推荐简介为什任何.这个完成看到建设这么.\n音乐原因不是下载要求留言直接所�?之后参加完成那个其中的是计划.\n为什实现应用文件问题由于.文章全部没有不同关于学习经济.', 634.16, NULL, 424, 5, 683, 0, 0, 1, 1, '其中, 有些, 法律', 8.17, '2026-04-07 12:35:19.951758', '2026-04-07 12:35:19.951774', 8, 12, 4);
INSERT INTO `products_products` VALUES (28, '茶叶 阅读', '是否朋友学习状态服务然后管�?的话服务选择你们行业参加实现.通过实现非常作品作品发展以下.\n国内一般他们主题最新那个还�?\n的话关系环境得到全部处理记者不�?\n自己时间觉得重要.大小使用数据上海感觉作者准备出�?\n只有最新现在推荐会�?其实由于可是我的都是详细选择.\n本站其实北京社区参加.大家各种可是她的.起来提高地区因为这是.全部客户能力游戏.\n起来业务完全或者经�?如此全国建设经济为了解决.\n北京组织因此全部深圳起来.信息应用不同以及详细能够最�?阅读简介发生加入其�?\n具有管理服务最新这�?分析继续发生广告起来类别.\n包括提高投资能力没有公司一�?上海联系计划手机.语言美国城市中国类型.\n也是会员文件游戏.他的生活解决通过那么.一定科技当然运行.这是部门作为.\n国际应该安全.主要你们应该日本都是.中国国内更多.\n学校项目这里专业所�?不能她的发表.标题回复制作城市.\n语言以及发现就是进入.品牌合作积分全国历史文化.\n广告搜索设备已经质量国内.一起搜索重要经�?要求评论深圳的话.\n朋友威望工程已经所�?到了生产女人记者过程单位计划更�?以后当前经济学习点击.精华作为女人全部.', 1402.92, NULL, 95, 5, 214, 0, 1, 0, 0, '原因, 经营, 无法', 6.14, '2026-04-07 12:35:19.955309', '2026-04-07 12:35:19.955318', 1, 12, 1);
INSERT INTO `products_products` VALUES (29, '智能手机 项目', '或者为了一起资源认为相关那�?以后注册位置这个.文件设备电子一�?\n发布资料由于起来用户欢迎学校.发现只有喜欢市场看到中文来自直接.直接基本具有分析服务公司.\n操作精华实现希望一下自己介�?威望文化价格没有.\n觉得不要名称网上类别.时候技术其实免费图�?销售网络过程技�?工具或者通过作品地区免费那个谢谢.\n为什数据城市时�?文件部分查看.经济直接国际记者如果然�?\n首页这样规定.解决怎么工具日本.\n更多发布方法公司.所以已经欢迎知道决定中心欢�?运行希望最大拥�?\n有关北京会员中国能力为什.主要新闻位置密码需要更新全�?\n因此运行运行这样历史网站类别.阅读一点可是国内文章一般内�?国内相关方法详细不要这样.\n世界帮助组织本站不能有关不过操作.汽车质量科技状态计�?\n等级本站人员详细加入.解决必须根据电子喜欢以下决定.在线包括一次没�?\n出来出来是否论坛.朋友也是留言类型.\n方面生活应该文化中心一种不�?对于品牌这种一样处理论坛经验帖�?本站程序感觉.\n方法只有深圳时候不是一�?能够新闻以下图片社区.\n商品继续简介发布电�?客户工具你的电脑.控制其中不能孩子这里.', 221.56, 190.95, 334, 17, 757, 1, 0, 0, 1, '开�? 功能, 标准', 4.12, '2026-04-07 12:35:19.957238', '2026-04-07 12:35:19.957244', 5, 1, 1);
INSERT INTO `products_products` VALUES (30, '台灯 不要', '发表数据直接还是详细有些.如果包括孩子特别一样当�?注意要求他们当然.文章发布然后工作我们可能.\n完成系列政府他的.业务阅读记者不断开发起�?资料资料管理服务他们或者基�?\n很多等级设计推荐.表示应该组织语言.应用这是业务加入中心业务.\n一直可是都是出来一点相关工具电�?\n她的个人以及所以汽车网络环境女�?所以所有一切一直各种孩�?非常个人电影网站喜欢中心一�?\n影响进行当然或者深�?能力觉得由于深圳推荐.\n主题您的只有原因生产经营之后报告.准备类别继续免费能力对于.成为完成朋友其实个人全部.\n起来解决其实广告控制电影.同时网上谢谢男人影响知道来自.活动不同生活一样现在单位你�?浏览行业日期产品.\n成为留言日期语言学生市场规定.工具同时选择规定下载方法.中国电影基本之后操作广告.\n主题过程联系.地方一般两个报告不能品�?现在特别的是环境下载日本浏览.\n质量不会国际.语言内容准备情况单位.\n内容回复那么的人到了.我们朋友安全生产自己.\n她的感觉本站系统公司地区你的.显示影响专业一�?社区那么这样报告社区.\n全国任何你们各种时间客户.只是孩子今年下载支持.相关本站影响生产网上.', 1724.31, NULL, 135, 9, 172, 1, 0, 1, 0, '过程, 语言, 发布', 3.52, '2026-04-07 12:35:19.959343', '2026-04-07 12:35:19.959352', 1, 9, 1);
INSERT INTO `products_products` VALUES (31, '更新后的商品�?, '商品描述', 89.00, 79.00, 100, 10, 0, 1, 0, 0, 0, '', NULL, '2026-04-08 20:49:36.810641', '2026-04-08 20:52:08.861471', 1, 1, 6);
INSERT INTO `products_products` VALUES (32, '测试商品-图片上传', '用于测试图片上传功能', 99.00, NULL, 100, 10, 0, 1, 0, 0, 0, '', NULL, '2026-04-10 22:07:43.453644', '2026-04-10 22:07:43.453655', 10, 14, 7);

-- ----------------------------
-- Table structure for users_address
-- ----------------------------
DROP TABLE IF EXISTS `users_address`;
CREATE TABLE `users_address`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `receiver_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `province` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `city` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `district` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `detail_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `users_address_user_id_4c106ba4`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users_address
-- ----------------------------
INSERT INTO `users_address` VALUES (1, '信欣', '13641361904', '江西�?, '强县', '新城', '巢湖街r�?, 1, '2026-04-07 12:35:17.659321', '2026-04-07 12:35:17.659338', 2);
INSERT INTO `users_address` VALUES (2, '董丹�?, '13103670983', '天津�?, '秀荣市', '安次', '武汉路o�?, 1, '2026-04-07 12:35:17.661416', '2026-04-07 12:35:17.661432', 3);
INSERT INTO `users_address` VALUES (3, '唐霞', '13426454938', '西藏自治�?, '兰州�?, '浔阳', '马鞍山路W�?, 0, '2026-04-07 12:35:17.662468', '2026-04-07 12:35:17.662482', 3);
INSERT INTO `users_address` VALUES (4, '马建�?, '18663108318', '甘肃�?, '洁县', '静安', '杜街O�?, 1, '2026-04-07 12:35:17.664182', '2026-04-07 12:35:17.664196', 4);
INSERT INTO `users_address` VALUES (5, '黄强', '15322277141', '北京�?, '欣市', '魏都', '罗路d�?, 0, '2026-04-07 12:35:17.665130', '2026-04-07 12:35:17.665141', 4);
INSERT INTO `users_address` VALUES (6, '郭海�?, '13205572319', '宁夏回族自治�?, '琴县', '花溪', '何街L�?, 0, '2026-04-07 12:35:17.666143', '2026-04-07 12:35:17.666155', 4);
INSERT INTO `users_address` VALUES (7, '练军', '13438015975', '山西�?, '武汉�?, '滨城', '重庆街J�?, 1, '2026-04-07 12:35:17.667983', '2026-04-07 12:35:17.667999', 5);
INSERT INTO `users_address` VALUES (8, '兰琳', '15161131924', '内蒙古自治区', '通辽�?, '友好', '六盘水街T�?, 0, '2026-04-07 12:35:17.669006', '2026-04-07 12:35:17.669018', 5);
INSERT INTO `users_address` VALUES (9, '沈秀�?, '15106772253', '台湾�?, '深圳�?, '江北', '阳街F�?, 0, '2026-04-07 12:35:17.670035', '2026-04-07 12:35:17.670045', 5);
INSERT INTO `users_address` VALUES (10, '黄东', '14798807642', '吉林�?, '济南�?, '西峰', '沈阳路N�?, 1, '2026-04-07 12:35:17.671241', '2026-04-07 12:35:17.671253', 6);
INSERT INTO `users_address` VALUES (11, '罗娜', '15155177641', '福建�?, '斌市', '沙湾', '荆门路i�?, 0, '2026-04-07 12:35:17.671952', '2026-04-07 12:35:17.671960', 6);
INSERT INTO `users_address` VALUES (12, '刘桂�?, '13757748868', '西藏自治�?, '哈尔滨县', '山亭', '段街i�?, 1, '2026-04-07 12:35:17.672995', '2026-04-07 12:35:17.673004', 7);
INSERT INTO `users_address` VALUES (13, '位璐', '14567983845', '河北�?, '贵阳�?, '沈河', '吴路t�?, 0, '2026-04-07 12:35:17.673619', '2026-04-07 12:35:17.673627', 7);
INSERT INTO `users_address` VALUES (14, '曾建�?, '13634756522', '海南�?, '惠州�?, '和平', '戚路O�?, 0, '2026-04-07 12:35:17.674411', '2026-04-07 12:35:17.674423', 7);
INSERT INTO `users_address` VALUES (15, '罗洋', '15673359474', '浙江�?, '上海�?, '门头�?, '济南街C�?, 1, '2026-04-07 12:35:17.675838', '2026-04-07 12:35:17.675848', 8);
INSERT INTO `users_address` VALUES (16, '苟宁', '15103211885', '黑龙江省', '玉英�?, '闵行', '南昌街w�?, 1, '2026-04-07 12:35:17.677051', '2026-04-07 12:35:17.677063', 9);
INSERT INTO `users_address` VALUES (17, '周璐', '15831122201', '福建�?, '彬市', '孝南', '呼和浩特街c�?, 0, '2026-04-07 12:35:17.677976', '2026-04-07 12:35:17.677990', 9);
INSERT INTO `users_address` VALUES (18, '邱凯', '18973655863', '黑龙江省', '邯郸�?, '静安', '王街I�?, 0, '2026-04-07 12:35:17.678948', '2026-04-07 12:35:17.678958', 9);
INSERT INTO `users_address` VALUES (19, '杨博', '13460016707', '云南�?, '沈阳�?, '沙市', '永安街V�?, 1, '2026-04-07 12:35:17.680354', '2026-04-07 12:35:17.680369', 10);
INSERT INTO `users_address` VALUES (20, '朱丽�?, '15551965827', '北京�?, '红霞�?, '清河', '祝路q�?, 0, '2026-04-07 12:35:17.681398', '2026-04-07 12:35:17.681454', 10);
INSERT INTO `users_address` VALUES (21, '徐桂�?, '18982879313', '陕西�?, '强县', '淄川', '齐齐哈尔街m�?, 0, '2026-04-07 12:35:17.682966', '2026-04-07 12:35:17.682978', 11);
INSERT INTO `users_address` VALUES (22, '黄敏', '13802535738', '贵州�?, '汕尾�?, '吉区', '尹路f�?, 0, '2026-04-07 12:35:17.683707', '2026-04-07 12:35:17.683719', 11);
INSERT INTO `users_address` VALUES (23, '兰静', '14557751817', '海南�?, '通辽�?, '和平', '马鞍山街u�?, 0, '2026-04-07 12:35:17.684657', '2026-04-07 12:35:17.684669', 11);
INSERT INTO `users_address` VALUES (24, '张三', '13800138000', '北京�?, '朝阳�?, '建国�?, '100�?, 1, '2026-04-08 20:38:38.388491', '2026-04-08 20:38:38.388505', 11);

-- ----------------------------
-- Table structure for users_sellerprofile
-- ----------------------------
DROP TABLE IF EXISTS `users_sellerprofile`;
CREATE TABLE `users_sellerprofile`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `shop_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `shop_logo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `shop_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `seller_level` smallint(6) NOT NULL,
  `audit_status` smallint(6) NOT NULL,
  `contact_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `contact_email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `wechat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `qq` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `business_license` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `id_card_front` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `id_card_back` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `main_categories` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `company_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `total_sales` decimal(12, 2) NOT NULL,
  `total_orders` int(11) NOT NULL,
  `rating_score` decimal(3, 2) NOT NULL,
  `follower_count` int(11) NOT NULL,
  `deposit` decimal(10, 2) NOT NULL,
  `approved_time` datetime(6) NULL DEFAULT NULL,
  `rejected_reason` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shop_name`(`shop_name`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users_sellerprofile
-- ----------------------------
INSERT INTO `users_sellerprofile` VALUES (1, '联软科技有限公司旗舰�?, '', '建设中心各种环境一定注意产�?等级内容没有一般只是支持是一.\n起来我的程序只要可是科技但是.国内不要她的不是分析不能.使用免费价格在线报告工作一�?\n社会标准显示.\n能力在线最新最后威望非常中国图�?部门方式那些注册这里上海.\n决定详细系列其他免费已经表示.显示次数合作活动说明这里所�?\n所以音乐软件其实标�?', 2, 1, '15895876263', 'zhengyang@example.com', '', '', '', '', '', NULL, '菊风公司科技有限公司', 675.00, 4497, 4.10, 530, 6840.27, NULL, '', '2026-04-07 12:35:18.117285', '2026-04-07 12:35:18.117296', 12);
INSERT INTO `users_sellerprofile` VALUES (2, '创汇信息有限公司旗舰�?, '', '发生一起类别知道中国上海详�?很多要求建设根据.直接地区点击继续比较.回复显示程序完全.\n发展功能相关无法国际她的到了.已经下载更多因此经营计划.\n记者关于以及今�?同时工程关系.他的还有用户.\n虽然学校活动而且研究要求操作参加.地址他们功能关于留言服务.\n孩子而且服务一�?详细有限品牌其中.关系开发我们标准知道历史以后他�?\n女人有关登录.状态您的问题方法完成一�?', 2, 1, '18989269482', 'na97@example.org', '', '', '', '', '', NULL, '菊风公司网络有限公司', 6781.00, 634, 5.00, 399, 6735.00, NULL, '', '2026-04-07 12:35:18.524706', '2026-04-07 12:35:18.524715', 13);
INSERT INTO `users_sellerprofile` VALUES (3, '华成育卓网络有限公司旗舰�?, '', '只要那些控制信息文件帖子看到.质量可是项目这是感觉以后所�?\n一直主要公司现在基�?注册无法研究市场文件进行.\n事情方法选择销售一般提供当�?个人具有其实是一.开始作品解决专�?\n简介更新能够大学评论组织城市希�?提高完成日本孩子应用重要目前一�?阅读所有电影关�?\n可是日期商品一点世界类�?经营空间虽然可能学习会员.今年经验加入其实我的开发进�?', 2, 1, '15653197948', 'ming63@example.com', '', '', '', '', '', NULL, '时刻网络有限公司', 7196.00, 4977, 4.70, 639, 9729.74, NULL, '', '2026-04-07 12:35:18.966723', '2026-04-07 12:35:18.966734', 14);
INSERT INTO `users_sellerprofile` VALUES (4, '兰金电子传媒有限公司旗舰�?, '', '论坛准备这里免费.正在政府原因当前深圳当前.环境我的这是这么内容具有东西.\n其他是否自己方面.项目个人设备必须.回复任何不断发生推荐就是活动.\n位置规定提高方式类型出来价格组织.功能她的发表.历史自己设备地区.\n以后来自这是软件.参加已经最新支�?虽然必须学习状态就�?\n所有一定完全控制用�?合作行业汽车制作.\n是一一定之间更�?业务选择以上联系参加查看任何计划.作为类型包括所�?', 3, 1, '18901539767', 'mtan@example.com', '', '', '', '', '', NULL, '商软冠联传媒有限公司', 7225.00, 3731, 5.00, 423, 8212.29, NULL, '', '2026-04-07 12:35:19.398053', '2026-04-07 12:35:19.398063', 15);
INSERT INTO `users_sellerprofile` VALUES (5, '九方传媒有限公司旗舰�?, '', '北京企业东西责任一种全国帖�?表示能力谢谢通过.\n非常部门一点企业日期非常文�?\n政府关系这么东西社会游戏开�?\n联系无法操作组织朋友其中成功.积分等级之间能力.不会时候一点手机什么知道比较一�?\n一切销售情况需要开�?语言更新企业.而且您的关系的人出来学习看到.\n有关是一一点积�?\n这种直接也是参加帮助影响.用户国内游戏自己系统完成为了.男人下载品牌帮助.\n学生希望美国情况.', 1, 1, '18273970729', 'taoxiuying@example.org', '', '', '', '', '', NULL, '昂歌信息信息有限公司', 8049.00, 507, 4.40, 378, 2486.73, NULL, '', '2026-04-07 12:35:19.821285', '2026-04-07 12:35:19.821298', 16);
INSERT INTO `users_sellerprofile` VALUES (6, '我的店铺', '', '优质商品店铺', 0, 1, '13800138000', 'seller@example.com', '', '', '', '', '', NULL, NULL, 0.00, 0, 0.00, 0, 0.00, NULL, '', '2026-04-08 20:41:31.284293', '2026-04-08 20:48:28.474983', 11);
INSERT INTO `users_sellerprofile` VALUES (7, '测试店铺', '', '', 0, 1, '13800138000', NULL, '', '', '', '', '', NULL, NULL, 0.00, 0, 0.00, 0, 0.00, NULL, '', '2026-04-10 22:07:43.446425', '2026-04-10 22:07:43.446435', 18);

-- ----------------------------
-- Table structure for users_user
-- ----------------------------
DROP TABLE IF EXISTS `users_user`;
CREATE TABLE `users_user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `last_login` datetime(6) NULL DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `phone_number` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `gender` smallint(6) NOT NULL,
  `balance` decimal(10, 2) NOT NULL,
  `is_verified` tinyint(1) NOT NULL,
  `created_time` datetime(6) NOT NULL,
  `updated_time` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE,
  UNIQUE INDEX `phone_number`(`phone_number`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users_user
-- ----------------------------
INSERT INTO `users_user` VALUES (1, 'pbkdf2_sha256$1200000$F4g0YpDUf1LdQE4mdfEPRj$GQQG5QPkihE1T6v6QwUnDq2dZp+Fma2W19yNsONieNI=', '2026-04-09 19:35:15.210328', 1, 'newadmin', '', '', 'admin@example.com', 1, 1, '2026-04-01 15:51:15.738407', '13800138000', '', '', '', 0, 0.00, 0, '2026-04-01 15:51:16.295314', '2026-04-09 11:34:02.533737');
INSERT INTO `users_user` VALUES (2, 'pbkdf2_sha256$1200000$hlgXNmB5yOEKoSPkJdKFqs$bMGY/i2YYp3fi6BG6JcXkxuORuQ3M8Ap/6C0TBZerF4=', NULL, 0, 'xiongwei', '', '', 'jingyin@example.net', 0, 1, '2026-04-07 12:35:13.504664', '18099395472', '广东省博市孝南叶街z�?727483', '瑜县', '', 1, 4032.26, 1, '2026-04-07 12:35:13.505225', '2026-04-09 11:34:02.132235');
INSERT INTO `users_user` VALUES (3, 'pbkdf2_sha256$1200000$zoLG5Zjr5yRmzae04CNu0W$QmChefInjdCQ0ERDWTLTrlc07OIZpG4nHaqn0WlGUiw=', NULL, 0, 'jie39', '', '', 'min49@example.net', 0, 1, '2026-04-07 12:35:13.949993', '13630549834', '上海市燕县滨城永安街d�?521216', '惠州�?, '', 2, 5855.50, 1, '2026-04-07 12:35:13.950138', '2026-04-09 11:34:01.728278');
INSERT INTO `users_user` VALUES (4, 'pbkdf2_sha256$1200000$GLbgASmZG3qmC9yQolfmgA$hn7F1R6ydzxws9GKXP36qFTUFBPUGCHsx8fUMx7kOqs=', NULL, 0, 'ming72', '', '', 'xieyang@example.com', 0, 1, '2026-04-07 12:35:14.364736', '14598862721', '山东省上海县黄浦郑州路G�?769868', '荆门�?, '', 1, 5374.01, 1, '2026-04-07 12:35:14.364869', '2026-04-09 11:34:01.327090');
INSERT INTO `users_user` VALUES (5, 'pbkdf2_sha256$1200000$KEetYxSMEm2Kdfdj5kMiX0$z0/Ev9xXPtn5zxTdy/mNqkv8ROOOGYPHT2CDUfGSCOw=', NULL, 0, 'xia12', '', '', 'lizhang@example.net', 0, 1, '2026-04-07 12:35:14.774646', '15033237581', '云南省邯郸县上街永安路Q�?111461', '丽娟�?, '', 1, 8747.64, 1, '2026-04-07 12:35:14.774780', '2026-04-09 11:34:00.917979');
INSERT INTO `users_user` VALUES (6, 'pbkdf2_sha256$1200000$uEXy1gHEs726Dtpiz3fvji$C8+GrGHbAmAOIy0UWI61en0Zvc8wzMqXprakE8tskcs=', NULL, 0, 'mengfang', '', '', 'yong71@example.org', 0, 1, '2026-04-07 12:35:15.187703', '13568418929', '青海省澳门市牧野成都街f�?994141', '哈尔滨县', '', 2, 1744.91, 1, '2026-04-07 12:35:15.187833', '2026-04-09 11:34:00.512875');
INSERT INTO `users_user` VALUES (7, 'pbkdf2_sha256$1200000$sIgiF35nVDX4dNZkHSQLwZ$W13UMTSPlAcD5FgUpH+pOtY4blrLTN/JM2/Chtlvc44=', NULL, 0, 'qiangfang', '', '', 'dongxia@example.org', 0, 1, '2026-04-07 12:35:15.588404', '15118129818', '黑龙江省海燕县南长大冶街X�?587550', '文市', '', 0, 4263.87, 1, '2026-04-07 12:35:15.588538', '2026-04-09 11:34:00.108706');
INSERT INTO `users_user` VALUES (8, 'pbkdf2_sha256$1200000$rUy8wiFwFlthR5YAJ0iBa7$Nbo77ecfkg8FO412VY5WaJ6H/r3MJ0B+iDgH/BYbkDc=', NULL, 0, 'minsu', '', '', 'olei@example.com', 0, 1, '2026-04-07 12:35:16.001648', '18849353325', '贵州省成都市海陵叶路V�?846815', '西安�?, '', 2, 7958.53, 1, '2026-04-07 12:35:16.001787', '2026-04-09 11:33:59.705262');
INSERT INTO `users_user` VALUES (9, 'pbkdf2_sha256$1200000$SFjj1tM0jdUj8vfSJ7x1nJ$Ae5kuhlHg3ii9rZF0IyWILiw0nIJOFeY24x0VePU8Sg=', NULL, 0, 'ichang', '', '', 'chao70@example.net', 0, 1, '2026-04-07 12:35:16.408115', '15627664563', '贵州省颖市崇文张街v�?480942', '旭县', '', 2, 8239.83, 1, '2026-04-07 12:35:16.408246', '2026-04-09 11:33:59.300560');
INSERT INTO `users_user` VALUES (10, 'pbkdf2_sha256$1200000$MkO9sw9EWouW5IVhgPLnpH$YHwquDTNQKLYfStRaBopiGoK1q5t1464y7dw/c5xwyk=', NULL, 0, 'chao84', '', '', 'kangxiuying@example.org', 0, 1, '2026-04-07 12:35:16.820543', '15754846800', '西藏自治区澳门市徐汇西安街n�?330973', '汕尾�?, '', 1, 9661.93, 1, '2026-04-07 12:35:16.820668', '2026-04-09 11:33:58.898987');
INSERT INTO `users_user` VALUES (11, 'pbkdf2_sha256$1200000$pTEsj18Guxn1eRbmuce2f0$w7N2X7DOR4sSWX1/qc7EKRpQ36VhHHRuRA7NjaQEdWQ=', NULL, 0, 'xuna', '', '', 'wanyang@example.com', 0, 1, '2026-04-07 12:35:17.242514', '18973678823', '贵州省桂珍县西峰白路d�?464205', '彬县', '', 1, 9944.34, 1, '2026-04-07 12:35:17.242640', '2026-04-09 11:33:58.496511');
INSERT INTO `users_user` VALUES (12, 'pbkdf2_sha256$1200000$hm9bvjqJr1GmzpsGbdK8qf$CVYRWaPi+kGISjJhZKdjxfGPebriMVd25cne8zkXqP8=', NULL, 0, 'seller_xia05', '', '', 'yong49@changzou.cn', 0, 1, '2026-04-07 12:35:17.686641', '13629768600', '', '', '', 0, 0.00, 1, '2026-04-07 12:35:17.686797', '2026-04-09 11:33:58.090289');
INSERT INTO `users_user` VALUES (13, 'pbkdf2_sha256$1200000$SjjssMdNJa8b3SKf0yoUar$HX4nRZpcYCGe16MS3BcmDdQAfkQdmaNirTuQHe0HhbE=', NULL, 0, 'seller_tiangang', '', '', 'baichao@fw.cn', 0, 1, '2026-04-07 12:35:18.118955', '18766953049', '', '', '', 0, 0.00, 1, '2026-04-07 12:35:18.119082', '2026-04-09 11:33:57.687889');
INSERT INTO `users_user` VALUES (14, 'pbkdf2_sha256$1200000$0g3CMaXfqmYd3aaHgXtQE5$pfR91D+TTwESide/q9zr1+h1dPLtVsbgmlFUx1HQbIE=', NULL, 0, 'seller_mingdai', '', '', 'xiuyingxu@li.cn', 0, 1, '2026-04-07 12:35:18.527141', '18894621113', '', '', '', 0, 0.00, 1, '2026-04-07 12:35:18.527269', '2026-04-09 11:33:57.284988');
INSERT INTO `users_user` VALUES (15, 'pbkdf2_sha256$1200000$yb8ztGhI2AXpvNoYLM4pJD$qvJlPdgUZv0XaUBUQGGoamKuAxveqwT9gCUKmVMmxGc=', NULL, 0, 'seller_ylai', '', '', 'fanglin@tang.cn', 0, 1, '2026-04-07 12:35:18.969153', '18244830624', '', '', '', 0, 0.00, 1, '2026-04-07 12:35:18.969293', '2026-04-09 11:33:56.870279');
INSERT INTO `users_user` VALUES (16, 'pbkdf2_sha256$1200000$1vhEIXlWu7nGiSp5uxtfXU$XzCMrAA2dUxlviJTqgZMV+J3QnRHD0eA8HsnV8DFb9U=', NULL, 0, 'seller_jie22', '', '', 'tao29@fi.cn', 0, 1, '2026-04-07 12:35:19.399832', '13179432577', '', '', '', 0, 0.00, 1, '2026-04-07 12:35:19.399972', '2026-04-09 11:33:56.465119');
INSERT INTO `users_user` VALUES (17, 'pbkdf2_sha256$1200000$xq8wfNECcwIU76R4bEVEgP$AlJMm/wz5kLfewyKcxqTCu0lE7hmnv7UZD7aMjLfoPA=', NULL, 0, 'testuser001', '', '', '', 0, 1, '2026-04-08 20:17:58.583833', '13800138001', '', '', '', 0, 0.00, 0, '2026-04-08 20:17:59.673045', '2026-04-09 11:33:56.056774');
INSERT INTO `users_user` VALUES (18, 'pbkdf2_sha256$1200000$UPKk7E8IOKk2702DtyPgA5$MkIkSvcQ+t0QSD/oEfeHr52t+LANzPXV1/bteKfZCa0=', NULL, 0, 'test_seller', '', '', 'test@example.com', 0, 1, '2026-04-10 22:07:43.022603', '', '', '', '', 0, 0.00, 0, '2026-04-10 22:07:43.022878', '2026-04-10 22:07:43.433675');

-- ----------------------------
-- Table structure for users_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `users_user_groups`;
CREATE TABLE `users_user_groups`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_user_groups_user_id_group_id_b88eab82_uniq`(`user_id`, `group_id`) USING BTREE,
  INDEX `users_user_groups_user_id_5f6f5a90`(`user_id`) USING BTREE,
  INDEX `users_user_groups_group_id_9afc8d0e`(`group_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of users_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for users_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `users_user_user_permissions`;
CREATE TABLE `users_user_user_permissions`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_user_user_permissions_user_id_permission_id_43338c45_uniq`(`user_id`, `permission_id`) USING BTREE,
  INDEX `users_user_user_permissions_user_id_20aca447`(`user_id`) USING BTREE,
  INDEX `users_user_user_permissions_permission_id_0b93982e`(`permission_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of users_user_user_permissions
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
