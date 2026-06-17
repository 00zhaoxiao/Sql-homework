import api from './request';
import type { LoginRequest, RegisterRequest, AuthResponse } from '../types/user';

export const authAPI = {
  // 用户登录
  login: async (data: LoginRequest) => {
    const response = await api.post<AuthResponse>('/users/login/', data);
    return response as unknown as AuthResponse;
  },

  // 用户注册
  register: async (data: RegisterRequest) => {
    const response = await api.post<AuthResponse>('/users/register/', data);
    return response as unknown as AuthResponse;
  },
};
