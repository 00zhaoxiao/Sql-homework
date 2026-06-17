import api from './request';
import type {
  Category,
  Brand,
  Product,
  ProductQueryParams,
  CreateProductRequest,
  PaginatedResponse,
} from '../types/product';

export const productAPI = {
  // 获取分类列表
  getCategories: async () => {
    const response = await api.get<Category[]>('/products/categories/');
    return response as unknown as Category[];
  },

  // 获取品牌列表
  getBrands: async () => {
    const response = await api.get<Brand[]>('/products/brands/');
    return response as unknown as Brand[];
  },

  // 商品列表（公共）
  getPublicProducts: async (params?: ProductQueryParams) => {
    const response = await api.get<PaginatedResponse<Product>>('/products/public-products/', { params });
    return response as unknown as PaginatedResponse<Product>;
  },

  // 商品详情（公共）
  getPublicProductDetail: async (id: number) => {
    const response = await api.get<Product>(`/products/public-products/${id}/`);
    return response as unknown as Product;
  },

  // 发布商品（卖家）
  createProduct: async (data: CreateProductRequest) => {
    const response = await api.post<Product>('/products/products/', data);
    return response as unknown as Product;
  },

  // 查看我的商品（卖家）
  getMyProducts: async (params?: ProductQueryParams) => {
    const response = await api.get<PaginatedResponse<Product>>('/products/products/', { params });
    return response as unknown as PaginatedResponse<Product>;
  },

  // 更新商品
  updateProduct: async (id: number, data: Partial<CreateProductRequest>) => {
    const response = await api.patch<Product>(`/products/products/${id}/`, data);
    return response as unknown as Product;
  },

  // 删除商品
  deleteProduct: async (id: number) => {
    await api.delete(`/products/products/${id}/`);
  },
};
