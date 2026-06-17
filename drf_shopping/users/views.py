from rest_framework.authtoken.views import ObtainAuthToken
from rest_framework.authtoken.models import Token
from rest_framework.response import Response
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny
from drf_spectacular.utils import extend_schema, OpenApiParameter, OpenApiResponse


@extend_schema(
    summary='用户登录',
    description='使用用户名和密码登录，获取 Token',
    tags=['用户认证'],
)
class CustomObtainAuthToken(ObtainAuthToken):
    """自定义 Token 获取视图，返回用户信息"""
    
    def post(self, request, *args, **kwargs):
        response = super().post(request, *args, **kwargs)
        token = Token.objects.get(key=response.data['token'])
        
        # 返回额外信息
        return Response({
            'token': token.key,
            'user_id': token.user.id,
            'username': token.user.username,
            'email': token.user.email,
        })


@extend_schema(
    summary='用户注册',
    description='创建新用户账号，自动返回 Token',
    tags=['用户认证'],
)
@api_view(['POST'])
@permission_classes([AllowAny])
def register_view(request):
    """
    用户注册接口
    POST /users/register/
    """
    from .models import User
    from .serializers import UserWriteSerializer
    
    serializer = UserWriteSerializer(data=request.data)
    if serializer.is_valid():
        user = serializer.save()

        # 自动生成 Token
        token, created = Token.objects.get_or_create(user=user)
        
        return Response({
            'token': token.key,
            'user_id': user.id,
            'username': user.username,
            'message': '注册成功'
        }, status=201)
    
    return Response(serializer.errors, status=400)
