from rest_framework import viewsets
from .models import User,SellerProfile,Address
from .serializers import UserReadSerializer, UserWriteSerializer
from .serializers import SellerProfileReadSerializer, SellerProfileWriteSerializer
from .serializers import AddressReadSerializer, AddressWriteSerializer
from rest_framework.permissions import AllowAny, IsAuthenticated
from drf_spectacular.utils import extend_schema_view, extend_schema

@extend_schema_view(
    list=extend_schema(tags=['用户管理'], summary='获取用户列表'),
    retrieve=extend_schema(tags=['用户管理'], summary='获取用户详情'),
    create=extend_schema(tags=['用户管理'], summary='创建用户（注册）'),
    update=extend_schema(tags=['用户管理'], summary='更新用户信息'),
    partial_update=extend_schema(tags=['用户管理'], summary='部分更新用户信息'),
)
class UserViewSet(viewsets.ModelViewSet):

    def get_permissions(self):
        # 注册接口允许匿名访问
        if self.action == 'create':
            return [AllowAny()]
        return [IsAuthenticated()]

    def get_queryset(self):
        user = self.request.user
        # 数据隔离：普通用户只能查看/操作自己；管理员可查看所有人
        if user.is_staff:
            return User.objects.all()
        return User.objects.filter(pk=user.pk)

    # 核心魔法：DRF 在处理请求前，会自动调用这个方法拿序列化器
    def get_serializer_class(self):
        # self.action 代表当前正在进行的操作
        if self.action in ['create', 'update', 'partial_update']:
            return UserWriteSerializer  # POST, PUT, PATCH 用写入型

        return UserReadSerializer  # list (GET列表) 和 retrieve (GET详情) 用读取型




@extend_schema_view(
    list=extend_schema(tags=['用户管理'], summary='查看我的卖家档案'),
    retrieve=extend_schema(tags=['用户管理'], summary='查看卖家档案详情'),
    create=extend_schema(tags=['用户管理'], summary='申请成为卖家'),
    update=extend_schema(tags=['用户管理'], summary='更新卖家档案'),
    partial_update=extend_schema(tags=['用户管理'], summary='部分更新卖家档案'),
)
class SellerProfileViewSet(viewsets.ModelViewSet):
    queryset = SellerProfile.objects.all()
    permission_classes = [IsAuthenticated] # 必须登录

    def get_queryset(self):
        # 【核心安全逻辑】：数据隔离
        # 只有当前登录用户才能查看或操作自己的卖家档案
        return SellerProfile.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        # 动态分配：写操作用 Write，读操作用 Read
        if self.action in ['create', 'update', 'partial_update']:
            return SellerProfileWriteSerializer
        return SellerProfileReadSerializer

    def perform_create(self, serializer):
        # 核心魔法：前端不需要（也不允许）传 user_id
        # 后端直接从 request 中提取当前登录用户进行绑定，防止代人申请
        serializer.save(user=self.request.user)



@extend_schema_view(
    list=extend_schema(tags=['用户管理'], summary='获取我的收货地址列表'),
    retrieve=extend_schema(tags=['用户管理'], summary='获取地址详情'),
    create=extend_schema(tags=['用户管理'], summary='创建收货地址'),
    update=extend_schema(tags=['用户管理'], summary='更新收货地址'),
    partial_update=extend_schema(tags=['用户管理'], summary='部分更新收货地址'),
    destroy=extend_schema(tags=['用户管理'], summary='删除收货地址'),
)
class AddressViewSet(viewsets.ModelViewSet):
    permission_classes = [IsAuthenticated] # 必须登录

    def get_queryset(self):
        # 【核心安全逻辑】：数据隔离
        # 绝对不能用 Address.objects.all()，必须重写此方法，让用户只能查询/操作自己的地址
        return Address.objects.filter(user=self.request.user)

    def get_serializer_class(self):
        if self.action in ['create', 'update', 'partial_update']:
            return AddressWriteSerializer
        return AddressReadSerializer

    def perform_create(self, serializer):
        # 自动绑定当前登录用户
        serializer.save(user=self.request.user)