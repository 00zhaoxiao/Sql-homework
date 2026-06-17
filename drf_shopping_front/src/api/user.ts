import api from './request';
import type {
  User,
  Address,
  CreateAddressRequest,
  SellerProfile,
  CreateSellerProfileRequest,
} from '../types/user';

export const userAPI = {
  // 获取用户信息
  getUserInfo: async (id: number) => {
    const response = await api.get<User>(`/users/users/${id}/`);
    return response as unknown as User;
  },

  // 更新用户信息
  updateUserInfo: async (id: number, data: Partial<User>) => {
    const response = await api.patch<User>(`/users/users/${id}/`, data);
    return response as unknown as User;
  },

  // 申请成为卖家
  applySeller: async (data: CreateSellerProfileRequest) => {
    const response = await api.post<SellerProfile>('/users/seller-profiles/', data);
    return response as unknown as SellerProfile;
  },

  // 查看我的卖家档案
  getSellerProfile: async () => {
    const response = await api.get<SellerProfile>('/users/seller-profiles/');
    return response as unknown as SellerProfile;
  },

  // 创建收货地址
  createAddress: async (data: CreateAddressRequest) => {
    const response = await api.post<Address>('/users/addresses/', data);
    return response as unknown as Address;
  },

  // 获取地址列表
  getAddressList: async () => {
    const response = await api.get<Address[]>('/users/addresses/');
    return response as unknown as Address[];
  },

  // 更新地址
  updateAddress: async (id: number, data: Partial<CreateAddressRequest>) => {
    const response = await api.patch<Address>(`/users/addresses/${id}/`, data);
    return response as unknown as Address;
  },

  // 删除地址
  deleteAddress: async (id: number) => {
    await api.delete(`/users/addresses/${id}/`);
  },
};
