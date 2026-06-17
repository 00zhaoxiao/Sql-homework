// 优惠券相关类型

export interface Coupon {
  id: number;
  name: string;
  coupon_type: 0 | 1 | 2; // 0=满减券, 1=折扣券, 2=无门槛券
  value: number;
  min_purchase: number;
  total_count: number;
  per_user_limit: number;
  start_time: string;
  end_time: string;
  is_active: boolean;
  remaining_count: number;
}

export interface UserCoupon {
  id: number;
  user: number;
  coupon: {
    id: number;
    name: string;
    value: number;
  };
  status: 0 | 1 | 2; // 0=未使用, 1=已使用, 2=已过期
  get_time: string;
  use_time?: string;
}

export interface ClaimCouponRequest {
  coupon: number;
}
