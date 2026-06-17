from django.urls import path, include
from rest_framework.routers import DefaultRouter

# 假设你的视图都写在当前应用的 views.py 中
from . import views, viewset

# 1. 实例化默认路由器
router = DefaultRouter()

# ================= 营销模块路由 =================
# 优惠券模板中心 (GET查列表/详情, 管理员可POST/PUT)
router.register(r'coupons', viewset.CouponViewSet, basename='coupon')

# 用户我的优惠券/领券动作 (GET查我的券, POST领券)
router.register(r'user-coupons', viewset.UserCouponViewSet, basename='user-coupon')

# ================= 交易与售后模块路由 =================
# 订单核心 (GET查我的订单, POST提交订单)
router.register(r'orders', viewset.OrderViewSet, basename='order')

# 订单商品快照 (仅 GET，只读查看订单里的商品明细)
router.register(r'order-items', viewset.OrderItemViewSet, basename='order-item')

# 评论系统 (GET查评价列表, POST发表评价)
router.register(r'comments', viewset.CommentViewSet, basename='comment')

# 售后退款 (GET查退款进度, POST申请退款)
router.register(r'refunds', viewset.RefundViewSet, basename='refund')


# 2. 将生成的路由表暴露给 Django 的 URL 系统
urlpatterns = [
    # 所有的接口都会带上 /api/ 前缀
    path('api/', include(router.urls)),
]