-- 添加 BLOB 字段到相关表

USE drf_shopping;

-- 1. products_productimage 表 - 添加 image_blob (LONGBLOB)
ALTER TABLE products_productimage 
ADD COLUMN image_blob LONGBLOB NULL AFTER image;

-- 2. products_brand 表 - 添加 logo_blob (MEDIUMBLOB)
ALTER TABLE products_brand 
ADD COLUMN logo_blob MEDIUMBLOB NULL AFTER logo;

-- 3. products_category 表 - 添加 icon_blob (MEDIUMBLOB)
ALTER TABLE products_category 
ADD COLUMN icon_blob MEDIUMBLOB NULL AFTER icon;

-- 4. users_user 表 - 添加 avatar_blob (MEDIUMBLOB)
ALTER TABLE users_user 
ADD COLUMN avatar_blob MEDIUMBLOB NULL AFTER avatar;

-- 5. users_sellerprofile 表 - 添加 BLOB 字段
ALTER TABLE users_sellerprofile 
ADD COLUMN shop_logo_blob LONGBLOB NULL AFTER shop_logo,
ADD COLUMN business_license_blob LONGBLOB NULL AFTER business_license,
ADD COLUMN id_card_front_blob LONGBLOB NULL AFTER id_card_front,
ADD COLUMN id_card_back_blob LONGBLOB NULL AFTER id_card_back;

-- 查看修改后的表结构
DESC products_productimage;
DESC products_brand;
DESC products_category;
DESC users_user;
DESC users_sellerprofile;

SELECT 'BLOB 字段添加成功！' AS message;
