from .models import Cart,Category,Products,ProductImage,Brand,Favorite
from rest_framework import serializers



# 1. 写入序列化器（供后台管理员创建/修改分类用）
class CategoryWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = ['name', 'parent', 'icon', 'description', 'sort_order', 'is_active']

# 2. 读取序列化器（供前端展示级联菜单用）
class CategoryReadSerializer(serializers.ModelSerializer):
    # 核心魔法：自定义字段，用于递归获取子分类
    children = serializers.SerializerMethodField()

    class Meta:
        model = Category
        fields = ['id', 'name', 'parent', 'icon', 'description', 'sort_order', 'is_active', 'children']

    def get_children(self, obj):
        # 获取当前分类下所有处于“启用”状态的子分类
        children_qs = obj.children.filter(is_active=True)
        # 递归调用自身，生成树状结构
        serializer = CategoryReadSerializer(children_qs, many=True, context=self.context)
        return serializer.data




# ================= 2. 品牌 (Brand) =================
class BrandWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Brand
        fields = ['name', 'logo', 'description', 'website', 'is_active', 'sort_order']


class BrandReadSerializer(serializers.ModelSerializer):
    class Meta:
        model = Brand
        fields = '__all__'


# ================= 3. 商品图片 (ProductImage) =================
class ProductImageWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = ProductImage
        fields = ['product', 'image', 'is_primary', 'sort_order']


class ProductImageUploadSerializer(serializers.ModelSerializer):
    """
    专门用于图片上传的序列化器
    - product 字段只读（由视图自动设置）
    - 支持单张图片上传
    """
    class Meta:
        model = ProductImage
        fields = ['id', 'image', 'is_primary', 'sort_order', 'created_time']
        read_only_fields = ['id', 'created_time']


class ProductImageReadSerializer(serializers.ModelSerializer):
    # 添加 image_blob 的 Base64 编码字段（用于 BLOB 存储展示）
    image_blob_base64 = serializers.SerializerMethodField()
    
    class Meta:
        model = ProductImage
        fields = ['id', 'image', 'image_blob_base64', 'is_primary', 'sort_order']
    
    def get_image_blob_base64(self, obj):
        """
        返回 image_blob 的 Base64 编码（如果有的话）
        """
        if obj.image_blob and len(obj.image_blob) > 0:
            import base64
            return base64.b64encode(obj.image_blob).decode('utf-8')
        return None
    
    def to_representation(self, instance):
        """
        覆盖 to_representation，让 image 字段返回 BLOB 图片的 URL（如果有的话）
        """
        data = super().to_representation(instance)
        # 如果 image_blob 有数据，覆盖 image 字段为 BLOB 服务 URL
        if instance.image_blob and len(instance.image_blob) > 0:
            # 构建 BLOB 服务 URL
            request = self.context.get('request')
            if request:
                data['image'] = request.build_absolute_uri(f'/products/product-images/{instance.id}/blob/')
            else:
                data['image'] = f'/products/product-images/{instance.id}/blob/'
        return data


# ================= 4. 商品核心 (Products) =================
class ProductsWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Products
        # 坚决剔除 seller（防止代发商品）和 sales（防止刷单）
        fields = [
            'name', 'description', 'price', 'discount_price', 'category',
            'brand', 'stock', 'warning_stock', 'status', 'is_hot',
            'is_new', 'is_recommend', 'tags', 'weight'
        ]


class ProductsReadSerializer(serializers.ModelSerializer):
    # 1. 嵌套展示：把商品的所有图片直接带出来
    images = ProductImageReadSerializer(many=True, read_only=True)

    # 2. 外键友好展示：直接拿分类和品牌的名字，而不是干巴巴的 ID
    category_name = serializers.CharField(source='category.name', read_only=True)
    brand_name = serializers.CharField(source='brand.name', read_only=True)
    status_display = serializers.CharField(source='get_status_display', read_only=True)

    # 3. 暴露模型 Property
    final_price = serializers.DecimalField(max_digits=10, decimal_places=2, read_only=True)
    is_on_sale = serializers.BooleanField(read_only=True)

    class Meta:
        model = Products
        fields = [
            'id', 'seller', 'name', 'description', 'price', 'discount_price',
            'final_price', 'is_on_sale', 'category', 'category_name',
            'brand', 'brand_name', 'stock', 'sales', 'status', 'status_display',
            'is_hot', 'is_new', 'is_recommend', 'tags', 'weight', 'images',
            'created_time', 'updated_time'
        ]


class CartWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Cart
        # 只允许前端提交商品ID、数量和选中状态
        fields = ['product', 'quantity', 'selected']


class CartReadSerializer(serializers.ModelSerializer):
    # 暴露模型 Property
    subtotal = serializers.DecimalField(max_digits=10, decimal_places=2, read_only=True)

    # 扁平化展示商品核心字段，方便前端直接渲染购物车列表
    product_name = serializers.CharField(source='product.name', read_only=True)
    product_price = serializers.DecimalField(source='product.final_price', max_digits=10, decimal_places=2,
                                             read_only=True)
    product_status = serializers.IntegerField(source='product.status', read_only=True)

    class Meta:
        model = Cart
        fields = [
            'id', 'product', 'product_name', 'product_price', 'product_status',
            'quantity', 'selected', 'subtotal', 'created_time'
        ]


class FavoriteWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Favorite
        # 收藏只需要传商品ID
        fields = ['product']


class FavoriteReadSerializer(serializers.ModelSerializer):
    # 同样带出商品基础信息
    product_name = serializers.CharField(source='product.name', read_only=True)
    product_price = serializers.DecimalField(source='product.final_price', max_digits=10, decimal_places=2,
                                             read_only=True)

    class Meta:
        model = Favorite
        fields = ['id', 'product', 'product_name', 'product_price', 'created_time']