from rest_framework.permissions import BasePermission
from rest_framework.permissions import IsAuthenticated, BasePermission, IsAdminUser, SAFE_METHODS

class IsActiveSeller(BasePermission):
    """
    自定义权限：必须是审核通过的活跃卖家
    """
    # 当权限校验失败时，返回给前端的错误提示
    message = '您还不是入驻卖家或店铺未审核通过，无法操作商品。'

    def has_permission(self, request, view):
        # 1. 基础校验：必须已登录
        if not bool(request.user and request.user.is_authenticated):
            return False

        # 2. 核心校验：判断是否有卖家档案，且是否为活跃卖家
        # 使用 hasattr 可以优雅地避免普通买家触发 RelatedObjectDoesNotExist 崩溃
        if hasattr(request.user, 'seller_profile'):
            return request.user.seller_profile.is_active_seller

        return False

class IsAdminOrReadOnly(BasePermission):
    """自定义权限：所有人可读，只有管理员能修改"""

    def has_permission(self, request, view):
        if request.method in SAFE_METHODS:  # GET, HEAD, OPTIONS 是安全的
            return True
        return bool(request.user and request.user.is_staff)