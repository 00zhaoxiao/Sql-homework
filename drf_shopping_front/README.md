# DRF Shopping Front - 前端项目

基于 React + Vite + TypeScript + Ant Design 的电商前台系统

## 🚀 技术栈

- **框架**: React 18 + TypeScript
- **构建工具**: Vite
- **UI 组件库**: Ant Design 5
- **状态管理**: Zustand
- **路由**: React Router v6
- **HTTP 客户端**: Axios
- **日期处理**: dayjs

## 📁 项目结构

```
src/
├── api/              # API 接口层
│   ├── request.ts    # Axios 配置
│   ├── auth.ts       # 认证接口
│   ├── user.ts       # 用户接口
│   ├── product.ts    # 商品接口
│   ├── cart.ts       # 购物车接口
│   ├── coupon.ts     # 优惠券接口
│   └── order.ts      # 订单接口
├── components/       # 公共组件
│   └── MainLayout.tsx
├── pages/            # 页面组件
│   ├── Login.tsx     # 登录
│   ├── Register.tsx  # 注册
│   ├── Home.tsx      # 首页/商品列表
│   ├── ProductDetail.tsx  # 商品详情
│   ├── Cart.tsx      # 购物车
│   ├── Favorites.tsx # 收藏夹
│   ├── Coupons.tsx   # 优惠券
│   ├── Orders.tsx    # 订单列表
│   └── Profile.tsx   # 个人中心
├── stores/           # Zustand Store
│   ├── authStore.ts  # 认证状态
│   └── cartStore.ts  # 购物车状态
├── types/            # TypeScript 类型定义
│   ├── user.ts
│   ├── product.ts
│   ├── cart.ts
│   ├── coupon.ts
│   └── order.ts
├── App.tsx           # 路由配置
├── main.tsx          # 入口文件
└── index.css         # 全局样式
```

## 📦 安装依赖

```bash
npm install
```

## 🔧 开发环境

确保后端服务运行在 `http://localhost:8000`

启动开发服务器：

```bash
npm run dev
```

访问 http://localhost:5173

## 🏗️ 构建生产版本

```bash
npm run build
```

## 📋 功能模块

### ✅ 已实现

1. **认证模块**
   - 用户登录
   - 用户注册
   - Token 自动管理

2. **商品模块**
   - 商品列表（支持搜索、筛选、排序）
   - 商品详情
   - 分类和品牌浏览

3. **购物车模块**
   - 添加/删除商品
   - 修改数量
   - 全选/取消全选
   - 实时计算总价

4. **收藏夹模块**
   - 收藏/取消收藏
   - 查看收藏列表

5. **优惠券模块**
   - 查看可领取优惠券
   - 领取优惠券
   - 查看我的优惠券

6. **订单模块**
   - 查看订单列表
   - 订单状态展示
   - 取消订单

7. **个人中心**
   - 个人信息修改
   - 收货地址管理
   - 申请成为卖家

## 🔑 核心特性

- **TypeScript 类型安全**: 完整的类型定义
- **响应式设计**: 适配不同屏幕尺寸
- **路由守卫**: 未登录自动跳转
- **Axios 拦截器**: 统一错误处理和 Token 管理
- **状态持久化**: 使用 localStorage 持久化认证状态
- **中文界面**: Ant Design 中文本地化

## 🌐 API 配置

环境变量文件 `.env`:

```env
VITE_API_BASE_URL=http://localhost:8000
```

## 📝 注意事项

1. 确保后端 Django 服务已启动
2. 后端需要配置 CORS 允许前端访问
3. 图片资源路径需要根据实际情况调整
4. 部分功能（如支付、物流）需要后续扩展

## 🎨 页面预览

- 登录/注册页面：渐变背景，简洁表单
- 首页：商品网格布局，支持多维度筛选
- 购物车：表格展示，支持批量操作
- 个人中心：Tab 切换，集成多个功能

## 🔄 后续优化建议

1. 添加加载骨架屏
2. 实现图片懒加载
3. 添加错误边界组件
4. 实现服务端渲染（SSR）
5. 添加单元测试
6. 性能优化（代码分割、懒加载）

## 📄 License

MIT
