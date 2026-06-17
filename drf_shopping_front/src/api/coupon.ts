import api from './request';
import type { Coupon, UserCoupon, ClaimCouponRequest } from '../types/coupon';

export const couponAPI = {
  // 查看可领取优惠券
  getAvailableCoupons: async () => {
    const response = await api.get<Coupon[]>('/others/api/coupons/');
    return response as unknown as Coupon[];
  },

  // 领取优惠券
  claimCoupon: async (data: ClaimCouponRequest) => {
    const response = await api.post<UserCoupon>('/others/api/user-coupons/', data);
    return response as unknown as UserCoupon;
  },

  // 查看我的优惠券
  getMyCoupons: async () => {
    const response = await api.get<UserCoupon[]>('/others/api/user-coupons/');
    return response as unknown as UserCoupon[];
  },
};
