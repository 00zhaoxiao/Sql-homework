from django.contrib import admin
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin
from .models import User, Address, SellerProfile

# Register your models here.

@admin.register(User)
class UserAdmin(BaseUserAdmin):
    list_display = ['username', 'phone_number', 'email',  
                    'balance',  'is_verified', 'is_staff', 'created_time']
    list_filter = [ 'is_verified', 'is_staff', 'gender']
    search_fields = ['username', 'phone_number', 'email']
    ordering = ['-created_time']
    date_hierarchy = 'created_time'
    
    fieldsets = (
        (None, {'fields': ('username', 'password')}),
        ('个人信息', {'fields': ('phone_number', 'email', 'address', 'city', 
                               'avatar', 'gender', 'balance', 'is_verified')}),
        ('权限', {'fields': ('is_active', 'is_staff', 'is_superuser', 'groups', 'user_permissions')}),
        ('重要日期', {'fields': ('last_login', 'date_joined')}),
    )
    
    add_fieldsets = (
        (None, {
            'classes': ('wide',),
            'fields': ('username', 'phone_number', 'password1', 'password2'),
        }),
    )

@admin.register(Address)
class AddressAdmin(admin.ModelAdmin):
    list_display = ['user', 'receiver_name', 'phone', 'province', 'city', 
                    'district', 'is_default', 'created_time']
    list_filter = ['is_default', 'province', 'city']
    search_fields = ['receiver_name', 'phone', 'detail_address']
    raw_id_fields = ['user']
    ordering = ['-is_default', '-created_time']


@admin.register(SellerProfile)
class SellerProfileAdmin(admin.ModelAdmin):
    list_display = ['shop_name', 'user', 'seller_level', 'audit_status', 
                    'contact_phone', 'total_sales', 'rating_score', 'created_time']
    list_filter = ['seller_level', 'audit_status']
    search_fields = ['shop_name', 'user__username', 'contact_phone', 'company_name']
    raw_id_fields = ['user']
    ordering = ['-created_time']
    readonly_fields = ['total_sales', 'total_orders', 'rating_score', 'follower_count', 
                       'approved_time', 'created_time', 'updated_time']
    
    fieldsets = (
        ('基本信息', {
            'fields': ('user', 'shop_name', 'shop_logo', 'shop_description', 
                      'seller_level', 'audit_status')
        }),
        ('联系信息', {
            'fields': ('contact_phone', 'contact_email', 'wechat', 'qq')
        }),
        ('资质信息', {
            'fields': ('business_license', 'id_card_front', 'id_card_back')
        }),
        ('经营信息', {
            'fields': ('main_categories', 'company_name')
        }),
        ('统计数据', {
            'fields': ('total_sales', 'total_orders', 'rating_score', 
                      'follower_count', 'deposit')
        }),
        ('审核信息', {
            'fields': ('approved_time', 'rejected_reason'),
            'classes': ('collapse',)
        }),
    )
