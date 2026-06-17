// 商品相关类型

// 分类
export interface Category {
  id: number;
  name: string;
  parent: number | null;
  icon?: string;
  description?: string;
  sort_order: number;
  is_active: boolean;
}

// 品牌
export interface Brand {
  id: number;
  name: string;
  logo?: string;
  description?: string;
  website?: string;
  is_active: boolean;
}

// 商品图片
export interface ProductImage {
  id: number;
  image: string;
  is_primary: boolean;
}

// 卖家信息
export interface SellerInfo {
  id: number;
  shop_name: string;
}

// 商品
export interface Product {
  id: number;
  name: string;
  description: string;
  price: number;
  discount_price?: number | null;
  final_price: number;
  stock: number;
  sales: number;
  status: 0 | 1 | 2; // 0=下架, 1=上架, 2=售罄
  is_hot: boolean;
  is_new: boolean;
  tags?: string;
  category: {
    id: number;
    name: string;
  };
  brand: {
    id: number;
    name: string;
  };
  images: ProductImage[];
  seller: SellerInfo;
  created_time?: string;
}

// 商品查询参数
export interface ProductQueryParams {
  page?: number;
  size?: number;
  search?: string;
  category?: number;
  brand?: number;
  min_price?: number;
  max_price?: number;
  ordering?: string;
}

// 发布商品请求
export interface CreateProductRequest {
  name: string;
  description: string;
  price: number;
  discount_price?: number;
  category: number;
  brand: number;
  stock: number;
  status?: 0 | 1 | 2;
  is_hot?: boolean;
  is_new?: boolean;
  tags?: string;
}

// 分页响应
export interface PaginatedResponse<T> {
  count: number;
  next: string | null;
  previous: string | null;
  results: T[];
}
