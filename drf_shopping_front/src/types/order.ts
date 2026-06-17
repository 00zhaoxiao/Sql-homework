// 订单相关类型

export interface OrderItem {
  id: number;
  product_name: string;
  product_price: number;
  quantity: number;
  subtotal: number;
}

export interface Order {
  id: number;
  order_number: string;
  total_amount: number;
  discount_amount: number;
  freight: number;
  pay_amount: number;
  payment_method: 0 | 1 | 2 | 3; // 0=支付宝, 1=微信, 2=银行卡, 3=余额
  payment_status: 0 | 1 | 2 | 3 | 4; // 0=未支付, 1=已支付, 2=支付失败, 3=退款中, 4=已退款
  order_status: 0 | 1 | 2 | 3 | 4 | 5; // 0=待支付, 1=待发货, 2=待收货, 3=已完成, 4=已取消, 5=售后中
  receiver_name: string;
  receiver_phone: string;
  receiver_address: string;
  remark?: string;
  items: OrderItem[];
  created_time: string;
}

export interface CreateOrderRequest {
  address_id: number;
  payment_method: 0 | 1 | 2 | 3;
  coupon?: number;
  remark?: string;
}

export interface OrderQueryParams {
  page?: number;
  size?: number;
  order_status?: number;
}
