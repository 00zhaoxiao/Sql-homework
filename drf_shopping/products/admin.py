from django.contrib import admin
from .models import Category, Brand, ProductImage, Products, Cart, Favorite

# Register your models here.

@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ['name', 'parent', 'sort_order', 'is_active', 'created_time']
    list_filter = ['is_active', 'parent']
    search_fields = ['name']
    ordering = ['sort_order']

@admin.register(Brand)
class BrandAdmin(admin.ModelAdmin):
    list_display = ['name', 'is_active', 'sort_order', 'created_time']
    list_filter = ['is_active']
    search_fields = ['name']
    ordering = ['sort_order']

@admin.register(ProductImage)
class ProductImageAdmin(admin.ModelAdmin):
    list_display = ['product', 'is_primary', 'sort_order', 'created_time']
    list_filter = ['is_primary']
    raw_id_fields = ['product']

@admin.register(Products)
class ProductsAdmin(admin.ModelAdmin):
    list_display = ['name', 'category', 'brand', 'price', 'discount_price', 
                    'stock', 'sales', 'status', 'is_hot', 'is_new', 'created_time']
    list_filter = ['status', 'category', 'brand', 'is_hot', 'is_new', 'is_recommend']
    search_fields = ['name', 'description', 'tags']
    raw_id_fields = ['category', 'brand']
    ordering = ['-created_time']
    date_hierarchy = 'created_time'

@admin.register(Cart)
class CartAdmin(admin.ModelAdmin):
    list_display = ['user', 'product', 'quantity', 'selected', 'created_time']
    list_filter = ['selected']
    raw_id_fields = ['user', 'product']
    ordering = ['-created_time']

@admin.register(Favorite)
class FavoriteAdmin(admin.ModelAdmin):
    list_display = ['user', 'product', 'created_time']
    raw_id_fields = ['user', 'product']
    ordering = ['-created_time']
