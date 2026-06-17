from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .viewset import UserViewSet, SellerProfileViewSet, AddressViewSet
from .views import CustomObtainAuthToken, register_view

router = DefaultRouter()
router.register(r'users', UserViewSet, basename='user')
router.register(r'seller-profiles', SellerProfileViewSet, basename='seller-profile')
router.register(r'addresses', AddressViewSet, basename='addresses')

urlpatterns = [
    # 登录接口
    path('login/', CustomObtainAuthToken.as_view(), name='login'),
    # 注册接口
    path('register/', register_view, name='register'),
    path('', include(router.urls)),
]
