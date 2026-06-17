from django.contrib.auth.models import AbstractUser
from django.db import models


# Create your models here.

class User(AbstractUser):
    """
    用户模型
    """
    GENDER_CHOICES = (
        (0, '未知'),
        (1, '男'),
        (2, '女'),
    )

    phone_number = models.CharField(max_length=11, unique=True, verbose_name='手机号')
    address = models.CharField(max_length=200, blank=True, verbose_name='地址')
    city = models.CharField(max_length=100, blank=True, verbose_name='城市')
    avatar = models.ImageField(upload_to='avatars/', null=True, blank=True, verbose_name='头像')  # 保留原字段（可选）
    avatar_blob = models.BinaryField(null=True, blank=True, verbose_name='头像二进制数据')  # 新增 BLOB 字段
    gender = models.SmallIntegerField(choices=GENDER_CHOICES, default=0, verbose_name='性别')
    balance = models.DecimalField(max_digits=10, decimal_places=2, default=0.00, verbose_name='账户余额')
    is_verified = models.BooleanField(default=False, verbose_name='是否认证')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')
    class Meta:
        verbose_name = '用户'
        verbose_name_plural = verbose_name
        ordering = ['-created_time']


class SellerProfile(models.Model):
    """
    卖家档案模型
    """
    SELLER_LEVEL_CHOICES = [
        (0, '普通卖家'),
        (1, '优质卖家'),
        (2, '金牌卖家'),
        (3, '品牌卖家'),
    ]

    AUDIT_STATUS_CHOICES = [
        (0, '待审核'),
        (1, '审核通过'),
        (2, '审核失败'),
    ]

    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='seller_profile', verbose_name='关联用户')
    shop_name = models.CharField(max_length=100, unique=True, verbose_name='店铺名称')
    shop_logo = models.ImageField(upload_to='shop_logos/', null=True, blank=True, verbose_name='店铺 Logo')  # 保留原字段（可选）
    shop_logo_blob = models.BinaryField(null=True, blank=True, verbose_name='店铺 Logo 二进制数据')  # 新增 BLOB 字段
    shop_description = models.TextField(blank=True, verbose_name='店铺描述')
    seller_level = models.SmallIntegerField(choices=SELLER_LEVEL_CHOICES, default=0, verbose_name='卖家等级')
    audit_status = models.SmallIntegerField(choices=AUDIT_STATUS_CHOICES, default=0, verbose_name='审核状态')

    # 联系信息
    contact_phone = models.CharField(max_length=11, verbose_name='联系电话')
    contact_email = models.EmailField(null=True, blank=True, verbose_name='联系邮箱')
    wechat = models.CharField(max_length=50, blank=True, verbose_name='微信号')
    qq = models.CharField(max_length=20, blank=True, verbose_name='QQ 号')

    # 资质信息
    business_license = models.ImageField(upload_to='business_licenses/', null=True, blank=True, verbose_name='营业执照')  # 保留原字段（可选）
    business_license_blob = models.BinaryField(null=True, blank=True, verbose_name='营业执照二进制数据')  # 新增 BLOB 字段
    id_card_front = models.ImageField(upload_to='id_cards/', null=True, blank=True, verbose_name='身份证正面')  # 保留原字段（可选）
    id_card_front_blob = models.BinaryField(null=True, blank=True, verbose_name='身份证正面二进制数据')  # 新增 BLOB 字段
    id_card_back = models.ImageField(upload_to='id_cards/', null=True, blank=True, verbose_name='身份证反面')  # 保留原字段（可选）
    id_card_back_blob = models.BinaryField(null=True, blank=True, verbose_name='身份证反面二进制数据')  # 新增 BLOB 字段

    # 经营信息
    main_categories = models.CharField(max_length=200, blank=True, null=True, verbose_name='主营类目')
    company_name = models.CharField(max_length=200, blank=True, null=True, verbose_name='公司名称')

    # 统计数据
    total_sales = models.DecimalField(max_digits=12, decimal_places=2, default=0, verbose_name='总销售额')
    total_orders = models.IntegerField(default=0, verbose_name='总订单数')
    rating_score = models.DecimalField(max_digits=3, decimal_places=2, default=0.00, verbose_name='评分')
    follower_count = models.IntegerField(default=0, verbose_name='粉丝数量')

    # 保证金
    deposit = models.DecimalField(max_digits=10, decimal_places=2, default=0, verbose_name='保证金')

    # 时间
    approved_time = models.DateTimeField(null=True, blank=True, verbose_name='审核通过时间')
    rejected_reason = models.TextField(blank=True, verbose_name='拒绝原因')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '卖家档案'
        verbose_name_plural = verbose_name

    def __str__(self):
        return f'{self.shop_name} - {self.user.username}'

    @property
    def is_active_seller(self):
        """判断是否为活跃卖家"""
        return self.audit_status == 1 and self.user.is_active


class Address(models.Model):
    """
    收货地址模型
    """
    PROVINCE_CHOICES = [
        ('北京市', '北京市'),
        ('天津市', '天津市'),
        ('上海市', '上海市'),
        ('重庆市', '重庆市'),
        ('河北省', '河北省'),
        ('山西省', '山西省'),
        ('辽宁省', '辽宁省'),
        ('吉林省', '吉林省'),
        ('黑龙江省', '黑龙江省'),
        ('江苏省', '江苏省'),
        ('浙江省', '浙江省'),
        ('安徽省', '安徽省'),
        ('福建省', '福建省'),
        ('江西省', '江西省'),
        ('山东省', '山东省'),
        ('河南省', '河南省'),
        ('湖北省', '湖北省'),
        ('湖南省', '湖南省'),
        ('广东省', '广东省'),
        ('海南省', '海南省'),
        ('四川省', '四川省'),
        ('贵州省', '贵州省'),
        ('云南省', '云南省'),
        ('陕西省', '陕西省'),
        ('甘肃省', '甘肃省'),
        ('青海省', '青海省'),
        ('台湾省', '台湾省'),
        ('内蒙古自治区', '内蒙古自治区'),
        ('广西壮族自治区', '广西壮族自治区'),
        ('西藏自治区', '西藏自治区'),
        ('宁夏回族自治区', '宁夏回族自治区'),
        ('新疆维吾尔自治区', '新疆维吾尔自治区'),
        ('香港特别行政区', '香港特别行政区'),
        ('澳门特别行政区', '澳门特别行政区'),
    ]

    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='addresses', verbose_name='用户')
    receiver_name = models.CharField(max_length=50, verbose_name='收件人姓名')
    phone = models.CharField(max_length=11, verbose_name='联系电话')
    province = models.CharField(max_length=20, verbose_name='省份')
    city = models.CharField(max_length=20, verbose_name='城市')
    district = models.CharField(max_length=20, verbose_name='区县')
    detail_address = models.CharField(max_length=200, verbose_name='详细地址')
    is_default = models.BooleanField(default=False, verbose_name='是否默认地址')
    created_time = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_time = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '收货地址'
        verbose_name_plural = verbose_name
        ordering = ['-is_default', '-created_time']

    def __str__(self):
        return f'{self.province}{self.city}{self.district}{self.detail_address}'

    @property
    def full_address(self):
        """获取完整地址"""
        return f'{self.province}{self.city}{self.district}{self.detail_address}'

    def save(self, *args, **kwargs):
        """保存时处理默认地址"""
        if self.is_default:
            # 将用户的其他地址设为非默认
            Address.objects.filter(user=self.user, is_default=True).update(is_default=False)
        super().save(*args, **kwargs)
