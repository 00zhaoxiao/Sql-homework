from rest_framework import serializers
from .models import Coupon, UserCoupon
from .models import Order, OrderItem
from .models import Comment, Refund


# ================= 1. 优惠券模板 (Coupon) =================
class CouponWriteSerializer(serializers.ModelSerializer):
    """供管理员/卖家发布或修改优惠券使用"""

    class Meta:
        model = Coupon
        fields = [
            'name', 'coupon_type', 'value', 'min_purchase',
            'total_count', 'per_user_limit', 'start_time',
            'end_time', 'is_active'
        ]


class CouponReadSerializer(serializers.ModelSerializer):
    """供买家在领券中心查看可用优惠券使用"""
    coupon_type_display = serializers.CharField(source='get_coupon_type_display', read_only=True)
    # 暴露模型中的 @property，前端可以直接显示“领取中”或“已过期”
    status = serializers.CharField(read_only=True)

    class Meta:
        model = Coupon
        fields = [
            'id', 'name', 'coupon_type', 'coupon_type_display', 'value',
            'min_purchase', 'total_count', 'per_user_limit', 'start_time',
            'end_time', 'is_active', 'status', 'created_time'
        ]


# ================= 2. 用户领取的优惠券 (UserCoupon) =================
class UserCouponWriteSerializer(serializers.ModelSerializer):
    """供买家领券时使用"""

    class Meta:
        model = UserCoupon
        # 防御性编程：买家领券时，只需（也只能）提交想要领取的 coupon ID
        # user 交给后端绑定，status、时间、order 均由系统自动维护
        fields = ['coupon']


class UserCouponReadSerializer(serializers.ModelSerializer):
    """供买家在“我的优惠券”列表查看使用"""
    status_display = serializers.CharField(source='get_status_display', read_only=True)

    # 核心：扁平化展示关联的 Coupon 信息，方便前端直接画出优惠券卡片 UI
    coupon_name = serializers.CharField(source='coupon.name', read_only=True)
    coupon_value = serializers.DecimalField(source='coupon.value', max_digits=8, decimal_places=2, read_only=True)
    min_purchase = serializers.DecimalField(source='coupon.min_purchase', max_digits=8, decimal_places=2,
                                            read_only=True)
    coupon_type = serializers.IntegerField(source='coupon.coupon_type', read_only=True)
    coupon_type_display = serializers.CharField(source='coupon.get_coupon_type_display', read_only=True)
    end_time = serializers.DateTimeField(source='coupon.end_time', read_only=True)

    class Meta:
        model = UserCoupon
        fields = [
            'id', 'coupon', 'coupon_name', 'coupon_value', 'min_purchase',
            'coupon_type', 'coupon_type_display', 'end_time',
            'status', 'status_display', 'get_time', 'used_time', 'order'
        ]





# 假设 Address 模型在 users app 中，实际请按你的项目路径导入
# from users.models import Address

# ================= 1. 订单项 (OrderItem) =================
class OrderItemReadSerializer(serializers.ModelSerializer):
    """供买家查看订单详情时，展示购买的商品快照"""

    class Meta:
        model = OrderItem
        # 展示所有快照信息
        fields = [
            'id', 'product', 'product_name', 'product_price', 'quantity',
            'subtotal', 'product_sku', 'product_image', 'brand_name',
            'category_name', 'seller_shop_name', 'seller_contact'
        ]


# 注意：OrderItem 不需要 WriteSerializer，因为订单项绝不允许前端直接创建。
# 它是后端在处理订单创建时，通过遍历购物车在底层自动生成的。


# ================= 2. 订单 (Order) =================
class OrderReadSerializer(serializers.ModelSerializer):
    """供买家查看我的订单列表/详情时使用"""
    # 嵌套展示：一个订单包含多个商品项
    items = OrderItemReadSerializer(many=True, read_only=True)

    # 状态翻译
    order_status_display = serializers.CharField(source='get_order_status_display', read_only=True)
    payment_method_display = serializers.CharField(source='get_payment_method_display', read_only=True)
    payment_status_display = serializers.CharField(source='get_payment_status_display', read_only=True)

    class Meta:
        model = Order
        fields = [
            'id', 'order_number', 'total_amount', 'discount_amount', 'freight',
            'pay_amount', 'payment_method', 'payment_method_display',
            'payment_status', 'payment_status_display', 'order_status',
            'order_status_display', 'receiver_name', 'receiver_phone',
            'receiver_address', 'tracking_number', 'shipping_company',
            'shipped_time', 'delivered_time', 'remark', 'cancel_reason',
            'created_time', 'paid_time', 'items'
        ]


class OrderWriteSerializer(serializers.ModelSerializer):
    """
    供买家“提交订单”时使用
    核心防御：只接收极少量的控制字段，金额全部由后端计算！
    """
    # 这是一个虚拟字段（write_only），数据库里没有，但前端必须传
    # 后端拿到这个 ID 后，会去查出具体的姓名/电话/地址，并填入 Order 对应的字段中
    address_id = serializers.IntegerField(write_only=True, help_text="收货地址ID")

    class Meta:
        model = Order
        # 前端【仅允许】提交以下 4 个字段
        fields = ['address_id', 'payment_method', 'coupon', 'remark']





# ================= 1. 评论 (Comment) =================
class CommentWriteSerializer(serializers.ModelSerializer):
    """供买家收货后发表评价使用"""

    class Meta:
        model = Comment
        # 允许前端提交的字段。
        # 绝对不能暴露 user（后台绑定）、like_count（防刷赞）、is_visible（防绕过审核）
        fields = [
            'product', 'order_item', 'content', 'rating',
            'parent', 'images', 'is_anonymous'
        ]


class CommentReadSerializer(serializers.ModelSerializer):
    """供商品详情页展示评论列表使用"""
    # 嵌套显示回复（实现盖楼效果）
    replies = serializers.SerializerMethodField()
    # 动态处理用户名显示（处理匿名逻辑）
    username = serializers.SerializerMethodField()
    rating_display = serializers.CharField(source='get_rating_display', read_only=True)

    class Meta:
        model = Comment
        fields = [
            'id', 'username', 'content', 'rating', 'rating_display',
            'images', 'is_anonymous', 'like_count', 'create_time', 'replies'
        ]

    def get_username(self, obj):
        """核心逻辑：如果选择了匿名，则脱敏处理"""
        if obj.is_anonymous:
            # 返回类似 "张***三" 或干脆 "匿名用户"
            return "匿名用户"
        return obj.user.username  # 假设你的 User 模型有 username 字段

    def get_replies(self, obj):
        """递归获取所有可见的子评论"""
        replies_qs = obj.replies.filter(is_visible=True)
        if replies_qs.exists():
            return CommentReadSerializer(replies_qs, many=True, context=self.context).data
        return []


# ================= 2. 售后/退款 (Refund) =================
class RefundWriteSerializer(serializers.ModelSerializer):
    """供买家申请售后使用"""

    class Meta:
        model = Refund
        # 买家只能提交申请资料。
        # 绝对不能暴露 status（防直接把状态改成退款完成）、remark（商家备注）
        fields = [
            'order', 'order_item', 'refund_type', 'reason',
            'description', 'images', 'refund_amount'
        ]

    def validate(self, data):
        """
        核心业务防御：退款金额校验
        防止恶意买家花 100 块钱买的东西，申请退款 10000 块钱
        """
        order_item = data.get('order_item')
        refund_amount = data.get('refund_amount')

        # 校验：申请退款的金额，绝对不能超过该商品购买时的小计金额
        if refund_amount > order_item.subtotal:
            raise serializers.ValidationError({
                "refund_amount": f"退款金额不能超过商品实际支付金额（{order_item.subtotal}元）"
            })
        return data


class RefundReadSerializer(serializers.ModelSerializer):
    """供买家/卖家查看售后进度使用"""
    refund_type_display = serializers.CharField(source='get_refund_type_display', read_only=True)
    status_display = serializers.CharField(source='get_status_display', read_only=True)

    # 带出商品名称和图片，方便前端画出退款列表的卡片 UI
    product_name = serializers.CharField(source='order_item.product_name', read_only=True)
    product_image = serializers.ImageField(source='order_item.product_image', read_only=True)

    class Meta:
        model = Refund
        fields = [
            'id', 'order', 'order_item', 'product_name', 'product_image',
            'refund_type', 'refund_type_display', 'reason', 'description',
            'images', 'refund_amount', 'status', 'status_display', 'remark',
            'created_time', 'approved_time', 'completed_time'
        ]







