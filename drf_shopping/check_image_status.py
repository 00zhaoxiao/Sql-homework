#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
检查商品图片的存储状态
"""
import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
django.setup()

from products.models import ProductImage

print("=" * 60)
print("检查商品图片存储状态")
print("=" * 60)

images = ProductImage.objects.all()
total = images.count()
print(f"\n[INFO] 共有 {total} 张商品图片\n")

has_blob = 0
has_image = 0
has_both = 0
has_neither = 0

for img in images[:10]:  # 只检查前 10 张
    blob_exists = img.image_blob is not None and len(img.image_blob) > 0
    image_exists = img.image.name != '' and img.image.name is not None
    
    if blob_exists and image_exists:
        has_both += 1
        status = "BLOB + ImageField"
    elif blob_exists:
        has_blob += 1
        status = "BLOB only"
    elif image_exists:
        has_image += 1
        status = "ImageField only"
    else:
        has_neither += 1
        status = "No image"
    
    print(f"  ID {img.id}: {status}")
    if blob_exists:
        print(f"    - image_blob: {len(img.image_blob)} 字节")
    if image_exists:
        print(f"    - image: {img.image.name}")

print("\n" + "=" * 60)
print("统计（前 10 张图片）:")
print("=" * 60)
print(f"  - 仅有 image_blob: {has_blob}")
print(f"  - 仅有 image (ImageField): {has_image}")
print(f"  - 两者都有: {has_both}")
print(f"  - 两者都无: {has_neither}")
print(f"\n[INFO] 要查看全部 {total} 张图片，请修改脚本。")
