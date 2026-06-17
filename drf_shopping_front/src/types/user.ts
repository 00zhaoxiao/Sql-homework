// 用户相关类型
export interface User {
  id: number;
  username: string;
  email: string;
  phone_number?: string;
  first_name: string;
  last_name: string;
  is_staff: boolean;
  date_joined: string;
}

export interface LoginRequest {
  username: string;
  password: string;
}

export interface RegisterRequest {
  username: string;
  email: string;
  password: string;
  phone_number?: string;
}

export interface AuthResponse {
  token: string;
  user_id: number;
  username: string;
  email?: string;
  message?: string;
}

// 卖家档案
export interface SellerProfile {
  id: number;
  user: number;
  shop_name: string;
  shop_description?: string;
  contact_phone?: string;
  contact_email?: string;
  audit_status: 0 | 1 | 2; // 0=待审核, 1=审核通过, 2=审核失败
  seller_level: 0 | 1 | 2 | 3; // 0=普通, 1=优质, 2=金牌, 3=品牌
  created_time: string;
}

export interface CreateSellerProfileRequest {
  shop_name: string;
  shop_description?: string;
  contact_phone?: string;
  contact_email?: string;
}

// 收货地址
export interface Address {
  id: number;
  receiver_name: string;
  phone: string;
  province: string;
  city: string;
  district: string;
  detail_address: string;
  full_address: string;
  is_default: boolean;
}

export interface CreateAddressRequest {
  receiver_name: string;
  phone: string;
  province: string;
  city: string;
  district: string;
  detail_address: string;
  is_default?: boolean;
}
