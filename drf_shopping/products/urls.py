from django.urls import path
from .views import add_favorite_to_cart, add_all_favorites_to_cart, serve_product_image_blob
from rest_framework.routers import DefaultRouter
from .viewset import CartViewSet,CategoryViewSet,FavoriteViewSet,BrandViewSet,ProductsViewSet,PublicProductViewSet
from django.urls import include


app_name = 'products'

router=DefaultRouter()
router.register(r'categories', CategoryViewSet, basename='category')
router.register(r'brands', BrandViewSet, basename='brand')
router.register(r'products', ProductsViewSet, basename='product')
router.register(r'public-products', PublicProductViewSet, basename='public-product')
router.register(r'favorites', FavoriteViewSet, basename='favorite')
router.register(r'carts', CartViewSet, basename='cart')
urlpatterns = [
    # 将单个收藏商品添加到购物车
    path('favorite/<int:favorite_id>/add-to-cart/', add_favorite_to_cart, name='add_favorite_to_cart'),
    # 一键将所有收藏商品添加到购物车
    path('favorites/add-all-to-cart/', add_all_favorites_to_cart, name='add_all_favorites_to_cart'),
    # 商品图片上传相关路由
    path('products/<int:pk>/upload-image/', ProductsViewSet.as_view({'post': 'upload_image'}), name='upload-image'),
    path('products/<int:pk>/upload-images-batch/', ProductsViewSet.as_view({'post': 'upload_images_batch'}), name='upload-images-batch'),
    path('products/<int:pk>/delete-image/<int:image_id>/', ProductsViewSet.as_view({'delete': 'delete_image'}), name='delete-image'),
    # BLOB 图片服务
    path('product-images/<int:image_id>/blob/', serve_product_image_blob, name='serve_product_image_blob'),
    path('', include(router.urls)),
]