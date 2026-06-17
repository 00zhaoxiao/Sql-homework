import api from './request';
import type { CartItem, AddToCartRequest, Favorite, ToggleFavoriteRequest, ToggleFavoriteResponse } from '../types/cart';

export const cartAPI = {
  // 添加到购物车
  addToCart: async (data: AddToCartRequest) => {
    const response = await api.post<CartItem>('/products/carts/', data);
    return response as unknown as CartItem;
  },

  // 查看购物车
  getCartList: async () => {
    const response = await api.get<CartItem[]>('/products/carts/');
    return response as unknown as CartItem[];
  },

  // 更新购物车商品数量
  updateCartItem: async (id: number, data: { quantity?: number; selected?: boolean }) => {
    const response = await api.patch<CartItem>(`/products/carts/${id}/`, data);
    return response as unknown as CartItem;
  },

  // 删除购物车商品
  deleteCartItem: async (id: number) => {
    await api.delete(`/products/carts/${id}/`);
  },
};

export const favoriteAPI = {
  // 收藏/取消收藏
  toggleFavorite: async (data: ToggleFavoriteRequest) => {
    const response = await api.post<ToggleFavoriteResponse>('/products/favorites/', data);
    return response as unknown as ToggleFavoriteResponse;
  },

  // 查看我的收藏
  getFavoriteList: async () => {
    const response = await api.get<Favorite[]>('/products/favorites/');
    return response as unknown as Favorite[];
  },
};
