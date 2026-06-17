#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
为所有商品生成符合描述的图片（BLOB 存储）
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

from products.models import Products, ProductImage, Category
from users.models import User, SellerProfile
from PIL import Image, ImageDraw, ImageFont
import io

def create_product_image(product_name, width=800, height=600):
    """
    根据商品名称创建一张图片
    使用商品名称作为图片文字，并根据名称生成不同的背景颜色
    """
    # 根据商品名称生成稳定的颜色（使用哈希）
    color_seed = hash(product_name) % 360
    import colorsys
    
    # 使用 HSL 转 RGB 生成美观的颜色
    h = color_seed / 360.0
    s = 0.5
    l = 0.7
    r, g, b = [int(x * 255) for x in colorsys.hls_to_rgb(h, l, s)]
    
    # 创建图片
    img = Image.new('RGB', (width, height), color=(r, g, b))
    draw = ImageDraw.Draw(img)
    
    # 尝试使用系统字体
    try:
        # Windows 字体路径
        font_paths = [
            'C:/Windows/Fonts/msyh.ttc',  # 微软雅黑
            'C:/Windows/Fonts/simhei.ttf',  # 黑体
            'C:/Windows/Fonts/simsun.ttc',  # 宋体
        ]
        font = None
        for font_path in font_paths:
            if os.path.exists(font_path):
                font = ImageFont.truetype(font_path, 40)
                break
        if font is None:
            font = ImageFont.load_default()
    except:
        font = ImageFont.load_default()
    
    # 在图片上绘制商品名称
    text = product_name
    
    # 获取文字边界框以居中显示
    try:
        bbox = draw.textbbox((0, 0), text, font=font)
        text_width = bbox[2] - bbox[0]
        text_height = bbox[3] - bbox[1]
    except:
        text_width = len(text) * 20
        text_height = 40
    
    x = (width - text_width) / 2
    y = (height - text_height) / 2
    
    # 绘制文字（黑色）
    draw.text((x, y), text, fill=(0, 0, 0), font=font)
    
    # 添加装饰性边框
    draw.rectangle([20, 20, width-20, height-20], outline=(255, 255, 255), width=5)
    
    # 转换为字节流
    buffer = io.BytesIO()
    img.save(buffer, format='JPEG', quality=85)
    image_data = buffer.getvalue()
    
    return image_data

def add_images_to_all_products():
    """
    为所有商品添加图片
    """
    print("=" * 60)
    print("开始为商品生成图片（BLOB 存储）")
    print("=" * 60)
    
    products = Products.objects.all()
    total = products.count()
    print(f"\n[INFO] 共有 {total} 个商品待处理\n")
    
    success_count = 0
    skip_count = 0
    error_count = 0
    
    for index, product in enumerate(products, 1):
        try:
            # 检查是否已有图片
            existing_images = ProductImage.objects.filter(product=product).count()
            if existing_images > 0:
                print(f"[{index}/{total}] 跳过（已有 {existing_images} 张图片）: {product.name}")
                skip_count += 1
                continue
            
            # 生成图片
            print(f"[{index}/{total}] 生成图片: {product.name} ... ", end='')
            image_data = create_product_image(product.name)
            
            # 保存到数据库
            product_image = ProductImage.objects.create(
                product=product,
                image_blob=image_data,
                is_primary=True,
                sort_order=0
            )
            
            print(f"✅ 成功（{len(image_data)} 字节）")
            success_count += 1
            
        except Exception as e:
            print(f"❌ 失败: {e}")
            error_count += 1
    
    print("\n" + "=" * 60)
    print("图片生成完成！")
    print("=" * 60)
    print(f"\n[SUMMARY] 处理 summary:")
    print(f"  - 总数: {total}")
    print(f"  - 成功: {success_count}")
    print(f"  - 跳过: {skip_count}（已有图片）")
    print(f"  - 失败: {error_count}")
    print("\n[INFO] 图片已以 BLOB 形式保存到数据库！")
    print("[INFO] 可以通过前端或管理后台查看商品图片。")

if __name__ == '__main__':
    add_images_to_all_products()
