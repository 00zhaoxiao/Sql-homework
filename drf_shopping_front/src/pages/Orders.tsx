import React, { useState, useEffect } from 'react';
import { Table, Tag, Button, Card, message, Modal } from 'antd';
import type { ColumnsType } from 'antd/es/table';
import { useNavigate } from 'react-router-dom';
import { orderAPI } from '../api/order';
import type { Order } from '../types/order';
import dayjs from 'dayjs';

const Orders: React.FC = () => {
  const navigate = useNavigate();
  const [orders, setOrders] = useState<Order[]>([]);
  const [loading, setLoading] = useState(false);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(1);

  useEffect(() => {
    fetchOrders();
  }, [page]);

  const fetchOrders = async () => {
    try {
      setLoading(true);
      const response = await orderAPI.getOrderList({ page, size: 10 });
      const data = response as any;
      setOrders(Array.isArray(data) ? data : data?.results ?? []);
      setTotal(Array.isArray(data) ? data.length : data?.count ?? 0);
    } catch (error) {
      message.error('获取订单列表失败');
    } finally {
      setLoading(false);
    }
  };

  const handleCancelOrder = async (id: number) => {
    Modal.confirm({
      title: '确认取消',
      content: '确定要取消这个订单吗？',
      onOk: async () => {
        try {
          await orderAPI.cancelOrder(id);
          message.success('订单已取消');
          fetchOrders();
        } catch (error) {
          message.error('取消失败');
        }
      },
    });
  };

  const orderStatusMap = {
    0: { text: '待支付', color: 'warning' },
    1: { text: '待发货', color: 'processing' },
    2: { text: '待收货', color: 'cyan' },
    3: { text: '已完成', color: 'success' },
    4: { text: '已取消', color: 'default' },
    5: { text: '售后中', color: 'error' },
  };

  const paymentStatusMap = {
    0: { text: '未支付', color: 'default' },
    1: { text: '已支付', color: 'success' },
    2: { text: '支付失败', color: 'error' },
    3: { text: '退款中', color: 'warning' },
    4: { text: '已退款', color: 'default' },
  };

  const columns: ColumnsType<Order> = [
    {
      title: '订单号',
      dataIndex: 'order_number',
      width: 200,
    },
    {
      title: '订单状态',
      dataIndex: 'order_status',
      render: (status) => (
        <Tag color={orderStatusMap[status as keyof typeof orderStatusMap].color}>
          {orderStatusMap[status as keyof typeof orderStatusMap].text}
        </Tag>
      ),
    },
    {
      title: '支付状态',
      dataIndex: 'payment_status',
      render: (status) => (
        <Tag color={paymentStatusMap[status as keyof typeof paymentStatusMap].color}>
          {paymentStatusMap[status as keyof typeof paymentStatusMap].text}
        </Tag>
      ),
    },
    {
      title: '订单金额',
      dataIndex: 'pay_amount',
      render: (amount) => (
        <span style={{ color: '#ff4d4f', fontWeight: 'bold' }}>
          ¥{parseFloat(amount as any).toFixed(2)}
        </span>
      ),
    },
    {
      title: '商品数量',
      dataIndex: 'items',
      render: (items) => `${items.length} 件`,
    },
    {
      title: '下单时间',
      dataIndex: 'created_time',
      render: (time) => dayjs(time).format('YYYY-MM-DD HH:mm:ss'),
    },
    {
      title: '操作',
      key: 'action',
      render: (_, record) => (
        <div>
          <Button
            type="link"
            onClick={() => navigate(`/orders/${record.id}`)}
          >
            查看详情
          </Button>
          {record.order_status === 0 && (
            <Button
              type="link"
              danger
              onClick={() => handleCancelOrder(record.id)}
            >
              取消订单
            </Button>
          )}
        </div>
      ),
    },
  ];

  return (
    <Card title="我的订单">
      <Table
        columns={columns}
        dataSource={orders}
        rowKey="id"
        loading={loading}
        pagination={{
          current: page,
          total,
          pageSize: 10,
          onChange: setPage,
        }}
      />
    </Card>
  );
};

export default Orders;
