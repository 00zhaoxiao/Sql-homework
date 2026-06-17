import os
import django
import random
from datetime import timedelta

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
django.setup()

from faker import Faker
from django.contrib.auth import get_user_model
from django.utils import timezone
from users.models import Address, SellerProfile
from products.models import Category, Brand, Products, ProductImage, Cart, Favorite
from others.models import Coupon, UserCoupon, Order, OrderItem, Comment, Refund

fake = Faker('zh_CN')  # 使用中文数据
User = get_user_model()


def create_users(count=10):
    """批量创建用户"""
    users = []
    for _ in range(count):
        user, created = User.objects.get_or_create(
            username=fake.user_name(),
            defaults={
                'phone_number': fake.phone_number(),
                'email': fake.email(),
                'balance': round(random.uniform(100, 10000), 2),
                'gender': random.choice([0, 1, 2]),
                'is_verified': True,
                'address': fake.address().replace('\n', ', ')[:100],
                'city': fake.city(),
            }
        )
        if created:
            user.set_password('123456')
            user.save()
            users.append(user)
            print(f"✅ 创建用户: {user.username}")
    return users


def create_addresses(users):
    """批量创建收货地址"""
    for user in users:
        address_count = random.randint(1, 3)
        for i in range(address_count):
            Address.objects.create(
                user=user,
                receiver_name=fake.name(),
                phone=fake.phone_number(),
                province=fake.province(),
                city=fake.city(),
                district=fake.district(),
                detail_address=fake.street_address(),
                is_default=(i == 0)
            )
        print(f"✅ 为用户 {user.username} 创建 {address_count} 个地址")


def create_sellers(count=5):
    """批量创建卖家"""
    sellers = []
    for _ in range(count):
        user, created = User.objects.get_or_create(
            username=f'seller_{fake.user_name()}',
            defaults={
                'phone_number': fake.phone_number(),
                'email': fake.company_email(),
                'is_verified': True,
            }
        )
        if created:
            user.set_password('123456')
            user.save()

        seller, _ = SellerProfile.objects.get_or_create(
            user=user,
            defaults={
                'shop_name': fake.company() + '旗舰店',
                'shop_description': fake.text(max_nb_chars=200),
                'seller_level': random.choice([1, 2, 3]),
                'audit_status': 1,
                'contact_phone': fake.phone_number(),
                'contact_email': fake.email(),
                'company_name': fake.company(),
                'rating_score': round(random.uniform(4.0, 5.0), 1),
                'total_sales': random.randint(0, 10000),
                'total_orders': random.randint(0, 5000),
                'follower_count': random.randint(0, 1000),
                'deposit': round(random.uniform(1000, 10000), 2),
            }
        )
        sellers.append(seller)
        print(f"✅ 创建卖家: {seller.shop_name}")
    return sellers


def create_categories():
    """创建商品分类"""
    categories_data = [
        ('电子产品', None),
        ('服装', None),
        ('食品', None),
        ('家居', None),
        ('图书', None),
        ('手机', '电子产品'),
        ('电脑', '电子产品'),
        ('相机', '电子产品'),
        ('男装', '服装'),
        ('女装', '服装'),
        ('童装', '服装'),
        ('零食', '食品'),
        ('生鲜', '食品'),
    ]

    categories = {}
    for name, parent_name in categories_data:
        parent = categories.get(parent_name)
        category, created = Category.objects.get_or_create(
            name=name,
            defaults={
                'parent': parent,
                'description': fake.text(max_nb_chars=100),
                'sort_order': random.randint(0, 100),
            }
        )
        categories[name] = category
        if created:
            print(f"✅ 创建分类: {name}")
    return categories


def create_brands(count=10):
    """创建品牌"""
    brands = []
    for _ in range(count):
        brand, created = Brand.objects.get_or_create(
            name=fake.company(),
            defaults={
                'description': fake.text(max_nb_chars=200),
                'website': fake.url(),
                'is_active': True,
                'sort_order': random.randint(0, 100),
            }
        )
        if created:
            print(f"✅ 创建品牌: {brand.name}")
        brands.append(brand)
    return brands


def create_products(sellers, categories, brands, count=30):
    """批量创建商品"""
    products = []
    product_names = [
        '智能手机', '笔记本电脑', '无线耳机', '机械键盘', '鼠标',
        '连衣裙', 'T恤', '牛仔裤', '运动鞋', '背包',
        '坚果礼盒', '巧克力', '咖啡', '茶叶', '饼干',
        '台灯', '抱枕', '毛巾套装', '餐具套装', '花瓶',
        '小说', '编程书籍', '漫画', '杂志', '画册',
    ]

    for i in range(count):
        price = round(random.uniform(10, 2000), 2)
        discount_price = round(price * random.uniform(0.7, 0.95), 2) if random.random() > 0.4 else None

        product = Products.objects.create(
            seller=random.choice(sellers),
            name=random.choice(product_names) + f' {fake.word()}',
            description=fake.text(max_nb_chars=500),
            price=price,
            discount_price=discount_price,
            category=random.choice(list(categories.values())),
            brand=random.choice(brands),
            stock=random.randint(0, 500),
            warning_stock=random.randint(5, 20),
            sales=random.randint(0, 1000),
            status=random.choices([0, 1, 2], weights=[10, 80, 10])[0],
            is_hot=random.choice([True, False]),
            is_new=random.choice([True, False]),
            is_recommend=random.choice([True, False]),
            tags=', '.join(fake.words(nb=3)),
            weight=round(random.uniform(0.1, 10), 2),
        )

        # 添加商品图片
        try:
            ProductImage.objects.create(
                product=product,
                image='products/default.jpg',
                is_primary=True,
                sort_order=0
            )
            # 添加额外图片
            for j in range(random.randint(1, 3)):
                ProductImage.objects.create(
                    product=product,
                    image='products/default.jpg',
                    is_primary=False,
                    sort_order=j + 1
                )
        except Exception as e:
            print(f"⚠️  商品 {product.name} 图片创建失败: {e}")

        products.append(product)
        if (i + 1) % 10 == 0:
            print(f"✅ 已创建 {i + 1} 个商品...")

    print(f"✅ 共创建 {len(products)} 个商品")
    return products


def create_coupons(count=8):
    """批量创建优惠券"""
    now = timezone.now()
    coupon_types = ['满减券', '折扣券', '无门槛券']

    for i in range(count):
        coupon_type = random.randint(0, 2)
        if coupon_type == 0:
            value = round(random.uniform(10, 100), 2)
            min_purchase = round(value * random.uniform(2, 5), 2)
        elif coupon_type == 1:
            value = round(random.uniform(0.5, 0.95), 2)
            min_purchase = round(random.uniform(50, 500), 2)
        else:
            value = round(random.uniform(5, 50), 2)
            min_purchase = 0

        coupon = Coupon.objects.create(
            name=f'{random.choice(coupon_types)}-{fake.word()}',
            coupon_type=coupon_type,
            value=value,
            min_purchase=min_purchase,
            total_count=random.randint(100, 1000),
            per_user_limit=random.randint(1, 5),
            start_time=now - timedelta(days=random.randint(0, 30)),
            end_time=now + timedelta(days=random.randint(7, 90)),
            is_active=True
        )
        print(f"✅ 创建优惠券: {coupon.name}")


def create_cart_items(users, products):
    """创建购物车数据"""
    for user in users[:5]:
        cart_products = random.sample(products, min(len(products), random.randint(2, 8)))
        for product in cart_products:
            if product.stock > 0:
                Cart.objects.get_or_create(
                    user=user,
                    product=product,
                    defaults={
                        'quantity': random.randint(1, 5),
                        'selected': random.choice([True, False]),
                    }
                )
        print(f"✅ 为用户 {user.username} 创建购物车数据")


def create_favorites(users, products):
    """创建收藏数据"""
    for user in users[:5]:
        favorite_products = random.sample(products, min(len(products), random.randint(3, 10)))
        for product in favorite_products:
            Favorite.objects.get_or_create(
                user=user,
                product=product
            )
        print(f"✅ 为用户 {user.username} 创建收藏数据")


def create_comments(users, products):
    """创建评论数据"""
    rated_users = random.sample(users, min(len(users), 8))
    rated_products = random.sample([p for p in products if p.status == 1],
                                   min(len(products), 10))

    for product in rated_products:
        comment_count = random.randint(2, 8)
        commenters = random.sample(rated_users, min(len(rated_users), comment_count))

        for user in commenters:
            Comment.objects.create(
                content=fake.text(max_nb_chars=200),
                rating=random.randint(3, 5),
                user=user,
                product=product,
                is_visible=True,
                is_anonymous=random.choice([True, False]),
                like_count=random.randint(0, 50),
                images=[] if random.random() > 0.3 else [fake.image_url() for _ in range(random.randint(1, 3))]
            )
        print(f"✅ 为商品 {product.name} 创建 {comment_count} 条评论")


def run():
    """执行所有数据初始化"""
    print("🚀 开始使用 Faker 批量创建测试数据...\n")

    print("1️⃣ 创建用户...")
    users = create_users(10)

    print("\n2️⃣ 创建收货地址...")
    create_addresses(users)

    print("\n3️⃣ 创建卖家...")
    sellers = create_sellers(5)

    print("\n4️⃣ 创建商品分类...")
    categories = create_categories()

    print("\n5️⃣ 创建品牌...")
    brands = create_brands(10)

    print("\n6️⃣ 创建商品...")
    products = create_products(sellers, categories, brands, 30)

    print("\n7️⃣ 创建优惠券...")
    create_coupons(8)

    print("\n8️⃣ 创建购物车数据...")
    create_cart_items(users, products)

    print("\n9️⃣ 创建收藏数据...")
    create_favorites(users, products)

    print("\n🔟 创建评论数据...")
    create_comments(users, products)

    print("\n✨ 测试数据创建完成！")
    print(f"\n📊 数据统计:")
    print(f"   - 用户: {User.objects.count()}")
    print(f"   - 卖家: {SellerProfile.objects.count()}")
    print(f"   - 商品: {Products.objects.count()}")
    print(f"   - 分类: {Category.objects.count()}")
    print(f"   - 品牌: {Brand.objects.count()}")
    print(f"   - 优惠券: {Coupon.objects.count()}")
    print(f"   - 购物车: {Cart.objects.count()}")
    print(f"   - 收藏: {Favorite.objects.count()}")
    print(f"   - 评论: {Comment.objects.count()}")


if __name__ == '__main__':
    run()
