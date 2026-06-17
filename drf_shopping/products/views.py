from django.shortcuts import render, get_object_or_404
from rest_framework.decorators import api_view, permission_classes
from rest_framework.response import Response
from rest_framework import status
from rest_framework.permissions import AllowAny
from django.http import HttpResponse, Http404
from .models import Products, Cart, Favorite
from django.contrib.auth import get_user_model
from rest_framework.pagination import PageNumberPagination
from drf_spectacular.utils import extend_schema

User = get_user_model()

class ProductPagination(PageNumberPagination):
    # 默认每页显示的个数
    page_size = 10
    # 允许前端通过 URL 参数动态改变每页个数，例如：?page=1&size=20
    page_size_query_param = 'size'
    # 限制前端最多只能请求多少个，防止恶意请求 ?size=10000 拖垮数据库
    max_page_size = 100


@extend_schema(
    summary='单个收藏商品加入购物车',
    description='将收藏夹中的指定商品添加到购物车',
    tags=['收藏夹'],
)
@api_view(['POST'])
def add_favorite_to_cart(request, favorite_id):
    """
    将收藏夹中的商品添加到购物车
    """
    try:
        # 获取收藏夹记录
        favorite = get_object_or_404(Favorite, id=favorite_id, user=request.user)
        
        # 检查商品是否存在
        product = favorite.product
        if product.status != 1:  # 检查是否上架
            return Response(
                {'error': '该商品已下架，无法添加到购物车'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        # 检查库存
        if product.stock <= 0:
            return Response(
                {'error': '该商品已售罄，无法添加到购物车'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        # 检查购物车中是否已有该商品
        cart_item = Cart.objects.filter(user=request.user, product=product).first()
        
        if cart_item:
            # 如果购物车中已有该商品，增加数量
            cart_item.quantity += 1
            cart_item.selected = True
            cart_item.save()
            message = '购物车中该商品数量已更新'
        else:
            # 创建新的购物车记录
            Cart.objects.create(
                user=request.user,
                product=product,
                quantity=1,
                selected=True
            )
            message = '已成功添加到购物车'
        
        # 可选：从收藏夹删除（如果需求是移动而不是复制）
        # favorite.delete()
        
        return Response({
            'message': message,
            'product_name': product.name,
            'quantity': cart_item.quantity if cart_item else 1
        }, status=status.HTTP_201_CREATED)
        
    except Exception as e:
        return Response(
            {'error': f'操作失败：{str(e)}'},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@extend_schema(
    summary='一键将所有收藏商品加入购物车',
    description='将用户收藏夹中的所有商品批量添加到购物车',
    tags=['收藏夹'],
)
@api_view(['POST'])
def add_all_favorites_to_cart(request):
    """
    一键将所有收藏夹商品添加到购物车
    """
    try:
        # 获取用户的所有收藏夹
        favorites = Favorite.objects.filter(user=request.user)
        
        if not favorites.exists():
            return Response(
                {'message': '收藏夹为空'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        added_count = 0
        failed_items = []
        
        for favorite in favorites:
            product = favorite.product
            
            # 检查商品状态和库存
            if product.status != 1:
                failed_items.append({
                    'product_name': product.name,
                    'reason': '已下架'
                })
                continue
            
            if product.stock <= 0:
                failed_items.append({
                    'product_name': product.name,
                    'reason': '已售罄'
                })
                continue
            
            # 添加到购物车
            cart_item = Cart.objects.filter(user=request.user, product=product).first()
            
            if cart_item:
                cart_item.quantity += 1
                cart_item.selected = True
                cart_item.save()
            else:
                Cart.objects.create(
                    user=request.user,
                    product=product,
                    quantity=1,
                    selected=True
                )
            
            added_count += 1
        
        return Response({
            'message': f'成功添加 {added_count} 件商品到购物车',
            'added_count': added_count,
            'failed_items': failed_items,
            'total_favorites': favorites.count()
        }, status=status.HTTP_200_OK)
        
    except Exception as e:
        return Response(
            {'error': f'操作失败：{str(e)}'},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['GET'])
@permission_classes([AllowAny])
def serve_product_image_blob(request, image_id):
    """
    提供 ProductImage 的 BLOB 图片数据
    GET /api/products/product-images/<image_id>/blob/
    """
    from .models import ProductImage
    
    try:
        img = ProductImage.objects.get(id=image_id)
    except ProductImage.DoesNotExist:
        raise Http404("Image not found")
    
    # 优先返回 image_blob（BLOB 存储）
    if img.image_blob and len(img.image_blob) > 0:
        # 检测图片类型（简单检测 JPEG/PNG）
        if img.image_blob[:2] == b'\xff\xd8':
            content_type = 'image/jpeg'
        elif img.image_blob[:8] == b'\x89PNG\r\n\x1a\n':
            content_type = 'image/png'
        else:
            content_type = 'image/jpeg'  # 默认 JPEG
        
        return HttpResponse(img.image_blob, content_type=content_type)
    
    # 如果没有 image_blob，回退到 image 字段（文件存储）
    if img.image and img.image.name:
        from django.conf import settings
        import os
        file_path = os.path.join(settings.MEDIA_ROOT, img.image.name)
        if os.path.exists(file_path):
            with open(file_path, 'rb') as f:
                data = f.read()
                # 检测图片类型
                if data[:2] == b'\xff\xd8':
                    content_type = 'image/jpeg'
                elif data[:8] == b'\x89PNG\r\n\x1a\n':
                    content_type = 'image/png'
                else:
                    content_type = 'image/jpeg'
                return HttpResponse(data, content_type=content_type)
    
    # 都没有，返回 404
    raise Http404("Image not found")
