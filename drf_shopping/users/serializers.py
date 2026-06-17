from rest_framework import serializers
from .models import User,Address,SellerProfile




# 1. 写入/校验序列化器 (用于注册或修改资料)
class UserWriteSerializer(serializers.ModelSerializer):
    # 强制密码只写，防止在响应中泄露
    password = serializers.CharField(write_only=True, style={'input_type': 'password'})

    class Meta:
        model = User
        # 严格限制：只包含允许用户主动提交的字段
        fields = ['username', 'password', 'phone_number', 'address', 'city', 'avatar', 'gender']

    def create(self, validated_data):
        # 必须重写 create 方法并使用 create_user，否则密码会以明文存储！
        user = User.objects.create_user(**validated_data)
        return user

# 2. 读取/展示序列化器 (用于获取个人信息)
class UserReadSerializer(serializers.ModelSerializer):
    # 小技巧：直接把 gender 的 0/1/2 转换为 '未知'/'男'/'女' 供前端直接显示
    gender_display = serializers.CharField(source='get_gender_display', read_only=True)

    class Meta:
        model = User
        # 包含所有需要展示的字段，剔除 password
        fields = [
            'id', 'username', 'phone_number', 'address', 'city', 'avatar',
            'gender', 'gender_display', 'is_verified',
            'created_time', 'updated_time'
        ]



class SellerProfileWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = SellerProfile
        # 防御性编程：只暴露允许卖家自主填写的字段，剔除所有系统级字段
        fields = [
            'shop_name', 'shop_logo', 'shop_description',
            'contact_phone', 'contact_email', 'wechat', 'qq',
            'business_license', 'id_card_front', 'id_card_back',
            'main_categories', 'company_name'
        ]

class SellerProfileReadSerializer(serializers.ModelSerializer):
    # 转换 Choices 为可读文本
    seller_level_display = serializers.CharField(source='get_seller_level_display', read_only=True)
    audit_status_display = serializers.CharField(source='get_audit_status_display', read_only=True)
    # 暴露模型中的 @property
    is_active_seller = serializers.BooleanField(read_only=True)

    class Meta:
        model = SellerProfile
        # 展示时可以输出所有字段（包含系统统计的销量、时间等）
        fields = '__all__'



class AddressWriteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Address
        # 防御性编程：只暴露允许用户填写的字段，坚决不包含 user 字段
        fields = [
            'receiver_name', 'phone', 'province', 'city',
            'district', 'detail_address', 'is_default'
        ]

class AddressReadSerializer(serializers.ModelSerializer):
    # 暴露模型中的 @property 完整地址
    full_address = serializers.CharField(read_only=True)

    class Meta:
        model = Address
        # 展示时输出所有需要的字段
        fields = [
            'id', 'receiver_name', 'phone', 'province', 'city',
            'district', 'detail_address', 'full_address',
            'is_default', 'created_time', 'updated_time'
        ]