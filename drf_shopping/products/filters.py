import django_filters
from .models import Products

class ProductFilter(django_filters.FilterSet):
    # 自定义字段：前端传 min_price，后端翻译成 price__gte (大于等于)
    min_price = django_filters.NumberFilter(field_name="price", lookup_expr='gte')
    # 自定义字段：前端传 max_price，后端翻译成 price__lte (小于等于)
    max_price = django_filters.NumberFilter(field_name="price", lookup_expr='lte')

    class Meta:
        model = Products
        # 原本精确匹配的字段依然保留在这里
        fields = ['category', 'brand', 'seller','is_hot', 'is_new', 'is_recommend']