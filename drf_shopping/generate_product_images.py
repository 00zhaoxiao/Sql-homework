#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
为所有没有 BLOB 图片的商品生成符合描述的图片
"""
import os
import sys
import random

# 设置控制台输出为 UTF-8（Windows）
if sys.platform == 'win32':
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8')

# 设置 Django 环境
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
import django
django.setup()

from products.models import Products, ProductImage
from PIL import Image, ImageDraw, ImageFont
import io

def create_product_image(product_name, width=800, height=600):
    """
    根据商品名称创建一张独特的图片
    - 使用商品名称作为图片文字
    - 根据商品名称生成不同的背景颜色
    - 添加装饰性元素
    """
    # 根据商品名称生成稳定的颜色
    color_seed = abs(hash(product_name)) % 360
    
    # 使用 HSL 转 RGB 生成美观的颜色
    import colorsys
    h = color_seed / 360.0
    s = 0.6  # 饱和度
    l = 0.7  # 亮度
    r, g, b = [int(x * 255) for x in colorsys.hls_to_rgb(h, l, s)]
    
    # 创建图片
    img = Image.new('RGB', (width, height), color=(r, g, b))
    draw = ImageDraw.Draw(img)
    
    # 尝试使用系统字体（支持中文）
    try:
        # Windows 字体路径（按优先级）
        font_paths = [
            'C:/Windows/Fonts/msyh.ttc',  # 微软雅黑
            'C:/Windows/Fonts/simhei.ttf',  # 黑体
            'C:/Windows/Fonts/simsun.ttc',  # 宋体
            'C:/Windows/Fonts/arial.ttf',  # Arial
        ]
        font = None
        for fp in font_paths:
            if os.path.exists(fp):
                try:
                    font = ImageFont.truetype(fp, 60)
                    break
                except:
                    continue
        if font is None:
            font = ImageFont.load_default()
    except:
        font = ImageFont.load_default()
    
    # 在图片上绘制商品名称（居中显示）
    text = product_name
    
    try:
        bbox = draw.textbbox((0, 0), text, font=font)
        text_width = bbox[2] - bbox[0]
        text_height = bbox[3] - bbox[1]
    except:
        text_width = len(text) * 30
        text_height = 60
    
    x = (width - text_width) / 2
    y = (height - text_height) / 2
    
    # 绘制文字（黑色，带白色描边）
    # 先绘制白色描边
    for offset_x, offset_y in [(-2, -2), (-2, 2), (2, -2), (2, 2)]:
        draw.text((x + offset_x, y + offset_y), text, fill=(255, 255, 255), font=font)
    # 再绘制黑色文字
    draw.text((x, y), text, fill=(0, 0, 0), font=font)
    
    # 添加装饰性边框
    draw.rectangle([30, 30, width-30, height-30], outline=(255, 255, 255), width=8)
    
    # 添加一些随机圆圈作为装饰
    random.seed(color_seed)  # 使用相同的种子保证稳定性
    for _ in range(5):
        circle_x = random.randint(50, width-50)
        circle_y = random.randint(50, height-50)
        circle_r = random.randint(20, 60)
        circle_color = (
            random.randint(0, 255),
            random.randint(0, 255),
            random.randint(0, 255)
        )
        draw.ellipse(
            [circle_x-circle_r, circle_y-circle_r, circle_x+circle_r, circle_y+circle_r],
            outline=circle_color,
            width=3
        )
    
    # 转换为字节流
    buffer = io.BytesIO()
    img.save(buffer, format='JPEG', quality=90)
    image_data = buffer.getvalue()
    
    return image_data

def generate_images_for_products():
    """
    为所有没有 BLOB 图片的商品生成图片
    """
    print("=" * 70)
    print("开始为商品生成符合描述的图片（BLOB 存储）")
    print("=" * 70)
    
    products = Products.objects.all()
    total = products.count()
    print(f"\n[INFO] 共有 {total} 个商品")
    
    # 统计有多少商品没有 BLOB 图片
    need_image_count = 0
    for product in products:
        has_blob = ProductImage.objects.filter(product=product, image_blob__isnull=False).exclude(image_blob=b'').exists()
        if not has_blob:
            need_image_count += 1
    
    print(f"[INFO] 其中 {need_image_count} 个商品需要生成 BLOB 图片\n")
    
    if need_image_count == 0:
        print("[INFO] 所有商品已有 BLOB 图片，无需生成！")
        return
    
    success_count = 0
    error_count = 0
    
    for index, product in enumerate(products, 1):
        try:
            # 检查是否已有 BLOB 图片
            has_blob = ProductImage.objects.filter(product=product, image_blob__isnull=False).exclude(image_blob=b'').exists()
            if has_blob:
                print(f"[{index}/{total}] 跳过（已有 BLOB 图片）: {product.name}")
                continue
            
            # 生成图片
            print(f"[{index}/{total}] 生成图片: {product.name} ... ", end='')
            image_data = create_product_image(product.name)
            
            # 检查是否已有 ProductImage 记录
            existing_image = ProductImage.objects.filter(product=product).first()
            
            if existing_image:
                # 更新现有记录
                existing_image.image_blob = image_data
                existing_image.save()
                print(f"✅ 成功（更新，{len(image_data)} 字节）")
            else:
                # 创建新记录
                product_image = ProductImage.objects.create(
                    product=product,
                    image_blob=image_data,
                    is_primary=True,
                    sort_order=0
                )
                print(f"✅ 成功（新建，{len(image_data)} 字节）")
            
            success_count += 1
            
        except Exception as e:
            print(f"❌ 失败: {e}")
            error_count += 1
    
    print("\n" + "=" * 70)
    print("图片生成完成！")
    print("=" * 70)
    print(f"\n[SUMMARY] 处理 summary:")
    print(f"  - 总数: {total}")
    print(f"  - 成功: {success_count}")
    print(f"  - 失败: {error_count}")
    print(f"  - 跳过: {total - success_count - error_count}（已有 BLOB 图片）")
    print("\n[INFO] 图片已以 BLOB 形式保存到数据库！")
    print("[INFO] 可以通过前端 http://localhost:5173/ 查看商品图片。")

if __name__ == '__main__':
    generate_images_for_products()
