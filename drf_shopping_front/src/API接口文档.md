# DRF Shopping 电商系统 API 接口文档

> **版本**: v1.0  
> **基础URL**: `http://localhost:8000`  
> **Swagger UI**: `http://localhost:8000/api/docs/`  
> **ReDoc**: `http://localhost:8000/api/redoc/`  
> **Schema JSON**: `http://localhost:8000/api/schema/`  
> **最后更新**: 2024-01-01

---

## 📋 快速导航

### 🔐 认证相关
- [用户登录](#post-userslogin-) - `POST /users/login/`
- [用户注册](#post-usersregister-) - `POST /users/register/`

### 👤 用户管理 (Users)
- [获取用户信息](#get-usersusersid-) - `GET /users/users/{id}/`
- [更新用户信息](#put-patch-usersusersid-) - `PUT/PATCH /users/users/{id}/`
- [申请成为卖家](#post-usersseller-profiles-) - `POST /users/seller-profiles/`
- [查看我的卖家档案](#get-usersseller-profiles-) - `GET /users/seller-profiles/`
- [创建收货地址](#post-usersaddresses-) - `POST /users/addresses/`
- [获取地址列表](#get-usersaddresses-) - `GET /users/addresses/`
- [更新地址](#put-patch-usersaddressesid-) - `PUT/PATCH /users/addresses/{id}/`
- [删除地址](#delete-usersaddressesid-) - `DELETE /users/addresses/{id}/`

### 🛍️ 商品分类与品牌 (Categories & Brands)
- [获取分类列表](#get-productscategories-) - `GET /products/categories/`
- [获取品牌列表](#get-productsbrands-) - `GET /products/brands/`

### 📦 公共商品浏览 (Public Products)
- [商品列表](#get-productspublic-products-) - `GET /products/public-products/`
- [商品详情](#get-productspublic-productsid-) - `GET /products/public-products/{id}/`

### 🏪 卖家商品管理 (Seller Products)
- [发布商品](#post-productsproducts-) - `POST /products/products/`
- [查看我的商品](#get-productsproducts-) - `GET /products/products/`
- [更新商品](#put-patch-productsproductsid-) - `PUT/PATCH /products/products/{id}/`
- [删除商品](#delete-productsproductsid-) - `DELETE /products/products/{id}/`

### 🛒 购物车 (Cart)
- [添加到购物车](#post-productscarts-) - `POST /products/carts/`
- [查看购物车](#get-productscarts-) - `GET /products/carts/`
- [更新购物车商品](#put-patch-productscartsid-) - `PUT/PATCH /products/carts/{id}/`
- [删除购物车商品](#delete-productscartsid-) - `DELETE /products/carts/{id}/`

### ❤️ 收藏夹 (Favorites)
- [收藏/取消收藏](#post-productsfavorites-) - `POST /products/favorites/`
- [查看我的收藏](#get-productsfavorites-) - `GET /products/favorites/`
- [删除收藏](#delete-productsfavoritesid-) - `DELETE /products/favorites/{id}/`
- [收藏商品加入购物车](#post-productsfavoritefavorite_idadd-to-cart-) - `POST /products/favorite/{favorite_id}/add-to-cart/`
- [批量收藏加入购物车](#post-productsfavoritesadd-all-to-cart-) - `POST /products/favorites/add-all-to-cart/`

### 🎫 优惠券中心 (Coupons)
- [查看可领取优惠券](#get-othersapicoupons-) - `GET /others/api/coupons/`
- [领取优惠券](#post-othersapiuser-coupons-) - `POST /others/api/user-coupons/`
- [查看我的优惠券](#get-othersapiuser-coupons-) - `GET /others/api/user-coupons/`

### 📋 订单管理 (Orders)
- [提交订单](#post-othersapiorders-) - `POST /others/api/orders/`
- [查看我的订单](#get-othersapiorders-) - `GET /others/api/orders/`
- [订单详情](#get-othersapiordersid-) - `GET /others/api/orders/{id}/`
- [确认收货](#post-othersapiordersidconfirm-receipt-) - `POST /others/api/orders/{id}/confirm-receipt/`
- [取消订单](#post-othersapiordersidcancel-) - `POST /others/api/orders/{id}/cancel/`

---

## 基础说明

### 响应格式

**成功响应（列表）：**
```json
{
  "count": 100,
  "next": "http://localhost:8000/api?page=2",
  "previous": null,
  "results": [...]
}
```

**成功响应（单个对象）：**
```json
{
  "id": 1,
  "name": "示例数据",
  ...
}
```

**错误响应：**
```json
{
  "detail": "错误描述信息",
  "field_name": ["具体字段错误"]
}
```

### 分页参数

所有列表接口支持分页：

| 参数 | 类型 | 默认值 | 最大值 | 说明 |
|------|------|--------|--------|------|
| page | integer | 1 | - | 页码（从1开始） |
| size | integer | 10 | 100 | 每页数量 |

### HTTP状态码

| 状态码 | 说明 |
|--------|------|
| 200 | 请求成功 |
| 201 | 创建成功 |
| 400 | 请求参数错误 |
| 401 | 未认证或Token无效 |
| 403 | 无权限访问 |
| 404 | 资源不存在 |
| 500 | 服务器内部错误 |

---

## 认证机制

### Token认证

大多数接口需要在请求头中携带Token：

```
Authorization: Token your_token_here
```

### 获取Token

#### 1. 用户登录

**接口：** `POST /users/login/`

**权限：** 无需认证

**请求体：**
```json
{
  "username": "testuser",
  "password": "your_password"
}
```

**响应：**
```json
{
  "token": "a1b2c3d4e5f6g7h8i9j0",
  "user_id": 1,
  "username": "testuser",
  "email": "test@example.com"
}
```

#### 2. 用户注册

**接口：** `POST /users/register/`

**权限：** 无需认证

**请求体：**
```json
{
  "username": "newuser",
  "email": "newuser@example.com",
  "password": "secure_password",
  "phone_number": "13800138000"
}
```

**响应：**
```json
{
  "token": "x1y2z3a4b5c6d7e8f9g0",
  "user_id": 2,
  "username": "newuser",
  "message": "注册成功"
}
```

---

## 👤 用户管理 (Users)

**Base Path:** `/users/`

---

### GET `/users/users/{id}/` - 获取用户信息

**Tags:** 用户管理  
**权限:** 需认证（普通用户只能查看自己，管理员可查看所有）

#### 路径参数

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | integer | ✅ | 用户 ID |

#### 响应 (200 OK)

```json
{
  "id": 1,
  "username": "testuser",
  "email": "test@example.com",
  "phone_number": "13800138000",
  "first_name": "",
  "last_name": "",
  "is_staff": false,
  "date_joined": "2024-01-01T00:00:00"
}
```

---

### PUT/PATCH `/users/users/{id}/` - 更新用户信息

**Tags:** 用户管理  
**权限:** 需认证（只能修改自己的信息）

#### 路径参数

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | integer | ✅ | 用户 ID |

#### 请求体 (Request Body)

```json
{
  "email": "newemail@example.com",
  "first_name": "张",
  "last_name": "三"
}
```

---

### POST `/users/seller-profiles/` - 申请成为卖家

**Tags:** 用户管理  
**权限:** 需认证

#### 请求体 (Request Body)

```json
{
  "shop_name": "我的店铺",
  "shop_description": "店铺描述",
  "contact_phone": "13800138000",
  "contact_email": "shop@example.com"
}
```

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| shop_name | string | ✅ | 店铺名称 |
| shop_description | string | ❌ | 店铺描述 |
| contact_phone | string | ✅ | 联系电话 |
| contact_email | string | ❌ | 联系邮箱 |

#### 响应 (201 Created)

```json
{
  "id": 1,
  "user": 1,
  "shop_name": "我的店铺",
  "shop_description": "店铺描述",
  "contact_phone": "13800138000",
  "audit_status": 0,
  "seller_level": 0,
  "created_time": "2024-01-01T00:00:00"
}
```

**数据字典:**

- **审核状态 (audit_status):**
  - `0`: 待审核
  - `1`: 审核通过
  - `2`: 审核失败

- **卖家等级 (seller_level):**
  - `0`: 普通卖家
  - `1`: 优质卖家
  - `2`: 金牌卖家
  - `3`: 品牌卖家

---

### GET `/users/seller-profiles/` - 查看我的卖家档案

**Tags:** 用户管理  
**权限:** 需认证  
**说明:** 只返回当前用户的卖家档案

---

### PUT/PATCH `/users/seller-profiles/{id}/` - 更新卖家档案

**Tags:** 用户管理  
**权限:** 需认证（只能修改自己的档案）

---

### POST `/users/addresses/` - 创建收货地址

**Tags:** 用户管理  
**权限:** 需认证

#### 请求体 (Request Body)

```json
{
  "receiver_name": "张三",
  "phone": "13800138000",
  "province": "广东省",
  "city": "深圳市",
  "district": "南山区",
  "detail_address": "科技园南路xxx号",
  "is_default": true
}
```

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| receiver_name | string | ✅ | 收件人姓名 |
| phone | string | ✅ | 联系电话 |
| province | string | ✅ | 省份 |
| city | string | ✅ | 城市 |
| district | string | ✅ | 区县 |
| detail_address | string | ✅ | 详细地址 |
| is_default | boolean | ❌ | 是否默认地址(默认false) |

#### 响应 (201 Created)

```json
{
  "id": 1,
  "user": 1,
  "receiver_name": "张三",
  "phone": "13800138000",
  "province": "广东省",
  "city": "深圳市",
  "district": "南山区",
  "detail_address": "科技园南路xxx号",
  "full_address": "广东省深圳市南山区科技园南路xxx号",
  "is_default": true
}
```

**注意:** 如果设置 `is_default=true`，系统会自动将该用户的其他地址设为非默认

---

### GET `/users/addresses/` - 获取地址列表

**Tags:** 用户管理  
**权限:** 需认证

#### 响应 (200 OK)

```json
[
  {
    "id": 1,
    "receiver_name": "张三",
    "phone": "13800138000",
    "province": "广东省",
    "city": "深圳市",
    "district": "南山区",
    "detail_address": "科技园南路xxx号",
    "full_address": "广东省深圳市南山区科技园南路xxx号",
    "is_default": true
  },
  {
    "id": 2,
    "receiver_name": "李四",
    "phone": "13900139000",
    "province": "北京市",
    "city": "北京市",
    "district": "朝阳区",
    "detail_address": "建国路xxx号",
    "full_address": "北京市北京市朝阳区建国路xxx号",
    "is_default": false
  }
]
```

---

### PUT/PATCH `/users/addresses/{id}/` - 更新地址

**Tags:** 用户管理  
**权限:** 需认证（只能修改自己的地址）

---

### DELETE `/users/addresses/{id}/` - 删除地址

**Tags:** 用户管理  
**权限:** 需认证（只能删除自己的地址）

---

## 商品模块

**基础路径：** `/products/`

### 1. 公共商品浏览（买家端）

#### 1.1 商品列表

**接口：** `GET /products/public-products/`

**权限：** 无需认证

**查询参数：**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| page | integer | 否 | 页码，默认1 |
| size | integer | 否 | 每页数量，默认10，最大100 |
| search | string | 否 | 搜索关键词（名称、描述、标签） |
| category | integer | 否 | 分类ID筛选 |
| brand | integer | 否 | 品牌ID筛选 |
| min_price | decimal | 否 | 最低价格 |
| max_price | decimal | 否 | 最高价格 |
| ordering | string | 否 | 排序字段 |

**排序选项：**
- `price`: 价格升序
- `-price`: 价格降序
- `sales`: 销量升序
- `-sales`: 销量降序（推荐）
- `created_time`: 时间升序
- `-created_time`: 时间降序（默认）

**请求示例：**
```
GET /products/public-products/?page=1&size=10&search=手机&min_price=1000&max_price=5000&ordering=-sales
```

**响应：**
```json
{
  "count": 50,
  "next": "http://localhost:8000/products/public-products/?page=2",
  "previous": null,
  "results": [
    {
      "id": 1,
      "name": "iPhone 15 Pro",
      "description": "苹果最新旗舰手机",
      "price": 7999.00,
      "discount_price": null,
      "final_price": 7999.00,
      "stock": 100,
      "sales": 500,
      "status": 1,
      "is_hot": true,
      "is_new": false,
      "is_recommend": true,
      "tags": "新品,热销,旗舰",
      "category": {
        "id": 1,
        "name": "手机数码"
      },
      "brand": {
        "id": 1,
        "name": "Apple"
      },
      "images": [
        {
          "id": 1,
          "image": "http://localhost:8000/media/products/iphone15.jpg",
          "is_primary": true
        }
      ],
      "seller": {
        "id": 1,
        "shop_name": "苹果官方旗舰店"
      },
      "created_time": "2024-01-01T00:00:00",
      "updated_time": "2024-01-01T00:00:00"
    }
  ]
}
```

**商品状态说明：**
- `0`: 下架
- `1`: 上架
- `2`: 售罄

#### 1.2 商品详情

**接口：** `GET /products/public-products/{id}/`

**权限：** 无需认证

**响应：** 同商品列表中的单个商品对象

### 2. 商品分类

#### 2.1 获取分类列表

**接口：** `GET /products/categories/`

**权限：** 无需认证

**响应：**
```json
[
  {
    "id": 1,
    "name": "手机数码",
    "parent": null,
    "icon": "http://localhost:8000/media/category_icons/phone.png",
    "description": "手机、平板等数码产品",
    "sort_order": 1,
    "is_active": true
  },
  {
    "id": 2,
    "name": "智能手机",
    "parent": 1,
    "icon": null,
    "description": "",
    "sort_order": 1,
    "is_active": true
  }
]
```

#### 2.2 创建分类（管理员）

**接口：** `POST /products/categories/`

**权限：** 仅管理员

**请求体：**
```json
{
  "name": "电脑办公",
  "parent": null,
  "description": "笔记本电脑、台式机",
  "sort_order": 2
}
```

#### 2.3 更新分类（管理员）

**接口：** `PUT /products/categories/{id}/` 或 `PATCH /products/categories/{id}/`

**权限：** 仅管理员

#### 2.4 删除分类（管理员）

**接口：** `DELETE /products/categories/{id}/`

**权限：** 仅管理员

### 3. 品牌管理

#### 3.1 获取品牌列表

**接口：** `GET /products/brands/`

**权限：** 无需认证

**响应：**
```json
[
  {
    "id": 1,
    "name": "Apple",
    "logo": "http://localhost:8000/media/brands/apple.png",
    "description": "苹果公司",
    "website": "https://www.apple.com",
    "is_active": true
  }
]
```

#### 3.2 创建品牌（管理员）

**接口：** `POST /products/brands/`

**权限：** 仅管理员

### 4. 卖家商品管理

#### 4.1 发布商品

**接口：** `POST /products/products/`

**权限：** 需认证且为卖家（IsActiveSeller）

**请求体：**
```json
{
  "name": "新款T恤",
  "description": "纯棉舒适T恤，夏季必备",
  "price": 99.00,
  "discount_price": 79.00,
  "category": 1,
  "brand": 2,
  "stock": 500,
  "warning_stock": 10,
  "status": 1,
  "is_hot": false,
  "is_new": true,
  "is_recommend": false,
  "tags": "夏季,新款,纯棉"
}
```

**响应：**
```json
{
  "id": 10,
  "name": "新款T恤",
  "description": "纯棉舒适T恤，夏季必备",
  "price": 99.00,
  "discount_price": 79.00,
  "final_price": 79.00,
  "stock": 500,
  "sales": 0,
  "status": 1,
  "category": {...},
  "brand": {...},
  "seller": {...},
  "created_time": "2024-01-01T00:00:00"
}
```

**注意：** 
- `final_price` 是计算属性，优先使用 `discount_price`
- 商品图片需要通过单独的接口上传

#### 4.2 查看我的商品

**接口：** `GET /products/products/`

**权限：** 需认证且为卖家

**说明：** 只返回当前卖家发布的商品

#### 4.3 更新商品

**接口：** `PUT /products/products/{id}/` 或 `PATCH /products/products/{id}/`

**权限：** 需认证且为卖家（只能修改自己的商品）

#### 4.4 删除商品

**接口：** `DELETE /products/products/{id}/`

**权限：** 需认证且为卖家（只能删除自己的商品）

### 5. 购物车

#### 5.1 添加到购物车

**接口：** `POST /products/carts/`

**权限：** 需认证

**请求体：**
```json
{
  "product": 1,
  "quantity": 2
}
```

**响应：**
```json
{
  "id": 1,
  "user": 1,
  "product": {
    "id": 1,
    "name": "iPhone 15 Pro",
    "price": 7999.00,
    "final_price": 7999.00,
    "image": "http://localhost:8000/media/products/iphone15.jpg"
  },
  "quantity": 2,
  "selected": true,
  "subtotal": 15998.00
}
```

**特殊逻辑：** 如果商品已在购物车中，会自动累加数量而不是创建新记录

#### 5.2 查看购物车

**接口：** `GET /products/carts/`

**权限：** 需认证

**响应：**
```json
[
  {
    "id": 1,
    "product": {...},
    "quantity": 2,
    "selected": true,
    "subtotal": 15998.00
  },
  {
    "id": 2,
    "product": {...},
    "quantity": 1,
    "selected": false,
    "subtotal": 99.00
  }
]
```

#### 5.3 更新购物车商品

**接口：** `PUT /products/carts/{id}/` 或 `PATCH /products/carts/{id}/`

**权限：** 需认证

**请求体：**
```json
{
  "quantity": 3,
  "selected": true
}
```

#### 5.4 删除购物车商品

**接口：** `DELETE /products/carts/{id}/`

**权限：** 需认证

### 6. 收藏夹

#### 6.1 收藏/取消收藏（Toggle机制）

**接口：** `POST /products/favorites/`

**权限：** 需认证

**请求体：**
```json
{
  "product": 1
}
```

**响应（首次收藏）：**
```json
{
  "id": 1,
  "user": 1,
  "product": {
    "id": 1,
    "name": "iPhone 15 Pro",
    "price": 7999.00,
    "image": "..."
  },
  "created_time": "2024-01-01T00:00:00",
  "detail": "收藏成功",
  "is_favorited": true
}
```

**响应（取消收藏）：**
```json
{
  "detail": "已取消收藏",
  "is_favorited": false
}
```

**特殊逻辑：** 如果已收藏，再次调用会取消收藏（Toggle机制）

#### 6.2 查看我的收藏

**接口：** `GET /products/favorites/`

**权限：** 需认证

**响应：**
```json
[
  {
    "id": 1,
    "product": {
      "id": 1,
      "name": "iPhone 15 Pro",
      "price": 7999.00,
      "image": "..."
    },
    "created_time": "2024-01-01T00:00:00"
  }
]
```

#### 6.3 删除收藏

**接口：** `DELETE /products/favorites/{id}/`

**权限：** 需认证

#### 6.4 单个收藏商品加入购物车

**接口：** `POST /products/favorite/{favorite_id}/add-to-cart/`

**权限：** 需认证

**响应：**
```json
{
  "message": "已成功添加到购物车",
  "product_name": "iPhone 15 Pro",
  "quantity": 1
}
```

**错误情况：**
- 商品已下架
- 商品已售罄

#### 6.5 一键将所有收藏商品加入购物车

**接口：** `POST /products/favorites/add-all-to-cart/`

**权限：** 需认证

**响应：**
```json
{
  "message": "成功添加 5 件商品到购物车",
  "added_count": 5,
  "failed_items": [
    {
      "product_name": "下架商品",
      "reason": "已下架"
    }
  ],
  "total_favorites": 6
}
```

---

## 订单与营销模块

**基础路径：** `/others/api/`

### 1. 优惠券中心

#### 1.1 查看可领取的优惠券

**接口：** `GET /others/api/coupons/`

**权限：** 无需认证

**响应：**
```json
[
  {
    "id": 1,
    "name": "新用户专享券",
    "coupon_type": 0,
    "value": 50.00,
    "min_purchase": 100.00,
    "total_count": 1000,
    "per_user_limit": 1,
    "start_time": "2024-01-01T00:00:00",
    "end_time": "2024-12-31T23:59:59",
    "is_active": true,
    "remaining_count": 856
  }
]
```

**优惠券类型：**
- `0`: 满减券
- `1`: 折扣券
- `2`: 无门槛券

#### 1.2 创建优惠券（管理员）

**接口：** `POST /others/api/coupons/`

**权限：** 仅管理员

### 2. 我的优惠券

#### 2.1 领取优惠券

**接口：** `POST /others/api/user-coupons/`

**权限：** 需认证

**请求体：**
```json
{
  "coupon": 1
}
```

**响应：**
```json
{
  "id": 1,
  "user": 1,
  "coupon": {
    "id": 1,
    "name": "新用户专享券",
    "value": 50.00,
    "min_purchase": 100.00
  },
  "status": 0,
  "used_time": null,
  "get_time": "2024-01-01T10:00:00"
}
```

**优惠券状态：**
- `0`: 未使用
- `1`: 已使用
- `2`: 已过期

**拦截规则：**
- 优惠券已停用
- 活动未开始或已结束
- 已达每人限领数量
- 总库存已抢光

#### 2.2 查看我的优惠券

**接口：** `GET /others/api/user-coupons/`

**权限：** 需认证

**响应：**
```json
[
  {
    "id": 1,
    "coupon": {...},
    "status": 0,
    "used_time": null,
    "get_time": "2024-01-01T10:00:00"
  }
]
```

### 3. 订单管理

#### 3.1 提交订单（下单）

**接口：** `POST /others/api/orders/`

**权限：** 需认证

**请求体：**
```json
{
  "address_id": 1,
  "payment_method": 0,
  "coupon": 1,
  "remark": "请尽快发货"
}
```

**参数说明：**
- `address_id`: 收货地址ID（必填）
- `payment_method`: 支付方式（0:支付宝, 1:微信, 2:银行卡, 3:余额支付）
- `coupon`: 用户优惠券ID（可选，UserCoupon的ID）
- `remark`: 订单备注（可选）

**业务逻辑：**
1. 从购物车获取已勾选的商品（`selected=True`）
2. 锁定库存（防止超卖）
3. 计算总金额、优惠金额、运费
4. 生成订单号（格式：年月日时分秒 + 用户ID后4位 + 4位随机数）
5. 扣减库存，增加销量
6. 标记优惠券为已使用
7. 清空购物车中已结算的商品

**运费规则：** 满99元包邮，否则运费10元

**响应：**
```json
{
  "id": 1,
  "order_number": "202401011200000011234",
  "user": 1,
  "total_amount": 7999.00,
  "discount_amount": 50.00,
  "freight": 0.00,
  "pay_amount": 7949.00,
  "payment_method": 0,
  "payment_status": 0,
  "order_status": 0,
  "receiver_name": "张三",
  "receiver_phone": "13800138000",
  "receiver_address": "广东省深圳市南山区xxx",
  "remark": "请尽快发货",
  "items": [
    {
      "id": 1,
      "product_name": "iPhone 15 Pro",
      "product_price": 7999.00,
      "quantity": 1,
      "subtotal": 7999.00,
      "product_image": "...",
      "brand_name": "Apple",
      "category_name": "手机数码",
      "seller_shop_name": "苹果官方旗舰店"
    }
  ],
  "coupon": {...},
  "created_time": "2024-01-01T12:00:00"
}
```

**订单状态：**
- `0`: 待支付
- `1`: 待发货
- `2`: 待收货
- `3`: 已完成
- `4`: 已取消
- `5`: 售后中

**支付状态：**
- `0`: 未支付
- `1`: 已支付
- `2`: 支付失败
- `3`: 退款中
- `4`: 已退款

**注意事项：**
- 使用了数据库事务和悲观锁（`select_for_update`），防止并发超卖
- 订单项包含商品快照信息，即使商品信息后续修改，订单中的信息也不会变

#### 3.2 查看我的订单

**接口：** `GET /others/api/orders/`

**权限：** 需认证

**查询参数：**
- `page`: 页码
- `size`: 每页数量
- `order_status`: 订单状态筛选（可选）

**响应：**
```json
{
  "count": 10,
  "next": "...",
  "previous": null,
  "results": [
    {
      "id": 1,
      "order_number": "202401011200000011234",
      "order_status": 1,
      "payment_status": 1,
      "pay_amount": 7949.00,
      "items": [...],
      "created_time": "2024-01-01T12:00:00"
    }
  ]
}
```

#### 3.3 订单详情

**接口：** `GET /others/api/orders/{id}/`

**权限：** 需认证（只能查看自己的订单）

#### 3.4 模拟支付

**接口：** `POST /others/api/orders/{id}/pay/`

**权限：** 需认证

**说明：** 开发环境使用的模拟支付接口，生产环境需要对接真实支付网关

**响应：**
```json
{
  "detail": "支付成功",
  "order": {
    "id": 1,
    "order_status": 1,
    "payment_status": 1,
    "paid_time": "2024-01-01T12:05:00",
    ...
  }
}
```

#### 3.5 取消订单

**接口：** `POST /others/api/orders/{id}/cancel/`

**权限：** 需认证

**说明：** 只能取消"待支付(0)"状态的订单

**业务逻辑：**
1. 恢复商品库存
2. 减少商品销量
3. 归还优惠券（如果使用了）
4. 将订单状态改为"已取消(4)"

**响应：**
```json
{
  "detail": "订单已取消",
  "order": {
    "id": 1,
    "order_status": 4,
    ...
  }
}
```

#### 3.6 确认收货

**接口：** `POST /others/api/orders/{id}/confirm_receipt/`

**权限：** 需认证

**说明：** 只能确认"待收货(2)"状态的订单

**业务逻辑：**
1. 将订单状态改为"已完成(3)"
2. 记录签收时间（`delivered_time`）

**响应：**
```json
{
  "id": 1,
  "order_status": 3,
  "delivered_time": "2024-01-05T10:00:00",
  ...
}
```

### 4. 订单项（订单商品快照）

#### 4.1 查看订单项列表

**接口：** `GET /others/api/order-items/`

**权限：** 需认证

**说明：** 只读接口，查看订单中的商品明细快照

**响应：**
```json
[
  {
    "id": 1,
    "order": 1,
    "product_name": "iPhone 15 Pro",
    "product_price": 7999.00,
    "quantity": 1,
    "subtotal": 7999.00,
    "product_image": "...",
    "brand_name": "Apple",
    "category_name": "手机数码",
    "seller_shop_name": "苹果官方旗舰店"
  }
]
```

### 5. 评论系统

#### 5.1 发表评论

**接口：** `POST /others/api/comments/`

**权限：** 需认证

**请求体：**
```json
{
  "product": 1,
  "order_item": 1,
  "rating": 5,
  "content": "非常好用，物流很快！",
  "images": [],
  "is_anonymous": false,
  "parent": null
}
```

**参数说明：**
- `product`: 商品ID（必填）
- `order_item`: 订单项ID（必填，证明购买过该商品）
- `rating`: 评分 1-5（必填）
- `content`: 评论内容（必填）
- `images`: 评论图片URL数组（可选）
- `is_anonymous`: 是否匿名（可选，默认false）
- `parent`: 父评论ID（回复时用，顶级评论为null）

**响应：**
```json
{
  "id": 1,
  "user": {
    "id": 1,
    "username": "testuser"
  },
  "product": {...},
  "order_item": 1,
  "rating": 5,
  "content": "非常好用，物流很快！",
  "images": [],
  "is_visible": true,
  "is_anonymous": false,
  "like_count": 0,
  "parent": null,
  "replies": [],
  "create_time": "2024-01-10T10:00:00"
}
```

#### 5.2 查看评论列表

**接口：** `GET /others/api/comments/`

**权限：** 无需认证（游客可读）

**查询参数：**
- `product`: 商品ID（筛选某商品的评论）
- `page`: 页码
- `size`: 每页数量

**请求示例：**
```
GET /others/api/comments/?product=1&page=1&size=10
```

**响应：**
```json
{
  "count": 100,
  "next": "...",
  "previous": null,
  "results": [
    {
      "id": 1,
      "user": {
        "id": 1,
        "username": "testuser"
      },
      "rating": 5,
      "content": "非常好用",
      "is_visible": true,
      "like_count": 10,
      "create_time": "2024-01-10T10:00:00",
      "replies": [
        {
          "id": 2,
          "user": {"username": "商家"},
          "content": "感谢支持！",
          "create_time": "2024-01-10T11:00:00"
        }
      ]
    }
  ]
}
```

**说明：** 只显示审核通过（`is_visible=True`）且是顶层评论（`parent=None`）的数据，子评论通过 `replies` 字段嵌套展示

#### 5.3 更新评论

**接口：** `PUT /others/api/comments/{id}/` 或 `PATCH /others/api/comments/{id}/`

**权限：** 需认证（只能修改自己的评论）

#### 5.4 删除评论

**接口：** `DELETE /others/api/comments/{id}/`

**权限：** 需认证（只能删除自己的评论）

### 6. 售后退款

#### 6.1 申请退款

**接口：** `POST /others/api/refunds/`

**权限：** 需认证

**请求体：**
```json
{
  "order": 1,
  "order_item": 1,
  "refund_type": 0,
  "reason": "商品有质量问题",
  "description": "收到商品后发现屏幕有划痕",
  "images": ["http://..."],
  "refund_amount": 7999.00
}
```

**参数说明：**
- `order`: 订单ID（必填）
- `order_item`: 订单项ID（必填）
- `refund_type`: 售后类型（0:仅退款, 1:退货退款, 2:换货）
- `reason`: 退款原因（必填）
- `description`: 详细描述（可选）
- `images`: 凭证图片URL数组（可选）
- `refund_amount`: 退款金额（必填）

**拦截规则：**
- 不能给别人的订单申请退款
- 申请退款的商品必须属于此订单
- 只有"待发货(1)"、"待收货(2)"、"已完成(3)"状态可退款
- 一个订单项只能申请一次售后（如果之前申请过且未被拒绝）

**响应：**
```json
{
  "id": 1,
  "order": {...},
  "order_item": {...},
  "refund_type": 0,
  "reason": "商品有质量问题",
  "description": "收到商品后发现屏幕有划痕",
  "images": ["http://..."],
  "refund_amount": 7999.00,
  "status": 0,
  "remark": "",
  "created_time": "2024-01-15T10:00:00"
}
```

**退款状态：**
- `0`: 待审核
- `1`: 审核通过
- `2`: 审核拒绝
- `3`: 已退货
- `4`: 已完成

**注意：** 申请成功后，订单状态会自动改为"售后中(5)"

#### 6.2 查看我的退款单

**接口：** `GET /others/api/refunds/`

**权限：** 需认证

**响应：**
```json
[
  {
    "id": 1,
    "order": {...},
    "order_item": {...},
    "refund_type": 0,
    "reason": "商品有质量问题",
    "status": 0,
    "refund_amount": 7999.00,
    "created_time": "2024-01-15T10:00:00"
  }
]
```

#### 6.3 退款单详情

**接口：** `GET /others/api/refunds/{id}/`

**权限：** 需认证

#### 6.4 更新退款单

**接口：** `PUT /others/api/refunds/{id}/` 或 `PATCH /others/api/refunds/{id}/`

**权限：** 需认证

---

## 数据字典

### 用户相关

#### 性别
- `0`: 未知
- `1`: 男
- `2`: 女

### 商品相关

#### 商品状态
- `0`: 下架
- `1`: 上架
- `2`: 售罄

#### 优惠券类型
- `0`: 满减券
- `1`: 折扣券
- `2`: 无门槛券

#### 优惠券状态
- `0`: 未使用
- `1`: 已使用
- `2`: 已过期

### 订单相关

#### 订单状态
- `0`: 待支付
- `1`: 待发货
- `2`: 待收货
- `3`: 已完成
- `4`: 已取消
- `5`: 售后中

#### 支付状态
- `0`: 未支付
- `1`: 已支付
- `2`: 支付失败
- `3`: 退款中
- `4`: 已退款

#### 支付方式
- `0`: 支付宝
- `1`: 微信
- `2`: 银行卡
- `3`: 余额支付

#### 售后类型
- `0`: 仅退款
- `1`: 退货退款
- `2`: 换货

#### 售后状态
- `0`: 待审核
- `1`: 审核通过
- `2`: 审核拒绝
- `3`: 已退货
- `4`: 已完成

### 卖家相关

#### 审核状态
- `0`: 待审核
- `1`: 审核通过
- `2`: 审核失败

#### 卖家等级
- `0`: 普通卖家
- `1`: 优质卖家
- `2`: 金牌卖家
- `3`: 品牌卖家

### 评论相关

#### 评分
- `1`: 1星
- `2`: 2星
- `3`: 3星
- `4`: 4星
- `5`: 5星

---

## 前端集成示例

### JavaScript (Axios)

```javascript
import axios from 'axios'

// 创建axios实例
const api = axios.create({
  baseURL: 'http://localhost:8000',
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json'
  }
})

// 请求拦截器：自动携带Token
api.interceptors.request.use(config => {
  const token = localStorage.getItem('token')
  if (token) {
    config.headers.Authorization = `Token ${token}`
  }
  return config
})

// 响应拦截器：统一错误处理
api.interceptors.response.use(
  response => response.data,
  error => {
    if (error.response) {
      switch (error.response.status) {
        case 401:
          // Token失效，跳转登录
          localStorage.removeItem('token')
          window.location.href = '/login'
          break
        case 403:
          alert('无权限访问')
          break
        case 404:
          alert('资源不存在')
          break
        default:
          alert(error.response.data.detail || '请求失败')
      }
    }
    return Promise.reject(error)
  }
)

export default api
```

### Vue.js 完整示例

```vue
<template>
  <div class="product-list">
    <!-- 商品列表 -->
    <div v-for="product in products" :key="product.id" class="product-item">
      <img :src="product.images[0]?.image" :alt="product.name" />
      <h3>{{ product.name }}</h3>
      <p class="price">¥{{ product.final_price }}</p>
      <p class="sales">销量: {{ product.sales }}</p>
      <button @click="addToCart(product.id)">加入购物车</button>
      <button @click="toggleFavorite(product.id)">
        {{ isFavorited(product.id) ? '取消收藏' : '收藏' }}
      </button>
    </div>
    
    <!-- 分页 -->
    <div class="pagination">
      <button @click="prevPage" :disabled="!pagination.previous">上一页</button>
      <span>第 {{ pagination.page }} 页</span>
      <button @click="nextPage" :disabled="!pagination.next">下一页</button>
    </div>
  </div>
</template>

<script>
import api from '@/utils/api'

export default {
  data() {
    return {
      products: [],
      favorites: new Set(),
      pagination: {
        count: 0,
        next: null,
        previous: null,
        page: 1
      }
    }
  },
  
  async created() {
    await this.loadProducts()
    await this.loadFavorites()
  },
  
  methods: {
    // 加载商品列表
    async loadProducts(page = 1) {
      try {
        const res = await api.get('/products/public-products/', {
          params: {
            page,
            size: 10,
            ordering: '-sales'
          }
        })
        this.products = res.results
        this.pagination = {
          count: res.count,
          next: res.next,
          previous: res.previous,
          page
        }
      } catch (error) {
        console.error('加载商品失败:', error)
      }
    },
    
    // 加载收藏列表
    async loadFavorites() {
      try {
        const res = await api.get('/products/favorites/')
        this.favorites = new Set(res.map(item => item.product.id))
      } catch (error) {
        console.error('加载收藏失败:', error)
      }
    },
    
    // 加入购物车
    async addToCart(productId) {
      try {
        await api.post('/products/carts/', {
          product: productId,
          quantity: 1
        })
        this.$message.success('已添加到购物车')
      } catch (error) {
        this.$message.error('添加失败')
      }
    },
    
    // 收藏/取消收藏
    async toggleFavorite(productId) {
      try {
        await api.post('/products/favorites/', {
          product: productId
        })
        
        if (this.favorites.has(productId)) {
          this.favorites.delete(productId)
          this.$message.success('已取消收藏')
        } else {
          this.favorites.add(productId)
          this.$message.success('收藏成功')
        }
      } catch (error) {
        this.$message.error('操作失败')
      }
    },
    
    // 判断是否已收藏
    isFavorited(productId) {
      return this.favorites.has(productId)
    },
    
    // 分页
    prevPage() {
      if (this.pagination.previous) {
        this.loadProducts(this.pagination.page - 1)
      }
    },
    
    nextPage() {
      if (this.pagination.next) {
        this.loadProducts(this.pagination.page + 1)
      }
    }
  }
}
</script>

<style scoped>
.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 20px;
  padding: 20px;
}

.product-item {
  border: 1px solid #ddd;
  border-radius: 8px;
  padding: 15px;
  text-align: center;
}

.product-item img {
  width: 100%;
  height: 200px;
  object-fit: cover;
  border-radius: 4px;
}

.price {
  color: #ff6600;
  font-size: 18px;
  font-weight: bold;
}

.sales {
  color: #999;
  font-size: 14px;
}

button {
  margin: 5px;
  padding: 8px 16px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.pagination {
  text-align: center;
  padding: 20px;
}
</style>
```

### React 示例

```jsx
import React, { useState, useEffect } from 'react';
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:8000'
});

// 添加Token
api.interceptors.request.use(config => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Token ${token}`;
  }
  return config;
});

function ProductList() {
  const [products, setProducts] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadProducts();
  }, []);

  const loadProducts = async () => {
    try {
      const res = await api.get('/products/public-products/', {
        params: { page: 1, size: 10 }
      });
      setProducts(res.data.results);
    } catch (error) {
      console.error('加载失败:', error);
    } finally {
      setLoading(false);
    }
  };

  const addToCart = async (productId) => {
    try {
      await api.post('/products/carts/', {
        product: productId,
        quantity: 1
      });
      alert('已添加到购物车');
    } catch (error) {
      alert('添加失败');
    }
  };

  if (loading) return <div>加载中...</div>;

  return (
    <div className="product-list">
      {products.map(product => (
        <div key={product.id} className="product-item">
          <img src={product.images[0]?.image} alt={product.name} />
          <h3>{product.name}</h3>
          <p>¥{product.final_price}</p>
          <button onClick={() => addToCart(product.id)}>
            加入购物车
          </button>
        </div>
      ))}
    </div>
  );
}

export default ProductList;
```

---

## 注意事项

### 1. 认证与安全
- 所有需要认证的接口，必须在请求头中携带 Token
- Token 建议存储在 `localStorage` 或 `sessionStorage` 中
- 退出登录时记得清除 Token

### 2. 数据隔离
- 用户只能操作自己的数据（地址、订单、购物车、收藏等）
- 卖家只能管理自己的商品
- 尝试访问他人数据会返回 403 或 404

### 3. 权限控制
- 商品管理接口需要卖家身份（`audit_status=1`）
- 分类、品牌管理等需要管理员身份（`is_staff=True`）
- 公共商品浏览、评论查看无需认证

### 4. 图片上传
- 商品图片、头像等通过 multipart/form-data 上传
- 图片URL前缀为 `http://localhost:8000/media/`
- 确保后端 `MEDIA_URL` 和 `MEDIA_ROOT` 配置正确

### 5. 并发控制
- 下单时使用了数据库事务和悲观锁，防止超卖
- 前端不需要处理并发问题，后端已保证数据一致性

### 6. 跨域配置
- 后端已配置 `CORS_ORIGIN_ALLOW_ALL = True`
- 前端可以在任何端口运行，都能访问后端API

### 7. 错误处理
- 建议在请求拦截器中统一处理 401（Token失效）
- 表单验证错误会在响应的 `errors` 字段中返回
- 业务逻辑错误会在 `detail` 字段中返回

### 8. 性能优化
- 列表接口都支持分页，避免一次性加载大量数据
- 可以使用 `ordering` 参数进行服务端排序
- 使用 `search` 和筛选参数减少数据传输量

---

## 常见问题

### Q1: Token 过期怎么办？
A: 当前使用的是 Django Rest Framework 的 TokenAuthentication，Token 不会自动过期。如需实现过期机制，可以考虑使用 JWT（SimpleJWT）。

### Q2: 如何上传图片？
A: 使用 FormData 方式上传：
```javascript
const formData = new FormData();
formData.append('image', file);
await api.post('/products/products/', formData, {
  headers: { 'Content-Type': 'multipart/form-data' }
});
```

### Q3: 如何实现实时库存更新？
A: 当前是下单时扣减库存。如需实时显示库存变化，可以：
- 前端定时轮询商品详情接口
- 或使用 WebSocket 实现推送

### Q4: 订单超时未支付如何处理？
A: 当前没有自动取消订单的机制。可以：
- 使用 Celery 定时任务检查超时订单
- 或在订单创建时设置过期时间，前端倒计时提示

---

## 更新日志

### v1.0 (2024-01-01)
- ✅ 用户注册、登录、信息管理
- ✅ 卖家申请、档案管理
- ✅ 收货地址管理
- ✅ 商品分类、品牌管理
- ✅ 商品发布、浏览、搜索、筛选
- ✅ 购物车功能（增删改查）
- ✅ 收藏夹功能（Toggle机制）
- ✅ 优惠券系统（领券、使用）
- ✅ 订单系统（下单、支付、取消、确认收货）
- ✅ 评论系统（发表、查看、回复）
- ✅ 售后退款系统

---

## 联系方式

如有问题，请联系开发团队。
