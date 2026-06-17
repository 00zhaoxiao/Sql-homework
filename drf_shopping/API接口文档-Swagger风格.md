# DRF Shopping API 接口文档 (Swagger UI 风格)

> **版本**: v1.0  
> **Base URL**: `http://localhost:8000`  
> **Swagger UI**: http://localhost:8000/api/docs/  
> **ReDoc**: http://localhost:8000/api/redoc/  
> **Schema**: http://localhost:8000/api/schema/  
> **最后更新**: 2024-01-01

---

## 📑 目录

- [基础配置](#-基础配置)
- [认证相关](#-认证相关)
  - [POST /users/login/](#post-userslogin---用户登录)
  - [POST /users/register/](#post-usersregister---用户注册)
- [用户管理](#-用户管理-users)
  - [GET /users/users/{id}/](#get-usersusersid---获取用户信息)
  - [PUT/PATCH /users/users/{id}/](#putpatch-usersusersid---更新用户信息)
  - [POST /users/seller-profiles/](#post-usersseller-profiles---申请成为卖家)
  - [GET /users/seller-profiles/](#get-usersseller-profiles---查看我的卖家档案)
  - [POST /users/addresses/](#post-usersaddresses---创建收货地址)
  - [GET /users/addresses/](#get-usersaddresses---获取地址列表)
- [商品分类与品牌](#-商品分类与品牌-categories--brands)
  - [GET /products/categories/](#get-productscategories---获取分类列表)
  - [GET /products/brands/](#get-productsbrands---获取品牌列表)
- [公共商品浏览](#-公共商品浏览-public-products)
  - [GET /products/public-products/](#get-productspublic-products---商品列表)
  - [GET /products/public-products/{id}/](#get-productspublic-productsid---商品详情)
- [卖家商品管理](#-卖家商品管理-seller-products)
  - [POST /products/products/](#post-productsproducts---发布商品)
  - [GET /products/products/](#get-productsproducts---查看我的商品)
  - [POST /products/products/{id}/upload-image/](#post-productsproductsidupload-image---上传商品图片)
  - [POST /products/products/{id}/upload-images-batch/](#post-productsproductsidupload-images-batch---批量上传商品图片)
  - [DELETE /products/products/{id}/delete-image/{image_id}/](#delete-productsproductsiddelete-imageimage_id---删除商品图片)
- [购物车](#-购物车-cart)
  - [POST /products/carts/](#post-productscarts---添加到购物车)
  - [GET /products/carts/](#get-productscarts---查看购物车)
- [收藏夹](#️-收藏夹-favorites)
  - [POST /products/favorites/](#post-productsfavorites---收藏取消收藏)
  - [GET /products/favorites/](#get-productsfavorites---查看我的收藏)
- [优惠券中心](#-优惠券中心-coupons)
  - [GET /others/api/coupons/](#get-othersapicoupons---查看可领取优惠券)
  - [POST /others/api/user-coupons/](#post-othersapiuser-coupons---领取优惠券)
- [订单管理](#-订单管理-orders)
  - [POST /others/api/orders/](#post-othersapiorders---提交订单)
  - [GET /others/api/orders/](#get-othersapiorders---查看我的订单)

---

## 🔧 基础配置

### 服务器信息

| 环境 | URL | 说明 |
|------|-----|------|
| Development | `http://localhost:8000` | 本地开发服务器 |
| Swagger UI | `http://localhost:8000/api/docs/` | 交互式 API 文档 |
| ReDoc | `http://localhost:8000/api/redoc/` | 静态 API 文档 |

### 认证方式

**Token Authentication**

```
Authorization: Token <your_token_here>
```

### 通用响应格式

#### 成功响应 - 列表 (分页)

```json
{
  "count": 100,
  "next": "http://localhost:8000/api?page=2",
  "previous": null,
  "results": [...]
}
```

#### 成功响应 - 单个对象

```json
{
  "id": 1,
  "name": "示例数据"
}
```

#### 错误响应

```json
{
  "detail": "错误描述信息"
}
```

### HTTP 状态码

| Code | 含义 |
|------|------|
| 200 | OK - 请求成功 |
| 201 | Created - 创建成功 |
| 400 | Bad Request - 参数错误 |
| 401 | Unauthorized - 未认证 |
| 403 | Forbidden - 无权限 |
| 404 | Not Found - 资源不存在 |
| 500 | Internal Server Error - 服务器错误 |

---

## 🔐 认证相关

### POST `/users/login/` - 用户登录

**Tags:** 认证  
**Auth:** Not required

#### Request Body

```json
{
  "username": "testuser",
  "password": "your_password"
}
```

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| username | string | ✅ | 用户名 |
| password | string | ✅ | 密码 |

#### Response (200 OK)

```json
{
  "token": "a1b2c3d4e5f6g7h8i9j0",
  "user_id": 1,
  "username": "testuser",
  "email": "test@example.com"
}
```

#### Errors

- `400`: 参数缺失或格式错误
- `401`: 用户名或密码错误

---

### POST `/users/register/` - 用户注册

**Tags:** 认证  
**Auth:** Not required

#### Request Body

```json
{
  "username": "newuser",
  "email": "newuser@example.com",
  "password": "secure_password",
  "phone_number": "13800138000"
}
```

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| username | string | ✅ | 用户名(唯一) |
| email | string | ✅ | 邮箱(唯一) |
| password | string | ✅ | 密码 |
| phone_number | string | ❌ | 手机号 |

#### Response (201 Created)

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
**Auth:** Required (普通用户只能查看自己)

#### Path Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| id | integer | ✅ | 用户 ID |

#### Response (200 OK)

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
**Auth:** Required (只能修改自己的信息)

#### Request Body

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
**Auth:** Required

#### Request Body

```json
{
  "shop_name": "我的店铺",
  "shop_description": "店铺描述",
  "contact_phone": "13800138000",
  "contact_email": "shop@example.com"
}
```

#### Response (201 Created)

```json
{
  "id": 1,
  "user": 1,
  "shop_name": "我的店铺",
  "audit_status": 0,
  "seller_level": 0,
  "created_time": "2024-01-01T00:00:00"
}
```

**Enums:**
- `audit_status`: 0=待审核, 1=审核通过, 2=审核失败
- `seller_level`: 0=普通卖家, 1=优质卖家, 2=金牌卖家, 3=品牌卖家

---

### GET `/users/seller-profiles/` - 查看我的卖家档案

**Tags:** 用户管理  
**Auth:** Required

**Note:** 只返回当前用户的卖家档案

---

### POST `/users/addresses/` - 创建收货地址

**Tags:** 用户管理  
**Auth:** Required

#### Request Body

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

#### Response (201 Created)

```json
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
}
```

**Note:** 设置 `is_default=true` 会自动将其他地址设为非默认

---

### GET `/users/addresses/` - 获取地址列表

**Tags:** 用户管理  
**Auth:** Required

#### Response (200 OK)

```json
[
  {
    "id": 1,
    "receiver_name": "张三",
    "phone": "13800138000",
    "province": "广东省",
    "city": "深圳市",
    "full_address": "广东省深圳市南山区xxx",
    "is_default": true
  }
]
```

---

## 🛍️ 商品分类与品牌 (Categories & Brands)

**Base Path:** `/products/`

---

### GET `/products/categories/` - 获取分类列表

**Tags:** 商品分类与品牌  
**Auth:** Not required

#### Response (200 OK)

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
  }
]
```

---

### GET `/products/brands/` - 获取品牌列表

**Tags:** 商品分类与品牌  
**Auth:** Not required

#### Response (200 OK)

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

---

## 📦 公共商品浏览 (Public Products)

**Base Path:** `/products/`

---

### GET `/products/public-products/` - 商品列表

**Tags:** 公共商品浏览  
**Auth:** Not required

#### Query Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| page | integer | ❌ | 1 | 页码 |
| size | integer | ❌ | 10 | 每页数量 (max: 100) |
| search | string | ❌ | - | 搜索关键词 |
| category | integer | ❌ | - | 分类ID |
| brand | integer | ❌ | - | 品牌ID |
| min_price | decimal | ❌ | - | 最低价格 |
| max_price | decimal | ❌ | - | 最高价格 |
| ordering | string | ❌ | -created_time | 排序字段 |

**Ordering Options:**
- `price` / `-price`: 价格升序/降序
- `sales` / `-sales`: 销量升序/降序
- `created_time` / `-created_time`: 时间升序/降序

#### Example Request

```
GET /products/public-products/?page=1&size=10&search=手机&min_price=1000&max_price=5000&ordering=-sales
```

#### Response (200 OK)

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
      }
    }
  ]
}
```

**Enums:**
- `status`: 0=下架, 1=上架, 2=售罄

---

### GET `/products/public-products/{id}/` - 商品详情

**Tags:** 公共商品浏览  
**Auth:** Not required

#### Path Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| id | integer | ✅ | 商品 ID |

#### Response (200 OK)

同商品列表中的单个商品对象

---

## 🏪 卖家商品管理 (Seller Products)

**Base Path:** `/products/`

---

### POST `/products/products/` - 发布商品

**Tags:** 卖家商品管理  
**Auth:** Required (需为卖家)

#### Request Body

```json
{
  "name": "新款T恤",
  "description": "纯棉舒适T恤",
  "price": 99.00,
  "discount_price": 79.00,
  "category": 1,
  "brand": 2,
  "stock": 500,
  "status": 1,
  "is_hot": false,
  "is_new": true,
  "tags": "夏季,新款,纯棉"
}
```

#### Response (201 Created)

```json
{
  "id": 10,
  "name": "新款T恤",
  "price": 99.00,
  "discount_price": 79.00,
  "final_price": 79.00,
  "stock": 500,
  "sales": 0,
  "status": 1
}
```

**Note:** `final_price` 是计算属性，优先使用 `discount_price`

---

### POST `/products/products/{id}/upload-image/` - 上传商品图片

**Tags:** 卖家商品管理  
**Auth:** Required (需为卖家)

**Content-Type:** `multipart/form-data`

#### Path Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| id | integer | ✅ | 商品ID |

#### Request Body (Form Data)

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| image | file | ✅ | - | 图片文件 |
| is_primary | boolean | ❌ | false | 是否设为主图 |
| sort_order | integer | ❌ | 0 | 排序顺序 |

#### Response (201 Created)

```json
{
  "id": 1,
  "image": "http://localhost:8000/media/products/product_10_image1.jpg",
  "is_primary": true,
  "sort_order": 0,
  "created_time": "2024-01-01T12:00:00"
}
```

**Note:** 如果设置 `is_primary=true`，会自动取消该商品其他图片的主图标记

---

### POST `/products/products/{id}/upload-images-batch/` - 批量上传商品图片

**Tags:** 卖家商品管理  
**Auth:** Required (需为卖家)

**Content-Type:** `multipart/form-data`

#### Path Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| id | integer | ✅ | 商品ID |

#### Request Body (Form Data)

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| images | file[] | ✅ | - | 多个图片文件 |
| is_primary | boolean | ❌ | true | 第一张是否设为主图 |

#### Response (201 Created)

```json
{
  "message": "成功上传 3 张图片",
  "images": [
    {
      "id": 1,
      "image": "http://localhost:8000/media/products/product_10_img1.jpg",
      "is_primary": true,
      "sort_order": 0
    },
    {
      "id": 2,
      "image": "http://localhost:8000/media/products/product_10_img2.jpg",
      "is_primary": false,
      "sort_order": 1
    }
  ]
}
```

**Note:** 自动按上传顺序设置 `sort_order`，至少需要上传一张图片

---

### DELETE `/products/products/{id}/delete-image/{image_id}/` - 删除商品图片

**Tags:** 卖家商品管理  
**Auth:** Required (需为卖家)

#### Path Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| id | integer | ✅ | 商品ID |
| image_id | integer | ✅ | 图片ID |

#### Response (204 No Content)

```json
{
  "message": "图片删除成功"
}
```

---

### GET `/products/products/` - 查看我的商品

**Tags:** 卖家商品管理  
**Auth:** Required (需为卖家)

**Note:** 只返回当前卖家发布的商品

---

## 🛒 购物车 (Cart)

**Base Path:** `/products/`

---

### POST `/products/carts/` - 添加到购物车

**Tags:** 购物车  
**Auth:** Required

#### Request Body

```json
{
  "product": 1,
  "quantity": 2
}
```

#### Response (201 Created)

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

**Note:** 如果商品已在购物车中，会自动累加数量

---

### GET `/products/carts/` - 查看购物车

**Tags:** 购物车  
**Auth:** Required

#### Response (200 OK)

```json
[
  {
    "id": 1,
    "product": {...},
    "quantity": 2,
    "selected": true,
    "subtotal": 15998.00
  }
]
```

---

## ❤️ 收藏夹 (Favorites)

**Base Path:** `/products/`

---

### POST `/products/favorites/` - 收藏/取消收藏

**Tags:** 收藏夹  
**Auth:** Required

**Note:** Toggle 机制 - 已收藏则取消，未收藏则添加

#### Request Body

```json
{
  "product": 1
}
```

#### Response (200/201)

**首次收藏:**
```json
{
  "id": 1,
  "product": {...},
  "detail": "收藏成功",
  "is_favorited": true
}
```

**取消收藏:**
```json
{
  "detail": "已取消收藏",
  "is_favorited": false
}
```

---

### GET `/products/favorites/` - 查看我的收藏

**Tags:** 收藏夹  
**Auth:** Required

#### Response (200 OK)

```json
[
  {
    "id": 1,
    "product": {
      "id": 1,
      "name": "iPhone 15 Pro",
      "price": 7999.00
    },
    "created_time": "2024-01-01T00:00:00"
  }
]
```

---

## 🎫 优惠券中心 (Coupons)

**Base Path:** `/others/api/`

---

### GET `/others/api/coupons/` - 查看可领取优惠券

**Tags:** 优惠券中心  
**Auth:** Not required

#### Response (200 OK)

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

**Enums:**
- `coupon_type`: 0=满减券, 1=折扣券, 2=无门槛券

---

### POST `/others/api/user-coupons/` - 领取优惠券

**Tags:** 优惠券中心  
**Auth:** Required

#### Request Body

```json
{
  "coupon": 1
}
```

#### Response (201 Created)

```json
{
  "id": 1,
  "user": 1,
  "coupon": {
    "id": 1,
    "name": "新用户专享券",
    "value": 50.00
  },
  "status": 0,
  "get_time": "2024-01-01T10:00:00"
}
```

**Enums:**
- `status`: 0=未使用, 1=已使用, 2=已过期

---

## 📋 订单管理 (Orders)

**Base Path:** `/others/api/`

---

### POST `/others/api/orders/` - 提交订单

**Tags:** 订单管理  
**Auth:** Required

#### Request Body

```json
{
  "address_id": 1,
  "payment_method": 0,
  "coupon": 1,
  "remark": "请尽快发货"
}
```

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| address_id | integer | ✅ | 收货地址ID |
| payment_method | integer | ✅ | 支付方式: 0=支付宝, 1=微信, 2=银行卡, 3=余额 |
| coupon | integer | ❌ | 用户优惠券ID (UserCoupon) |
| remark | string | ❌ | 订单备注 |

#### Response (201 Created)

```json
{
  "id": 1,
  "order_number": "202401011200000011234",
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
  "items": [
    {
      "id": 1,
      "product_name": "iPhone 15 Pro",
      "product_price": 7999.00,
      "quantity": 1,
      "subtotal": 7999.00
    }
  ]
}
```

**Enums:**
- `order_status`: 0=待支付, 1=待发货, 2=待收货, 3=已完成, 4=已取消, 5=售后中
- `payment_status`: 0=未支付, 1=已支付, 2=支付失败, 3=退款中, 4=已退款

**Business Logic:**
1. 从购物车获取已勾选商品 (`selected=True`)
2. 锁定库存 (防止超卖)
3. 计算总金额、优惠金额、运费 (满99包邮)
4. 生成订单号
5. 扣减库存，增加销量
6. 标记优惠券为已使用
7. 清空购物车中已结算商品

---

### GET `/others/api/orders/` - 查看我的订单

**Tags:** 订单管理  
**Auth:** Required

#### Query Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| page | integer | ❌ | 页码 |
| size | integer | ❌ | 每页数量 |
| order_status | integer | ❌ | 订单状态筛选 |

#### Response (200 OK)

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

---

## 💡 前端集成建议

### Axios 配置示例

```typescript
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:8000',
  timeout: 10000,
});

// 请求拦截器 - 自动携带 Token
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Token ${token}`;
  }
  return config;
});

// 响应拦截器 - 统一错误处理
api.interceptors.response.use(
  (response) => response.data,
  (error) => {
    if (error.response?.status === 401) {
      // Token 失效，跳转登录
      localStorage.removeItem('token');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);

export default api;
```

### 使用示例

```typescript
// 登录
const login = async (username: string, password: string) => {
  const response = await api.post('/users/login/', { username, password });
  localStorage.setItem('token', response.token);
  return response;
};

// 获取商品列表
const getProducts = async (params: any) => {
  return api.get('/products/public-products/', { params });
};

// 提交订单
const createOrder = async (orderData: any) => {
  return api.post('/others/api/orders/', orderData);
};
```

---

## ⚠️ 注意事项

1. **认证**: 所有需要认证的接口必须在 Header 中携带 Token
2. **数据隔离**: 用户只能操作自己的数据，尝试访问他人数据会返回 403/404
3. **权限控制**: 
   - 商品管理需要卖家身份 (`audit_status=1`)
   - 分类、品牌管理需要管理员身份 (`is_staff=True`)
4. **图片上传**: 使用 `multipart/form-data`，图片URL前缀为 `http://localhost:8000/media/`
5. **并发控制**: 下单时后端已使用事务和悲观锁防止超卖
6. **CORS**: 后端已配置 `CORS_ORIGIN_ALLOW_ALL = True`

---

## 🔗 相关链接

- [Django REST Framework 官方文档](https://www.django-rest-framework.org/)
- [drf-spectacular 文档](https://drf-spectacular.readthedocs.io/)
- [Swagger UI 官方文档](https://swagger.io/docs/)
