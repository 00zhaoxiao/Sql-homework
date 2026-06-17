from rest_framework import viewsets, status
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from .permissions import IsActiveSeller,IsAdminOrReadOnly
from .models import  Products, Cart, Favorite, Category, Brand, ProductImage
from rest_framework.filters import SearchFilter, OrderingFilter
from django_filters.rest_framework import DjangoFilterBackend
from .filters import ProductFilter
from .serializers import (
    ProductsReadSerializer, ProductsWriteSerializer,
    CartReadSerializer, CartWriteSerializer,
    FavoriteReadSerializer, FavoriteWriteSerializer,
    CategoryReadSerializer, CategoryWriteSerializer,
    BrandReadSerializer, BrandWriteSerializer,
    ProductImageUploadSerializer
)
from .views import ProductPagination
from drf_spectacular.utils import extend_schema_view, extend_schema


# ================= 1. 基础数据视图 (分类、品牌) =================
@extend_schema_view(
    list=extend_schema(tags=['商品分类与品牌'], summary='获取分类列表'),
    retrieve=extend_schema(tags=['商品分类与品牌'], summary='获取分类详情'),
    create=extend_schema(tags=['商品分类与品牌'], summary='创建分类（管理员）'),
    update=extend_schema(tags=['商品分类与品牌'], summary='更新分类'),
    partial_update=extend_schema(tags=['商品分类与品牌'], summary='部分更新分类'),
    destroy=extend_schema(tags=['商品分类与品牌'], summary='删除分类'),
)
class CategoryViewSet(viewsets.ModelViewSet):
    queryset = Category.objects.all()
    permission_classes = [IsAdminOrReadOnly]  # 顾客只能看，管理员能改

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return CategoryWriteSerializer
        return CategoryReadSerializer


@extend_schema_view(
    list=extend_schema(tags=['商品分类与品牌'], summary='获取品牌列表'),
    retrieve=extend_schema(tags=['商品分类与品牌'], summary='获取品牌详情'),
    create=extend_schema(tags=['商品分类与品牌'], summary='创建品牌（管理员）'),
    update=extend_schema(tags=['商品分类与品牌'], summary='更新品牌'),
    partial_update=extend_schema(tags=['商品分类与品牌'], summary='部分更新品牌'),
    destroy=extend_schema(tags=['商品分类与品牌'], summary='删除品牌'),
)
class BrandViewSet(viewsets.ModelViewSet):
    queryset = Brand.objects.all()
    permission_classes = [IsAdminOrReadOnly]

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return BrandWriteSerializer
        return BrandReadSerializer




# ================= 3. 卖家商品管理视图 =================
@extend_schema_view(
    list=extend_schema(tags=['卖家商品管理'], summary='查看我的商品列表'),
    retrieve=extend_schema(tags=['卖家商品管理'], summary='查看商品详情'),
    create=extend_schema(tags=['卖家商品管理'], summary='发布新商品'),
    update=extend_schema(tags=['卖家商品管理'], summary='更新商品信息'),
    partial_update=extend_schema(tags=['卖家商品管理'], summary='部分更新商品'),
    destroy=extend_schema(tags=['卖家商品管理'], summary='删除商品'),
)
class ProductsViewSet(viewsets.ModelViewSet):
    permission_classes = [IsActiveSeller]

    def get_queryset(self):
        return Products.objects.filter(seller=self.request.user.seller_profile)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return ProductsWriteSerializer
        return ProductsReadSerializer

    def perform_create(self, serializer):
        serializer.save(seller=self.request.user.seller_profile)

    @extend_schema(
        tags=['卖家商品管理'],
        summary='上传商品图片',
        description='为指定商品上传图片，支持设置是否为主图和排序',
        request={
            'multipart/form-data': ProductImageUploadSerializer
        },
        responses={
            201: ProductImageUploadSerializer,
            400: {'description': '请求参数错误'},
            403: {'description': '无权限操作此商品'},
            404: {'description': '商品不存在'}
        }
    )
    def upload_image(self, request, pk=None):
        """
        为商品上传图片
        - 只能为自己店铺的商品上传图片
        - 支持设置 is_primary（是否主图）和 sort_order（排序）
        - 如果设置为主图，会自动取消该商品其他图片的主图标记
        """
        product = self.get_object()  # 自动检查权限（通过 get_queryset）
        
        serializer = ProductImageUploadSerializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        
        is_primary = serializer.validated_data.get('is_primary', False)
        
        # 如果设置为主图，先取消该商品其他图片的主图标记
        if is_primary:
            ProductImage.objects.filter(product=product, is_primary=True).update(is_primary=False)
        
        # 保存图片，自动关联商品
        image_instance = serializer.save(product=product)
        
        return Response(
            ProductImageUploadSerializer(image_instance).data,
            status=status.HTTP_201_CREATED
        )

    @extend_schema(
        tags=['卖家商品管理'],
        summary='批量上传商品图片',
        description='一次性为商品上传多张图片',
        request={
            'multipart/form-data': {
                'type': 'object',
                'properties': {
                    'images': {
                        'type': 'array',
                        'items': {'type': 'string', 'format': 'binary'},
                        'description': '图片文件数组'
                    },
                    'is_primary': {
                        'type': 'boolean',
                        'description': '第一张是否设为主图',
                        'default': True
                    }
                }
            }
        },
        responses={
            201: {'description': '批量上传成功'},
            400: {'description': '请求参数错误'},
            403: {'description': '无权限操作此商品'}
        }
    )
    def upload_images_batch(self, request, pk=None):
        """
        批量上传商品图片
        - 接收多个图片文件
        - 可指定第一张是否为主图
        """
        product = self.get_object()  # 自动检查权限
        
        images = request.FILES.getlist('images')
        if not images:
            return Response(
                {'error': '请至少上传一张图片'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        is_primary_first = request.data.get('is_primary', 'true').lower() == 'true'
        uploaded_images = []
        
        for index, image_file in enumerate(images):
            # 只有第一张图片可以设置为主图（如果指定）
            is_primary = is_primary_first and (index == 0)
            
            # 如果设置为主图，先取消其他图片的主图标记
            if is_primary:
                ProductImage.objects.filter(product=product, is_primary=True).update(is_primary=False)
            
            # 创建图片记录
            image_instance = ProductImage.objects.create(
                product=product,
                image=image_file,
                is_primary=is_primary,
                sort_order=index
            )
            uploaded_images.append(ProductImageUploadSerializer(image_instance).data)
        
        return Response({
            'message': f'成功上传 {len(uploaded_images)} 张图片',
            'images': uploaded_images
        }, status=status.HTTP_201_CREATED)

    @extend_schema(
        tags=['卖家商品管理'],
        summary='删除商品图片',
        description='删除商品的指定图片',
        responses={
            204: {'description': '删除成功'},
            403: {'description': '无权限操作此图片'},
            404: {'description': '图片不存在'}
        }
    )
    def delete_image(self, request, pk=None, image_id=None):
        """
        删除商品的指定图片
        - 只能删除自己商品的照片
        """
        product = self.get_object()  # 自动检查权限
        
        try:
            image = ProductImage.objects.get(id=image_id, product=product)
        except ProductImage.DoesNotExist:
            return Response(
                {'error': '图片不存在或无权删除'},
                status=status.HTTP_404_NOT_FOUND
            )
        
        image.delete()
        return Response(
            {'message': '图片删除成功'},
            status=status.HTTP_204_NO_CONTENT
        )


# ================= 4. 买家购物数据视图 (购物车、收藏夹) =================
@extend_schema_view(
    list=extend_schema(tags=['购物车'], summary='查看购物车列表'),
    retrieve=extend_schema(tags=['购物车'], summary='查看购物车项详情'),
    create=extend_schema(tags=['购物车'], summary='添加到购物车'),
    update=extend_schema(tags=['购物车'], summary='更新购物车商品'),
    partial_update=extend_schema(tags=['购物车'], summary='部分更新购物车'),
    destroy=extend_schema(tags=['购物车'], summary='删除购物车商品'),
)
class CartViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Cart.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return CartWriteSerializer
        return CartReadSerializer

    def create(self, request, *args, **kwargs):
        """重写创建方法，实现购物车累加逻辑"""
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        product = serializer.validated_data['product']
        quantity = serializer.validated_data.get('quantity', 1)

        cart_item = Cart.objects.filter(user=request.user, product=product).first()

        if cart_item:
            cart_item.quantity += quantity
            cart_item.save()
            return Response(CartReadSerializer(cart_item).data, status=status.HTTP_200_OK)
        else:
            serializer.save(user=request.user)
            return Response(CartReadSerializer(serializer.instance).data, status=status.HTTP_201_CREATED)


@extend_schema_view(
    list=extend_schema(tags=['收藏夹'], summary='查看我的收藏列表'),
    retrieve=extend_schema(tags=['收藏夹'], summary='查看收藏详情'),
    create=extend_schema(tags=['收藏夹'], summary='收藏/取消收藏（Toggle）'),
    update=extend_schema(tags=['收藏夹'], summary='更新收藏'),
    partial_update=extend_schema(tags=['收藏夹'], summary='部分更新收藏'),
    destroy=extend_schema(tags=['收藏夹'], summary='取消收藏'),
)
class FavoriteViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Favorite.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return FavoriteWriteSerializer
        return FavoriteReadSerializer

    def create(self, request, *args, **kwargs):
        """重写创建方法，实现收藏/取消收藏的 Toggle 逻辑"""
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        product = serializer.validated_data['product']
        favorite_item = Favorite.objects.filter(user=request.user, product=product).first()

        if favorite_item:
            favorite_item.delete()
            return Response({'detail': '已取消收藏', 'is_favorited': False}, status=status.HTTP_200_OK)
        else:
            serializer.save(user=request.user)
            response_data = FavoriteReadSerializer(serializer.instance).data
            response_data.update({'detail': '收藏成功', 'is_favorited': True})
            return Response(response_data, status=status.HTTP_201_CREATED)


@extend_schema_view(
    list=extend_schema(tags=['公共商品浏览'], summary='浏览商品列表（支持搜索、筛选、排序）'),
    retrieve=extend_schema(tags=['公共商品浏览'], summary='查看商品详情'),
)
class PublicProductViewSet(viewsets.ReadOnlyModelViewSet):
    """
    买家端的商品列表与详情视图
    """
    # 基础查询集：只暴露上架状态的商品
    queryset = Products.objects.filter(status=1)
    serializer_class = ProductsReadSerializer
    permission_classes = []  # 所有人均可访问

    # 1. 装配分页器
    pagination_class = ProductPagination

    # 2. 装配三大检索组件
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_class = ProductFilter
    search_fields = ['name', 'description', 'tags']
    ordering_fields = ['price', 'sales', 'created_time']
    ordering = ['-created_time']