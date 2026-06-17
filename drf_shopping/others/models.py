from django.db import models

# Create your models here.


class Coupon(models.Model):
    """
    优惠券模型
    """
    COUPON_TYPE_CHOICES = (
        (0, '满减券'),
        (1, '折扣券'),
        (2, '无门槛券'),
    )
    
    name = models.CharField(max_length=100, verbose_name='优惠券名称')
    coupon_type = models.SmallIntegerField(choices=COUPON_TYPE_CHOICES, default=0, verbose_name='优惠券类型')
    value = models.DecimalField(max_digits=8, decimal_places=2, verbose_name='优惠额度/折扣')
    min_purchase = models.DecimalField(max_digits=8, decimal_places=2, default=0, 
                                       verbose_name='最低消费金额')
    total_count = models.IntegerField(default=0, verbose_name='发放总量')
    per_user_limit = models.IntegerField(default=1, verbose_name='每人限领')
    start_time = models.DateTimeField(verbose_name='开始时间')
    end_time = models.DateTimeField(verbose_name='结束时间')
    is_active = models.BooleanField(default=True, verbose_name='是否启用')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    
    class Meta:
        verbose_name = '优惠券'
        verbose_name_plural = verbose_name
        ordering = ['-created_time']
    
    def __str__(self):
        return self.name
    
    @property
    def status(self):
        """获取优惠券状态"""
        from django.utils import timezone
        now = timezone.now()
        if now < self.start_time:
            return '未开始'
        elif now > self.end_time:
            return '已过期'
        else:
            return '领取中'


class UserCoupon(models.Model):
    """
    用户优惠券模型
    """
    STATUS_CHOICES = (
        (0, '未使用'),
        (1, '已使用'),
        (2, '已过期'),
    )
    
    user = models.ForeignKey('users.User', on_delete=models.CASCADE, related_name='user_coupons', verbose_name='用户')
    coupon = models.ForeignKey(Coupon, on_delete=models.CASCADE, related_name='user_coupons', verbose_name='优惠券')
    status = models.SmallIntegerField(choices=STATUS_CHOICES, default=0, verbose_name='使用状态')
    get_time = models.DateTimeField(auto_now_add=True, verbose_name='领取时间')
    used_time = models.DateTimeField(null=True, blank=True, verbose_name='使用时间')
    order = models.ForeignKey('Order', null=True, blank=True, on_delete=models.SET_NULL, 
                              related_name='coupons', verbose_name='使用的订单')
    
    class Meta:
        verbose_name = '用户优惠券'
        verbose_name_plural = verbose_name
        ordering = ['-get_time']
    
    def __str__(self):
        return f'{self.user.username} - {self.coupon.name}'


class Order(models.Model):
    """
    订单模型
    """
    ORDER_STATUS_CHOICES = (
        (0, '待支付'),
        (1, '待发货'),
        (2, '待收货'),
        (3, '已完成'),
        (4, '已取消'),
        (5, '售后中'),
    )
    
    PAYMENT_METHOD_CHOICES = (
        (0, '支付宝'),
        (1, '微信'),
        (2, '银行卡'),
        (3, '余额支付'),
    )
    
    PAYMENT_STATUS_CHOICES = (
        (0, '未支付'),
        (1, '已支付'),
        (2, '支付失败'),
        (3, '退款中'),
        (4, '已退款'),
    )
    
    order_number = models.CharField(max_length=100, unique=True, verbose_name='订单编号')
    user = models.ForeignKey('users.User', on_delete=models.CASCADE, related_name='orders', verbose_name='用户')
    total_amount = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='订单总金额')
    discount_amount = models.DecimalField(max_digits=10, decimal_places=2, default=0, verbose_name='优惠金额')
    freight = models.DecimalField(max_digits=10, decimal_places=2, default=0, verbose_name='运费')
    pay_amount = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='实付金额')
    payment_method = models.SmallIntegerField(choices=PAYMENT_METHOD_CHOICES, default=0, verbose_name='支付方式')
    payment_status = models.SmallIntegerField(choices=PAYMENT_STATUS_CHOICES, default=0, verbose_name='支付状态')
    order_status = models.SmallIntegerField(choices=ORDER_STATUS_CHOICES, default=0, verbose_name='订单状态')
    
    # 收货信息
    receiver_name = models.CharField(max_length=50, verbose_name='收件人')
    receiver_phone = models.CharField(max_length=11, verbose_name='联系电话')
    receiver_address = models.CharField(max_length=200, verbose_name='收货地址')
    
    # 物流信息
    tracking_number = models.CharField(max_length=100, blank=True, verbose_name='物流单号')
    shipping_company = models.CharField(max_length=50, blank=True, verbose_name='物流公司')
    shipped_time = models.DateTimeField(null=True, blank=True, verbose_name='发货时间')
    delivered_time = models.DateTimeField(null=True, blank=True, verbose_name='签收时间')
    
    # 优惠券
    coupon = models.ForeignKey(UserCoupon, null=True, blank=True, on_delete=models.SET_NULL,
                               related_name='orders', verbose_name='使用的优惠券')
    
    # 备注
    remark = models.TextField(blank=True, verbose_name='订单备注')
    cancel_reason = models.TextField(blank=True, verbose_name='取消原因')
    
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    paid_time = models.DateTimeField(null=True, blank=True, verbose_name='支付时间')
    
    class Meta:
        verbose_name = '订单'
        verbose_name_plural = verbose_name
        ordering = ['-created_time']
        indexes = [
            models.Index(fields=['user']),
            models.Index(fields=['order_status']),
            models.Index(fields=['payment_status']),
        ]
    
    def __str__(self):
        return self.order_number


class OrderItem(models.Model):
    """
    订单项模型（订单中的具体商品）
    """
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='items', verbose_name='订单')
    product = models.ForeignKey('products.Products', on_delete=models.PROTECT, 
                                related_name='order_items', verbose_name='商品')
    product_name = models.CharField(max_length=200, verbose_name='商品名称')  # 快照信息
    product_price = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='购买时单价')
    quantity = models.IntegerField(verbose_name='购买数量')
    subtotal = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='小计金额')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    
    # 快照字段 - 商品信息
    product_sku = models.CharField(max_length=100, blank=True, verbose_name='商品规格/SKU')
    product_image = models.ImageField(upload_to='order_snapshots/', null=True, blank=True, verbose_name='商品图片')
    brand_name = models.CharField(max_length=100, blank=True, verbose_name='品牌名称')
    category_name = models.CharField(max_length=50, blank=True, verbose_name='分类名称')
    
    # 快照字段 - 卖家信息
    seller_shop_name = models.CharField(max_length=100, blank=True, verbose_name='店铺名称')
    seller_contact = models.CharField(max_length=50, blank=True, verbose_name='卖家联系方式')
    
    # 快照字段 - 优惠信息
    discount_info = models.JSONField(default=dict, blank=True, verbose_name='优惠信息')
    
    class Meta:
        verbose_name = '订单项'
        verbose_name_plural = verbose_name
    
    def __str__(self):
        return f'{self.order.order_number} - {self.product_name}'
    
    def save(self, *args, **kwargs):
        """保存时自动计算小计"""
        self.subtotal = self.product_price * self.quantity
        super().save(*args, **kwargs)



class Comment(models.Model):
    """
    评论模型
    """
    RATING_CHOICES = [
        (1, '1 星'),
        (2, '2 星'),
        (3, '3 星'),
        (4, '4 星'),
        (5, '5 星'),
    ]
    
    content = models.TextField(verbose_name="评论内容")
    rating = models.SmallIntegerField(choices=RATING_CHOICES, default=5, verbose_name='评分')
    parent = models.ForeignKey('self', null=True, blank=True, on_delete=models.CASCADE,
                               related_name='replies', verbose_name='父评论')
    user = models.ForeignKey("users.User", on_delete=models.CASCADE, verbose_name="用户")
    product = models.ForeignKey("products.Products", on_delete=models.CASCADE, 
                                related_name='comments', verbose_name="商品")
    order_item = models.ForeignKey(OrderItem, null=True, blank=True, on_delete=models.SET_NULL,
                                   related_name='comments', verbose_name='订单项')
    images = models.JSONField(default=list, blank=True, verbose_name='评论图片')
    is_visible = models.BooleanField(default=True, verbose_name='是否显示')
    is_anonymous = models.BooleanField(default=False, verbose_name='是否匿名')
    like_count = models.IntegerField(default=0, verbose_name='点赞数')
    create_time = models.DateTimeField(auto_now_add=True, verbose_name="创建时间")
    update_time = models.DateTimeField(auto_now=True, verbose_name="更新时间")
    
    class Meta:
        verbose_name = "评论"
        verbose_name_plural = verbose_name
        ordering = ['-create_time']
        indexes = [
            models.Index(fields=['product']),
            models.Index(fields=['user']),
        ]
    
    def __str__(self):
        return f'{self.user.username} 对 {self.product.name} 的评论'


class Refund(models.Model):
    """
    售后/退换货模型
    """
    REFUND_TYPE_CHOICES = (
        (0, '仅退款'),
        (1, '退货退款'),
        (2, '换货'),
    )
    
    STATUS_CHOICES = (
        (0, '待审核'),
        (1, '审核通过'),
        (2, '审核拒绝'),
        (3, '已退货'),
        (4, '已完成'),
    )
    
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='refunds', verbose_name='订单')
    order_item = models.ForeignKey(OrderItem, on_delete=models.CASCADE, related_name='refunds', 
                                   verbose_name='订单项')
    refund_type = models.SmallIntegerField(choices=REFUND_TYPE_CHOICES, default=0, verbose_name='售后类型')
    reason = models.TextField(verbose_name='申请原因')
    description = models.TextField(blank=True, verbose_name='详细描述')
    images = models.JSONField(default=list, blank=True, verbose_name='凭证图片')
    refund_amount = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='退款金额')
    status = models.SmallIntegerField(choices=STATUS_CHOICES, default=0, verbose_name='状态')
    remark = models.TextField(blank=True, verbose_name='商家备注')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='申请时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    approved_time = models.DateTimeField(null=True, blank=True, verbose_name='审核时间')
    completed_time = models.DateTimeField(null=True, blank=True, verbose_name='完成时间')
    
    class Meta:
        verbose_name = '售后'
        verbose_name_plural = verbose_name
        ordering = ['-created_time']
    
    def __str__(self):
        return f'{self.order.order_number} - 售后申请'
