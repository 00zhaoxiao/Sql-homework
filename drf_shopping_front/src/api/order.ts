
import api from './request';
import type { Order, CreateOrderRequest, OrderQueryParams } from '../types/order';
import type { PaginatedResponse } from '../types/product';

export const orderAPI = {
  // 提交订单
  createOrder: async (data: CreateOrderRequest) => {
    const response = await api.post<Order>('/others/api/orders/', data);
    return response as unknown as Order;
  },

  // 查看我的订单
  getOrderList: async (params?: OrderQueryParams) => {
    const response = await api.get<PaginatedResponse<Order>>('/others/api/orders/', { params });
    return response as unknown as PaginatedResponse<Order>;
  },

  // 获取订单详情
  getOrderDetail: async (id: number) => {
    const response = await api.get<Order>(`/others/api/orders/${id}/`);
    return response as unknown as Order;
  },

  // 取消订单
  cancelOrder: async (id: number) => {
    const response = await api.patch<Order>(`/others/api/orders/${id}/`, { order_status: 4 });
    return response as unknown as Order;
  },
};
