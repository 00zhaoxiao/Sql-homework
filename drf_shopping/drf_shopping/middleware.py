"""
CSRF 豁免中间件
用于豁免 API 路由的 CSRF 验证（因为使用 Token 认证）
"""

from django.utils.deprecation import MiddlewareMixin


class DisableCSRFMiddleware(MiddlewareMixin):
    """
    对 API 请求禁用 CSRF 验证
    保留对 Swagger UI 等页面的 CSRF 保护
    """
    
    def process_view(self, request, view_func, view_args, view_kwargs):
        # 豁免所有 /api/ 路径的请求（包括 schema、docs、redoc）
        if request.path.startswith('/api/'):
            setattr(request, '_dont_enforce_csrf_checks', True)
        
        # 豁免所有 REST API 路由
        api_prefixes = ['/users/', '/products/', '/others/']
        for prefix in api_prefixes:
            if request.path.startswith(prefix):
                setattr(request, '_dont_enforce_csrf_checks', True)
                break
