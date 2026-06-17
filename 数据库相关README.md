# DRF Shopping 电商系统

基于 Django REST Framework 构建的完整电商系统，支持用户管理、商品浏览、购物车、订单、评论等功能。

## 📋 目录
- [快速开始](#快速开始)
- [数据库配置](#数据库配置)
- [API 文档](#api-文档)
- [测试账号](#测试账号)

---

## 🚀 快速开始

### 1. 环境要求
- Python 3.8+
- MySQL 8.0+
- pip

### 2. 安装依赖
```bash
pip install -r requirements.txt
```

---

## 💾 数据库配置

### 方式一：导入现有数据（推荐用于测试）

#### Step 1: 创建数据库
```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS drf_shopping CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;"
```

#### Step 2: 导入 SQL 文件
```bash
mysql -u root -p drf_shopping < drf_shopping.sql
```

#### Step 3: 同步 Django 迁移状态
```bash
python manage.py migrate --fake-initial
```

#### Step 4: 启动服务
```bash
python manage.py runserver
```

---

### 方式二：从头初始化（推荐用于开发）

#### Step 1: 创建数据库
```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS drf_shopping CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;"
```

#### Step 2: 执行 Django 迁移
```bash
python manage.py migrate
```

#### Step 3: 创建超级管理员
```bash
python manage.py createsuperuser
```

#### Step 4: （可选）填充测试数据
```bash
python seed_data.py
```

#### Step 5: 启动服务
```bash
python manage.py runserver
```

---

## ⚙️ 修改数据库连接配置

编辑 `drf_shopping/settings.py` 文件中的 `DATABASES` 配置：

```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'drf_shopping',      # 数据库名称
        'USER': 'root',               # MySQL 用户名
        'PASSWORD': 'root',           # MySQL 密码（修改为你的密码）
        'HOST': 'localhost',          # 数据库主机地址
        'PORT': '3306',               # 数据库端口
        'OPTIONS': {
            'charset': 'utf8mb4',
            'init_command': "SET sql_mode='STRICT_TRANS_TABLES'",
        },
    }
}
```

**需要修改的字段：**
- `PASSWORD`: 改为你的 MySQL root 密码
- `HOST`: 如果数据库在其他服务器，改为对应 IP
- `PORT`: 如果 MySQL 使用非默认端口，改为对应端口

---

## 📖 API 文档

启动服务后访问 Swagger UI：
```
http://127.0.0.1:8000/swagger/
```

支持在线测试所有 API 接口，使用 Token 认证。

---

## 👤 测试账号

导入 `drf_shopping.sql` 后可使用以下账号测试：

| 用户名 | 密码 | 角色 | Token |
|--------|------|------|-------|
| newadmin | admin123 | 超级管理员 | 见数据库 authtoken_token 表 |
| xuna | seller123 | 卖家 | da8dd3597a911ac48f16f9a4413d0ec2d10b4786 |
| testuser001 | test123 | 普通用户 | 需登录后获取 |

> **注意**: 实际密码请查看数据库或运行 `reset_passwords.py` 重置密码

---

## 📁 项目结构

```
drf_shopping/
├── users/              # 用户模块（注册、登录、地址、卖家档案）
├── products/           # 商品模块（商品、分类、品牌、购物车、收藏）
├── others/             # 其他模块（订单、评论、优惠券、售后）
├── drf_shopping/       # 项目配置
├── media/              # 上传文件存储
├── drf_shopping.sql    # 数据库备份文件
├── seed_data.py        # 测试数据生成脚本
└── manage.py           # Django 管理命令
```

---

## 🔧 常见问题

### 1. 导入 SQL 后无法登录？
```bash
# 重置所有用户密码为统一密码
python reset_passwords.py
```

### 2. 图片无法显示？
确保 `media/` 目录存在且有权限：
```bash
mkdir -p media/products
```

### 3. MyISAM 引擎警告？
建议将表转换为 InnoDB：
```sql
ALTER TABLE users_user ENGINE=InnoDB;
ALTER TABLE products_products ENGINE=InnoDB;
-- 其他表同理
```

---

## 📞 技术支持

如有问题，请检查：
1. MySQL 服务是否正常运行
2. 数据库连接配置是否正确
3. Django 迁移是否已应用

---

**祝使用愉快！** 🎉
