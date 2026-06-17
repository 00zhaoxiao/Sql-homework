from django.db import models

# Create your models here.

class Category(models.Model):
    """
    商品分类模型（支持 BLOB 存储）
    """
    name = models.CharField(max_length=50, unique=True, verbose_name='分类名称')
    parent = models.ForeignKey('self', null=True, blank=True, on_delete=models.CASCADE, 
                               related_name='children', verbose_name='父分类')
    icon = models.ImageField(upload_to='category_icons/', null=True, blank=True, verbose_name='图标')  # 保留原字段（可选）
    icon_blob = models.BinaryField(null=True, blank=True, verbose_name='图标二进制数据')  # 新增 BLOB 字段
    description = models.TextField(blank=True, verbose_name='描述')
    sort_order = models.IntegerField(default=0, verbose_name='排序顺序')
    is_active = models.BooleanField(default=True, verbose_name='是否启用')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    
    class Meta:
        verbose_name = '商品分类'
        verbose_name_plural = verbose_name
        ordering = ['sort_order']
    
    def __str__(self):
        return self.name


class Brand(models.Model):
    """
    品牌模型（支持 BLOB 存储）
    """
    name = models.CharField(max_length=100, unique=True, verbose_name='品牌名称')
    logo = models.ImageField(upload_to='brands/', null=True, blank=True, verbose_name='品牌 Logo')  # 保留原字段（可选）
    logo_blob = models.BinaryField(null=True, blank=True, verbose_name='Logo 二进制数据')  # 新增 BLOB 字段
    description = models.TextField(blank=True, verbose_name='品牌描述')
    website = models.URLField(blank=True, verbose_name='官方网站')
    is_active = models.BooleanField(default=True, verbose_name='是否启用')
    sort_order = models.IntegerField(default=0, verbose_name='排序顺序')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    
    class Meta:
        verbose_name = '品牌'
        verbose_name_plural = verbose_name
        ordering = ['sort_order']
    
    def __str__(self):
        return self.name


class ProductImage(models.Model):
    """
    商品图片模型（支持 BLOB 存储）
    """
    product = models.ForeignKey('Products', on_delete=models.CASCADE, related_name='images', verbose_name='商品')
    image = models.ImageField(upload_to='products/', verbose_name='图片', null=True, blank=True)  # 保留原字段（可选）
    image_blob = models.BinaryField(null=True, blank=True, verbose_name='图片二进制数据')  # 新增 BLOB 字段
    is_primary = models.BooleanField(default=False, verbose_name='是否主图')
    sort_order = models.IntegerField(default=0, verbose_name='排序顺序')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    
    class Meta:
        verbose_name = '商品图片'
        verbose_name_plural = verbose_name
        ordering = ['-is_primary', 'sort_order']
    
    def __str__(self):
        return f'{self.product.name} - 图片{self.id}'


class Products(models.Model):
    """
    商品模型
    """
    STATUS_CHOICES = (
        (0, '下架'),
        (1, '上架'),
        (2, '售罄'),
    )
    
    seller = models.ForeignKey('users.SellerProfile', on_delete=models.CASCADE, 
                               related_name='products', verbose_name='卖家')
    name = models.CharField(max_length=200, verbose_name='商品名称')
    description = models.TextField(verbose_name='商品描述')
    price = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='原价')
    discount_price = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True, 
                                         verbose_name='折扣价')
    category = models.ForeignKey(Category, on_delete=models.SET_NULL, null=True, blank=True,
                                 related_name='products', verbose_name='分类')
    brand = models.ForeignKey(Brand, on_delete=models.SET_NULL, null=True, blank=True,
                              related_name='products', verbose_name='品牌')
    stock = models.IntegerField(default=0, verbose_name='库存数量')
    warning_stock = models.IntegerField(default=10, verbose_name='库存预警值')
    sales = models.IntegerField(default=0, verbose_name='销量')
    status = models.SmallIntegerField(choices=STATUS_CHOICES, default=1, verbose_name='上架状态')
    is_hot = models.BooleanField(default=False, verbose_name='是否热卖')
    is_new = models.BooleanField(default=False, verbose_name='是否新品')
    is_recommend = models.BooleanField(default=False, verbose_name='是否推荐')
    tags = models.CharField(max_length=200, blank=True, verbose_name='标签')
    weight = models.DecimalField(max_digits=8, decimal_places=2, null=True, blank=True, verbose_name='重量')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    
    class Meta:
        verbose_name = '商品'
        verbose_name_plural = verbose_name
        ordering = ['-created_time']
        indexes = [
            models.Index(fields=['category']),
            models.Index(fields=['status']),
            models.Index(fields=['-sales']),
        ]
    
    def __str__(self):
        return self.name
    
    @property
    def final_price(self):
        """获取最终价格（优先使用折扣价）"""
        return self.discount_price if self.discount_price else self.price
    
    @property
    def is_on_sale(self):
        """判断是否有折扣"""
        return self.discount_price is not None and self.discount_price < self.price


class Cart(models.Model):
    """
    购物车模型
    """
    user = models.ForeignKey('users.User', on_delete=models.CASCADE, related_name='carts', verbose_name='用户')
    product = models.ForeignKey(Products, on_delete=models.CASCADE, related_name='carts', verbose_name='商品')
    quantity = models.PositiveIntegerField(default=1, verbose_name='购买数量')
    selected = models.BooleanField(default=True, verbose_name='是否选中')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    
    class Meta:
        verbose_name = '购物车'
        verbose_name_plural = verbose_name
        unique_together = ['user', 'product']
        ordering = ['-created_time']
    
    def __str__(self):
        return f'{self.user.username} - {self.product.name}'
    
    @property
    def subtotal(self):
        """计算小计金额"""
        return self.quantity * self.product.final_price


class Favorite(models.Model):
    """
    收藏夹模型
    """
    user = models.ForeignKey('users.User', on_delete=models.CASCADE, related_name='favorites', verbose_name='用户')
    product = models.ForeignKey(Products, on_delete=models.CASCADE, related_name='favorites', verbose_name='商品')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='收藏时间')
    
    class Meta:
        verbose_name = '收藏'
        verbose_name_plural = verbose_name
        unique_together = ['user', 'product']
        ordering = ['-created_time']
    
    def __str__(self):
        return f'{self.user.username} 收藏了 {self.product.name}'