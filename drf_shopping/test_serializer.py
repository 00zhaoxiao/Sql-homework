#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
测试 ProductImageReadSerializer 是否返回 image_blob_base64 字段
"""
import os
import django
import sys

# 设置控制台输出为 UTF-8（Windows）
if sys.platform == 'win32':
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8')

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
django.setup()

from products.models import ProductImage
from products.serializers import ProductImageReadSerializer

print("=" * 70)
print("测试 ProductImageReadSerializer")
print("=" * 70)

# 获取第一个 ProductImage
img = ProductImage.objects.first()

if img is None:
    print("\n[ERROR] 没有找到 ProductImage 记录！")
    sys.exit(1)

print(f"\n[INFO] 测试 ProductImage ID={img.id}")
print(f"  - 是否有 image_blob: {img.image_blob is not None and len(img.image_blob) > 0}")
if img.image_blob:
    print(f"  - image_blob 大小: {len(img.image_blob)} 字节")

# 序列化
print(f"\n[INFO] 正在序列化...")
serializer = ProductImageReadSerializer(img, context={'request': None})
data = serializer.data

print(f"\n[INFO] 序列化结果（字段列表）：")
for key in data.keys():
    print(f"  - {key}")

print(f"\n[INFO] 检查 image_blob_base64 字段：")
if 'image_blob_base64' in data:
    val = data['image_blob_base64']
    if val is not None:
        print(f"  ✅ image_blob_base64 字段存在！")
        print(f"  - 类型: {type(val).__name__}")
        print(f"  - 长度: {len(val)} 字符")
        print(f"  - 前 50 字符: {val[:50]}...")
    else:
        print(f"  ⚠️  image_blob_base64 字段存在，但值为 None")
else:
    print(f"  ❌ image_blob_base64 字段不存在！")
    print(f"  [ERROR] 序列化器没有返回 image_blob_base64 字段！")
    print(f"  [FIX] 请检查 products/serializers.py 中的 ProductImageReadSerializer")

print("\n" + "=" * 70)
print("测试完成")
print("=" * 70)
