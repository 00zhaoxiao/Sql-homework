from rest_framework.permissions import IsAuthenticated, BasePermission, IsAdminUser, SAFE_METHODS


class IsAdminOrReadOnly(BasePermission):
    """自定义权限：所有人可读，只有管理员能修改"""

    def has_permission(self, request, view):
        if request.method in SAFE_METHODS:  # GET, HEAD, OPTIONS 是安全的
            return True
        return bool(request.user and request.user.is_staff)