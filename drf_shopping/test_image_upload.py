"""
商品图片上传功能 - 快速测试脚本
使用方法: python test_image_upload.py
"""
import os
import django

# 设置Django环境
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
django.setup()

from django.contrib.auth import get_user_model
from products.models import Products, ProductImage, Category, Brand
from users.models import SellerProfile
from django.core.files.uploadedfile import SimpleUploadedFile
from io import BytesIO
from PIL import Image

User = get_user_model()

def create_test_image():
    """创建一个测试图片"""
    img = Image.new('RGB', (100, 100), color='red')
    img_io = BytesIO()
    img.save(img_io, format='JPEG')
    img_io.seek(0)
    return SimpleUploadedFile(
        'test_image.jpg',
        img_io.read(),
        content_type='image/jpeg'
    )

def test_image_upload():
    """测试图片上传功能"""
    print("=" * 60)
    print("商品图片上传功能测试")
    print("=" * 60)
    
    # 1. 创建或获取测试用户
    print("\n[1/5] 准备测试数据...")
    user, created = User.objects.get_or_create(
        username='test_seller',
        defaults={
            'email': 'test@example.com',
            'is_active': True
        }
    )
    if created:
        user.set_password('test123')
        user.save()
        print(f"✅ 创建测试用户: {user.username}")
    else:
        print(f"✅ 使用现有用户: {user.username}")
    
    # 2. 创建或获取卖家资料
    seller, created = SellerProfile.objects.get_or_create(
        user=user,
        defaults={
            'shop_name': '测试店铺',
            'contact_phone': '13800138000',
            'audit_status': 1  # 审核通过
        }
    )
    if created:
        print(f"✅ 创建卖家资料: {seller.shop_name}")
    else:
        print(f"✅ 使用现有卖家资料: {seller.shop_name}")
    
    # 3. 创建或获取分类和品牌
    category, _ = Category.objects.get_or_create(name='测试分类')
    brand, _ = Brand.objects.get_or_create(name='测试品牌')
    print(f"✅ 分类: {category.name}, 品牌: {brand.name}")
    
    # 4. 创建测试商品
    print("\n[2/5] 创建测试商品...")
    product = Products.objects.create(
        seller=seller,
        name='测试商品-图片上传',
        description='用于测试图片上传功能',
        price=99.00,
        category=category,
        brand=brand,
        stock=100,
        status=1
    )
    print(f"✅ 商品创建成功，ID: {product.id}")
    
    # 5. 测试单张图片上传
    print("\n[3/5] 测试单张图片上传...")
    test_image = create_test_image()
    image1 = ProductImage.objects.create(
        product=product,
        image=test_image,
        is_primary=True,
        sort_order=0
    )
    print(f"✅ 单张图片上传成功")
    print(f"   - 图片ID: {image1.id}")
    print(f"   - 是否主图: {image1.is_primary}")
    print(f"   - 图片URL: {image1.image.url}")
    
    # 6. 测试批量上传（模拟）
    print("\n[4/5] 测试批量上传图片...")
    images_data = []
    for i in range(3):
        img = create_test_image()
        is_primary = (i == 0)  # 第一张设为主图
        product_image = ProductImage.objects.create(
            product=product,
            image=img,
            is_primary=is_primary,
            sort_order=i + 1  # 从1开始，因为已有一张图片
        )
        images_data.append(product_image)
        print(f"✅ 图片 {i+1} 上传成功 (ID: {product_image.id})")
    
    # 7. 验证结果
    print("\n[5/5] 验证上传结果...")
    all_images = ProductImage.objects.filter(product=product).order_by('sort_order')
    print(f"✅ 商品共有 {all_images.count()} 张图片")
    
    primary_images = ProductImage.objects.filter(product=product, is_primary=True)
    print(f"✅ 主图数量: {primary_images.count()} (应该为1)")
    
    if primary_images.count() == 1:
        print(f"✅ 主图管理正常")
    else:
        print(f"❌ 警告: 主图数量异常！")
    
    # 显示所有图片
    print("\n📸 所有图片列表:")
    for idx, img in enumerate(all_images, 1):
        marker = " [主图]" if img.is_primary else ""
        print(f"   {idx}. ID:{img.id} | 排序:{img.sort_order} | URL:{img.image.url}{marker}")
    
    # 8. 测试删除图片
    print("\n[额外测试] 删除最后一张图片...")
    last_image = all_images.last()
    if last_image:
        image_id = last_image.id
        last_image.delete()
        print(f"✅ 图片 ID:{image_id} 已删除")
        
        remaining = ProductImage.objects.filter(product=product).count()
        print(f"✅ 剩余图片数量: {remaining}")
    
    print("\n" + "=" * 60)
    print("✅ 所有测试完成！")
    print("=" * 60)
    print(f"\n测试商品信息:")
    print(f"  - 商品ID: {product.id}")
    print(f"  - 商品名称: {product.name}")
    print(f"  - 卖家: {seller.shop_name}")
    print(f"\n可以使用以下接口测试:")
    print(f"  - 单张上传: POST /products/products/{product.id}/upload-image/")
    print(f"  - 批量上传: POST /products/products/{product.id}/upload-images-batch/")
    print(f"  - 删除图片: DELETE /products/products/{product.id}/delete-image/{{image_id}}/")
    
    return product

if __name__ == '__main__':
    try:
        product = test_image_upload()
        print("\n💡 提示: 可以访问 Django Admin 查看图片和商品")
        print(f"   http://localhost:8000/admin/products/products/{product.id}/change/")
    except Exception as e:
        print(f"\n❌ 测试失败: {e}")
        import traceback
        traceback.print_exc()
