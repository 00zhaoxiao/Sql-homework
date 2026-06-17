from rest_framework import viewsets, status
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated, IsAuthenticatedOrReadOnly
from rest_framework.decorators import action
from django.utils import timezone
import time
import random
from django.db import transaction
from products.models import Cart, Products
from .models import Coupon, UserCoupon, Order, OrderItem, Comment, Refund
from .serializers import (
    CouponReadSerializer, CouponWriteSerializer,
    UserCouponReadSerializer, UserCouponWriteSerializer,
    OrderItemReadSerializer,
    OrderReadSerializer, OrderWriteSerializer,
    CommentReadSerializer,CommentWriteSerializer,
    RefundReadSerializer, RefundWriteSerializer,
)
# 假设你在之前定义了 IsAdminOrReadOnly 权限类
from .permissions import IsAdminOrReadOnly
from drf_spectacular.utils import extend_schema_view, extend_schema


# ================= 1. 领券中心视图 (Coupon) =================
@extend_schema_view(
    list=extend_schema(tags=['优惠券中心'], summary='查看可领取的优惠券'),
    retrieve=extend_schema(tags=['优惠券中心'], summary='查看优惠券详情'),
    create=extend_schema(tags=['优惠券中心'], summary='创建优惠券（管理员）'),
    update=extend_schema(tags=['优惠券中心'], summary='更新优惠券'),
    partial_update=extend_schema(tags=['优惠券中心'], summary='部分更新优惠券'),
    destroy=extend_schema(tags=['优惠券中心'], summary='删除优惠券'),
)
class CouponViewSet(viewsets.ModelViewSet):
    """
    优惠券模板视图：
    普通用户只能看（展示在领券中心），管理员可以增删改
    """
    queryset = Coupon.objects.all()
    permission_classes = [IsAdminOrReadOnly]

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return CouponWriteSerializer
        return CouponReadSerializer


# ================= 2. 用户领券与我的优惠券视图 (UserCoupon) =================
@extend_schema_view(
    list=extend_schema(tags=['我的优惠券'], summary='查看我的优惠券列表'),
    retrieve=extend_schema(tags=['我的优惠券'], summary='查看优惠券详情'),
    create=extend_schema(tags=['我的优惠券'], summary='领取优惠券'),
    update=extend_schema(tags=['我的优惠券'], summary='更新优惠券状态'),
    partial_update=extend_schema(tags=['我的优惠券'], summary='部分更新'),
    destroy=extend_schema(tags=['我的优惠券'], summary='删除优惠券'),
)
class UserCouponViewSet(viewsets.ModelViewSet):
    """
    用户优惠券视图：
    查看我的优惠券列表、执行领券动作
    """
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        # 数据隔离：只能看自己领到的券
        return UserCoupon.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return UserCouponWriteSerializer
        return UserCouponReadSerializer

    def create(self, request, *args, **kwargs):
        """核心业务逻辑：拦截与抢券"""
        # 1. 基础校验（确保传了 coupon ID）
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        coupon = serializer.validated_data['coupon']
        user = request.user
        now = timezone.now()

        # 2. 【拦截器 1】：状态与时间校验
        if not coupon.is_active:
            return Response({'detail': '该优惠券已被停用'}, status=status.HTTP_400_BAD_REQUEST)
        if now < coupon.start_time:
            return Response({'detail': '该活动尚未开始'}, status=status.HTTP_400_BAD_REQUEST)
        if now > coupon.end_time:
            return Response({'detail': '该活动已结束'}, status=status.HTTP_400_BAD_REQUEST)

        # 3. 【拦截器 2】：每人限领数量校验
        user_claimed_count = UserCoupon.objects.filter(user=user, coupon=coupon).count()
        if user_claimed_count >= coupon.per_user_limit:
            return Response({'detail': f'每人限领 {coupon.per_user_limit} 张，您已达上限'},
                            status=status.HTTP_400_BAD_REQUEST)

        # 4. 【拦截器 3】：总库存校验与发放（开启数据库事务，防止并发超发）
        with transaction.atomic():
            # 统计已经被领走的数量
            total_claimed = UserCoupon.objects.filter(coupon=coupon).count()

            if total_claimed >= coupon.total_count:
                return Response({'detail': '手慢了，优惠券已被抢光啦'}, status=status.HTTP_400_BAD_REQUEST)

            # 所有校验通过，真正写入数据库，发放优惠券
            user_coupon = UserCoupon.objects.create(user=user, coupon=coupon)

        # 5. 返回成功响应（使用 ReadSerializer 带出完整卡片信息）
        read_serializer = UserCouponReadSerializer(user_coupon)
        return Response(read_serializer.data, status=status.HTTP_201_CREATED)


@extend_schema_view(
    list=extend_schema(tags=['订单管理'], summary='查看我的订单列表'),
    retrieve=extend_schema(tags=['订单管理'], summary='查看订单详情'),
    create=extend_schema(tags=['订单管理'], summary='提交订单（下单）'),
    update=extend_schema(tags=['订单管理'], summary='更新订单'),
    partial_update=extend_schema(tags=['订单管理'], summary='部分更新订单'),
    destroy=extend_schema(tags=['订单管理'], summary='删除订单'),
)
class OrderViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        # 数据隔离：买家只能看自己的订单
        return Order.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return OrderWriteSerializer
        return OrderReadSerializer

    @action(detail=True, methods=['post'], permission_classes=[IsAuthenticated])
    def pay(self, request, pk=None):
        """
        模拟支付接口
        POST /others/api/orders/{id}/pay/
        """
        order = self.get_object()

        # 1. 状态校验：只有"待支付(0)"状态的订单才能发起支付
        if order.order_status != 0:
            return Response(
                {'detail': f'当前订单状态为 {order.get_order_status_display()}，无法支付'},
                status=status.HTTP_400_BAD_REQUEST
            )

        # 2. 模拟支付成功：更新支付状态与订单状态
        order.payment_status = 1            # 已支付
        order.order_status = 1              # 待发货
        order.pay_time = timezone.now()
        order.save()

        serializer = self.get_serializer(order)
        return Response({'detail': '支付成功', 'order': serializer.data})

    @action(detail=True, methods=['post'], permission_classes=[IsAuthenticated])
    def cancel(self, request, pk=None):
        """
        买家取消订单接口
        POST /others/api/orders/{id}/cancel/
        """
        order = self.get_object()

        # 1. 状态校验：只有"待支付(0)"状态的订单才能取消（已付款不可直接取消）
        if order.order_status != 0:
            return Response(
                {'detail': f'当前订单状态为 {order.get_order_status_display()}，无法取消。如需退款请申请售后'},
                status=status.HTTP_400_BAD_REQUEST
            )

        # 2. 恢复库存
        with transaction.atomic():
            for item in order.items.all():
                if item.product:
                    product = Products.objects.select_for_update().get(pk=item.product.pk)
                    product.stock += item.quantity
                    product.sales -= item.quantity
                    product.save()

            # 3. 若使用了优惠券，将其归还（重置为未使用）
            if order.coupon:
                order.coupon.status = 0
                order.coupon.used_time = None
                order.coupon.order = None
                order.coupon.save()

            # 4. 将订单状态改为"已取消(4)"
            order.order_status = 4
            order.save()

        serializer = self.get_serializer(order)
        return Response({'detail': '订单已取消', 'order': serializer.data})

    @action(detail=True, methods=['post'], permission_classes=[IsAuthenticated])
    def confirm_receipt(self, request, pk=None):
        """
        买家确认收货接口
        POST /others/api/orders/{id}/confirm_receipt/
        """
        order = self.get_object() # 获取当前订单，并自动进行数据隔离校验
        
        # 1. 状态校验：只有“待收货(2)”状态的订单才能确认收货
        if order.order_status != 2:
            return Response(
                {'detail': f'当前订单状态为 {order.get_order_status_display()}，无法确认收货'},
                status=status.HTTP_400_BAD_REQUEST
            )
        
        # 2. 更新状态为“已完成(3)”，并记录签收时间
        order.order_status = 3
        order.delivered_time = timezone.now()
        order.save()
        
        # 3. 返回更新后的订单信息
        serializer = self.get_serializer(order)
        return Response(serializer.data)

    def create(self, request, *args, **kwargs):
        """
        核心业务：提交订单（下单状态机）
        """
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        # 1. 获取前端传来的控制参数
        address_id = serializer.validated_data.pop('address_id')
        payment_method = serializer.validated_data.get('payment_method', 0)
        coupon_use = serializer.validated_data.get('coupon')  # UserCoupon 实例
        remark = serializer.validated_data.get('remark', '')
        user = request.user

        # 2. 查找收货地址并校验归属
        from users.models import Address  # 局部导入防循环引用
        address = Address.objects.filter(id=address_id, user=user).first()
        if not address:
            return Response({'detail': '收货地址不存在或无权访问'}, status=status.HTTP_400_BAD_REQUEST)

        # 3. 获取购物车中已勾选的商品
        cart_items = Cart.objects.filter(user=user, selected=True)
        if not cart_items.exists():
            return Response({'detail': '购物车中没有选中的商品'}, status=status.HTTP_400_BAD_REQUEST)

        # ==================== 开启数据库事务 ====================
        # atomic() 保证以下所有数据库操作要么全部成功，要么全部回滚
        with transaction.atomic():

            total_amount = 0  # 订单总金额（商品原价累计）
            order_items_to_create = []  # 准备批量创建的订单项

            # 4. 遍历购物车，锁库存、算总价、建快照
            for cart_item in cart_items:
                # 【核心防御：悲观锁】select_for_update() 会锁住这行商品数据，直到事务结束
                # 防止两个用户在同一毫秒抢最后一件商品导致超卖
                product = Products.objects.select_for_update().get(id=cart_item.product_id)

                # 校验库存
                if product.stock < cart_item.quantity:
                    # 一旦抛出异常，整个事务自动回滚（撤销之前的所有操作）
                    return Response({'detail': f'商品 {product.name} 库存不足'}, status=status.HTTP_400_BAD_REQUEST)

                # 扣减库存，增加销量
                product.stock -= cart_item.quantity
                product.sales += cart_item.quantity
                product.save()

                # 计算总金额（使用最终售价）
                item_price = product.final_price
                total_amount += item_price * cart_item.quantity

                # 获取商品主图 URL（用于订单快照）
                primary_image = product.images.filter(is_primary=True).first()
                if not primary_image:
                    primary_image = product.images.first()
                
                image_url = primary_image.image.url if primary_image else None

                # 收集快照数据，准备生成 OrderItem
                order_items_to_create.append({
                    'product': product,
                    'product_name': product.name,
                    'product_price': item_price,
                    'quantity': cart_item.quantity,
                    'subtotal': item_price * cart_item.quantity,
                    'product_sku': '',
                    'product_image': image_url,
                    'brand_name': product.brand.name if product.brand else '',
                    'category_name': product.category.name if product.category else '',
                    'seller_shop_name': product.seller.shop_name if product.seller else '',
                })

            # 5. 处理优惠券逻辑
            discount_amount = 0
            if coupon_use:
                # 校验优惠券是否可用（属于该用户、未使用、满足最低消费）
                if coupon_use.user != user or coupon_use.status != 0:
                    return Response({'detail': '优惠券无效或已使用'}, status=status.HTTP_400_BAD_REQUEST)

                if total_amount < coupon_use.coupon.min_purchase:
                    return Response({'detail': f'未达到优惠券最低消费门槛 {coupon_use.coupon.min_purchase}元'},
                                    status=status.HTTP_400_BAD_REQUEST)

                # 计算优惠金额（如果是满减券，直接减 value；如果是折扣券，按比例算。这里假定 value 是直减金额）
                discount_amount = coupon_use.coupon.value

                # 将优惠券标记为已使用
                coupon_use.status = 1
                coupon_use.used_time = timezone.now()
                # 注意：这里还不能保存 order_id，因为 order 还没生成

            # 6. 计算运费与实付金额
            freight = 0 if total_amount >= 99 else 10  # 满99包邮，否则运费10元
            pay_amount = total_amount - discount_amount + freight
            if pay_amount < 0:
                pay_amount = 0  # 防止优惠券面额大于订单金额导致倒找钱

            # 7. 生成防重订单号 (年月日时分秒 + 用户ID后4位 + 4位随机数)
            order_sn = f"{time.strftime('%Y%m%d%H%M%S')}{str(user.id).zfill(4)}{random.randint(1000, 9999)}"

            # 8. 创建 Order 记录
            order = Order.objects.create(
                order_number=order_sn,
                user=user,
                total_amount=total_amount,
                discount_amount=discount_amount,
                freight=freight,
                pay_amount=pay_amount,
                payment_method=payment_method,
                receiver_name=address.receiver_name,
                receiver_phone=address.phone,
                receiver_address=address.full_address,  # 把地址快照写死在订单里
                coupon=coupon_use,
                remark=remark
            )

            # 9. 批量创建 OrderItem 快照记录
            for item_data in order_items_to_create:
                OrderItem.objects.create(
                    order=order,
                    **item_data
                )

            # 10. 绑定优惠券的订单关联并保存
            if coupon_use:
                coupon_use.order = order
                coupon_use.save()

            # 11. 清空购物车中已结算的商品
            cart_items.delete()

        # ==================== 事务结束 ====================

        # 12. 返回成功响应（使用读取序列化器，把刚生成的订单完整数据返回给前端，用于跳转支付页）
        read_serializer = OrderReadSerializer(order)
        return Response(read_serializer.data, status=status.HTTP_201_CREATED)


@extend_schema_view(
    list=extend_schema(tags=['订单项'], summary='查看订单项列表'),
    retrieve=extend_schema(tags=['订单项'], summary='查看订单项详情'),
)
class OrderItemViewSet(viewsets.ReadOnlyModelViewSet):
    """
    订单项（快照）视图：
    仅供买家查询自己的订单详情包含哪些商品。完全只读。
    """
    permission_classes = [IsAuthenticated]
    serializer_class = OrderItemReadSerializer

    def get_queryset(self):
        # 数据隔离：买家只能看到属于自己订单的商品快照
        # 使用双下划线跨表查询：order__user
        return OrderItem.objects.filter(order__user=self.request.user)


@extend_schema_view(
    list=extend_schema(tags=['评论系统'], summary='查看评论列表'),
    retrieve=extend_schema(tags=['评论系统'], summary='查看评论详情'),
    create=extend_schema(tags=['评论系统'], summary='发表评论'),
    update=extend_schema(tags=['评论系统'], summary='更新评论'),
    partial_update=extend_schema(tags=['评论系统'], summary='部分更新评论'),
    destroy=extend_schema(tags=['评论系统'], summary='删除评论'),
)
class CommentViewSet(viewsets.ModelViewSet):
    """
    评论视图：
    游客可读，买家可写
    """
    permission_classes = [IsAuthenticatedOrReadOnly]

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return CommentWriteSerializer
        return CommentReadSerializer

    def get_queryset(self):
        # 1. 基础过滤：只显示审核通过（is_visible=True）且是顶层评论（parent=None）的数据
        # 子评论（商家的回复）会通过 Serializer 里的 replies 字段嵌套带出来
        queryset = Comment.objects.filter(is_visible=True, parent=None)

        # 2. 允许前端按商品ID查询：GET /api/comments/?product=5
        product_id = self.request.query_params.get('product')
        if product_id:
            queryset = queryset.filter(product_id=product_id)

        return queryset

    def perform_create(self, serializer):
        # 自动绑定当前登录用户作为评论人
        serializer.save(user=self.request.user)


@extend_schema_view(
    list=extend_schema(tags=['售后退款'], summary='查看我的退款单列表'),
    retrieve=extend_schema(tags=['售后退款'], summary='查看退款单详情'),
    create=extend_schema(tags=['售后退款'], summary='申请退款'),
    update=extend_schema(tags=['售后退款'], summary='更新退款单'),
    partial_update=extend_schema(tags=['售后退款'], summary='部分更新退款单'),
    destroy=extend_schema(tags=['售后退款'], summary='删除退款单'),
)
class RefundViewSet(viewsets.ModelViewSet):
    """
    售后/退款视图：
    买家申请退款、查看进度
    """
    permission_classes = [IsAuthenticated]

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return RefundWriteSerializer
        return RefundReadSerializer

    def get_queryset(self):
        # 数据隔离：只能看自己的退款单
        return Refund.objects.filter(order__user=self.request.user)

    def create(self, request, *args, **kwargs):
        """重写创建方法，加入核心业务拦截"""
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        order = serializer.validated_data['order']
        order_item = serializer.validated_data['order_item']

        # 【拦截器 1：防越权】绝对不能给别人的订单申请退款
        if order.user != request.user:
            return Response({'detail': '您无权操作此订单'}, status=status.HTTP_403_FORBIDDEN)

        # 【拦截器 2：防乱填】申请退款的商品，必须属于这个订单
        if order_item.order != order:
            return Response({'detail': '该商品不属于此订单'}, status=status.HTTP_400_BAD_REQUEST)

        # 【拦截器 3：防乱退】只有处于“待发货(1)”、“待收货(2)”、“已完成(3)”状态的订单才能退款
        if order.order_status not in [1, 2, 3]:
            return Response({'detail': '当前订单状态不允许申请售后'}, status=status.HTTP_400_BAD_REQUEST)

        # 【拦截器 4：防重复】一个订单项只能申请一次售后（如果之前申请过且未被拒绝）
        if Refund.objects.filter(order_item=order_item).exclude(status=2).exists():
            return Response({'detail': '该商品已在售后处理中，请勿重复申请'}, status=status.HTTP_400_BAD_REQUEST)

        # 所有校验通过，正常保存
        self.perform_create(serializer)

        # 顺便把订单状态改成 "售后中(5)"
        order.order_status = 5
        order.save()

        # 返回成功响应（带出完整的退款单信息）
        read_serializer = RefundReadSerializer(serializer.instance)
        return Response(read_serializer.data, status=status.HTTP_201_CREATED)

    def perform_create(self, serializer):
        serializer.save()