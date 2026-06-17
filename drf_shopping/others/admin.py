from django.contrib import admin
from .models import Coupon, UserCoupon, Order, OrderItem, Comment, Refund

# Register your models here.

@admin.register(Coupon)
class CouponAdmin(admin.ModelAdmin):
    list_display = ['name', 'coupon_type', 'value', 'min_purchase', 
                    'total_count', 'start_time', 'end_time', 'is_active', 'status']
    list_filter = ['coupon_type', 'is_active']
    search_fields = ['name']
    ordering = ['-created_time']
    date_hierarchy = 'start_time'

@admin.register(UserCoupon)
class UserCouponAdmin(admin.ModelAdmin):
    list_display = ['user', 'coupon', 'status', 'get_time', 'used_time']
    list_filter = ['status']
    raw_id_fields = ['user', 'coupon', 'order']
    ordering = ['-get_time']

@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display = ['order_number', 'user', 'total_amount', 'discount_amount', 
                    'pay_amount', 'payment_status', 'order_status', 'receiver_name', 'created_time']
    list_filter = ['payment_status', 'order_status', 'payment_method']
    search_fields = ['order_number', 'receiver_name', 'receiver_phone']
    raw_id_fields = ['user', 'coupon']
    ordering = ['-created_time']
    date_hierarchy = 'created_time'
    readonly_fields = ['order_number', 'created_time', 'updated_time']

@admin.register(OrderItem)
class OrderItemAdmin(admin.ModelAdmin):
    list_display = ['order', 'product_name', 'product_price', 'quantity', 'subtotal']
    list_filter = []
    search_fields = ['product_name']
    raw_id_fields = ['order', 'product']

@admin.register(Comment)
class CommentAdmin(admin.ModelAdmin):
    list_display = ['user', 'product', 'rating', 'is_visible', 'like_count', 'create_time']
    list_filter = ['rating', 'is_visible', 'is_anonymous']
    search_fields = ['content', 'user__username', 'product__name']
    raw_id_fields = ['user', 'product', 'parent', 'order_item']
    ordering = ['-create_time']
    date_hierarchy = 'create_time'
    list_editable = ['is_visible']

@admin.register(Refund)
class RefundAdmin(admin.ModelAdmin):
    list_display = ['order', 'order_item', 'refund_type', 'refund_amount', 
                    'status', 'created_time']
    list_filter = ['refund_type', 'status']
    search_fields = ['order__order_number']
    raw_id_fields = ['order', 'order_item']
    ordering = ['-created_time']
    date_hierarchy = 'created_time'


