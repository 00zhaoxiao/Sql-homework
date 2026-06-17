# 空白页面问题排查指南

## 已修复的问题

我已经修复了可能导致登录后或第二次打开页面变空白的问题：

### 1. **Zustand Store 状态管理问题** ✅
- 移除了冗余的 `isAuthenticated` 字段
- 改为直接检查 `token` 是否存在
- 添加了状态恢复的调试日志

### 2. **路由守卫优化** ✅
- 基于 `token` 而不是 `isAuthenticated` 判断登录状态
- 添加了控制台日志方便调试

## 🔍 如何排查问题

### 第一步：打开浏览器开发者工具

按 `F12` 或右键点击页面选择"检查"

### 第二步：查看 Console（控制台）标签

刷新页面后，你应该看到以下日志：

#### 如果已登录：
```
开始恢复认证状态...
认证状态恢复成功: {hasToken: true, user: {...}}
已登录，显示受保护页面
开始获取商品列表... {page: 1, size: 12, ...}
```

#### 如果未登录：
```
开始恢复认证状态...
认证状态恢复成功: {hasToken: false, user: null}
未登录，重定向到登录页
```

### 第三步：查看 Network（网络）标签

检查是否有 API 请求失败（红色）：
- `/products/public-products/` - 商品列表
- `/products/categories/` - 分类列表
- `/products/brands/` - 品牌列表

## 🐛 常见问题及解决方案

### 问题 1：后端服务未启动

**症状**：
- Console 显示 "获取商品列表失败"
- Network 标签中看到请求失败

**解决**：
```bash
# 确保 Django 后端运行在 http://localhost:8000
cd your_django_project
python manage.py runserver
```

### 问题 2：CORS 跨域问题

**症状**：
- Network 标签中显示 CORS 错误
- Console 显示 "Network Error"

**解决**：
在 Django 的 `settings.py` 中配置：
```python
INSTALLED_APPS = [
    ...
    'corsheaders',
]

MIDDLEWARE = [
    'corsheaders.middleware.CorsMiddleware',
    ...
]

CORS_ALLOW_ALL_ORIGINS = True  # 开发环境
# 或者
CORS_ALLOWED_ORIGINS = [
    "http://localhost:5174",
]
```

### 问题 3：Token 失效

**症状**：
- 自动跳转到登录页
- localStorage 中有 token 但无法访问

**解决**：
1. 打开 Application 标签
2. 找到 Local Storage
3. 清除 `auth-storage` 和 `token`
4. 重新登录

### 问题 4：API 路径错误

**症状**：
- 404 Not Found 错误
- API 返回空数据

**解决**：
检查 `.env` 文件：
```env
VITE_API_BASE_URL=http://localhost:8000
```

确保后端 API 路径与前端调用一致。

## 📊 检查清单

- [ ] 后端 Django 服务正在运行（http://localhost:8000）
- [ ] 浏览器 Console 没有红色错误
- [ ] Network 标签中 API 请求返回 200 状态码
- [ ] localStorage 中有 `auth-storage` 项（如果已登录）
- [ ] 路由正确跳转（登录后应该到首页）

## 🔧 调试步骤

### 1. 检查 localStorage

在 Console 中运行：
```javascript
// 查看认证信息
console.log(localStorage.getItem('auth-storage'));
console.log(localStorage.getItem('token'));

// 手动设置 token（测试用）
localStorage.setItem('token', 'your_token_here');
location.reload();
```

### 2. 检查 Zustand Store

在 Console 中运行：
```javascript
// 导入 store（需要在组件中）
// 或者直接查看 React DevTools 中的 Zustand 状态
```

### 3. 测试 API 连接

在 Console 中运行：
```javascript
fetch('http://localhost:8000/products/public-products/')
  .then(res => res.json())
  .then(data => console.log('API 响应:', data))
  .catch(err => console.error('API 错误:', err));
```

## 💡 临时解决方案

如果仍然出现空白页面，可以尝试：

### 方案 1：清除缓存并硬刷新
- Windows: `Ctrl + Shift + R`
- Mac: `Cmd + Shift + R`

### 方案 2：清除所有本地存储
```javascript
// 在 Console 中运行
localStorage.clear();
sessionStorage.clear();
location.reload();
```

### 方案 3：重启开发服务器
```bash
# 停止当前服务器（Ctrl + C）
npm run dev
```

### 方案 4：使用无痕模式
打开浏览器的无痕/隐私模式访问，排除扩展程序干扰。

## 📝 报告问题

如果以上方法都无法解决，请提供：

1. **Console 截图** - 显示所有日志和错误
2. **Network 截图** - 显示失败的 API 请求
3. **Application 截图** - 显示 localStorage 内容
4. **后端日志** - Django 服务器的输出

## ✨ 预期行为

### 首次访问（未登录）
1. 访问 http://localhost:5174/
2. 自动跳转到 /login
3. 显示登录页面

### 登录后
1. 输入用户名和密码
2. 点击登录
3. 看到"登录成功"提示
4. 跳转到首页（/）
5. 显示商品列表

### 刷新页面（已登录）
1. 按 F5 刷新
2. 从 localStorage 恢复 token
3. 保持在首页
4. 正常显示商品列表

---

**如果问题仍然存在，请告诉我 Console 中显示的具体错误信息！**
