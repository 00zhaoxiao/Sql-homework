import React, { useState, useEffect } from 'react';
import { Card, Table, Button, Checkbox, InputNumber, Empty, message, Divider, Typography, Avatar } from 'antd';
import type { ColumnsType } from 'antd/es/table';
import { DeleteOutlined, ShoppingOutlined } from '@ant-design/icons';
import { cartAPI } from '../api/cart';
import { productAPI } from '../api/product';
import { useCartStore } from '../stores/cartStore';
import { useNavigate } from 'react-router-dom';

const { Text } = Typography;

interface CartItemRaw {
  id: number;
  product: number;
  product_name: string;
  product_price: string;
  product_status: number;
  quantity: number;
  selected: boolean;
  subtotal: string;
  created_time: string;
  // 前端补充的图片
  _image?: string;
}

const Cart: React.FC = () => {
  const navigate = useNavigate();
  const [cartItems, setCartItems] = useState<CartItemRaw[]>([]);
  const [loading, setLoading] = useState(false);
  const { selectedIds, toggleSelect } = useCartStore();

  const allSelected = cartItems.length > 0 && cartItems.every((item) => selectedIds.includes(item.id));
  const indeterminate = cartItems.some((item) => selectedIds.includes(item.id)) && !allSelected;

  const handleSelectAll = (checked: boolean) => {
    const ids = cartItems.map((item) => item.id);
    if (checked) {
      useCartStore.setState({ selectedIds: ids });
    } else {
      useCartStore.setState({ selectedIds: [] });
    }
  };

  useEffect(() => {
    fetchCartList();
  }, []);

  const fetchCartList = async () => {
    try {
      setLoading(true);
      const data = await cartAPI.getCartList() as unknown as CartItemRaw[];
      const list = Array.isArray(data) ? data : (data as any)?.results ?? [];
      setCartItems(list);

      // 批量获取商品图片
      const ids: number[] = list.map((item: CartItemRaw) => item.product);
      if (ids.length > 0) {
        const results = await Promise.allSettled(ids.map((id: number) => productAPI.getPublicProductDetail(id)));
        const imageMap: Record<number, string> = {};
        results.forEach((r, i) => {
          if (r.status === 'fulfilled') {
            imageMap[ids[i]] = r.value.images?.[0]?.image || '';
          }
        });
        setCartItems(list.map((item: CartItemRaw) => ({ ...item, _image: imageMap[item.product] || '' })));
      }
    } catch (error) {
      message.error('获取购物车失败');
    } finally {
      setLoading(false);
    }
  };

  const handleUpdateQuantity = async (id: number, quantity: number) => {
    try {
      await cartAPI.updateCartItem(id, { quantity });
      fetchCartList();
    } catch (error) {
      message.error('更新数量失败');
    }
  };

  const handleDelete = async (id: number) => {
    try {
      await cartAPI.deleteCartItem(id);
      message.success('删除成功');
      fetchCartList();
    } catch (error) {
      message.error('删除失败');
    }
  };

  const totalAmount = cartItems
    .filter((item) => selectedIds.includes(item.id))
    .reduce((sum, item) => sum + parseFloat(item.subtotal || '0'), 0);

  const columns: ColumnsType<CartItemRaw> = [
    {
      title: (
        <Checkbox
          checked={allSelected}
          indeterminate={indeterminate}
          onChange={(e) => handleSelectAll(e.target.checked)}
        >
          全选
        </Checkbox>
      ),
      width: 80,
      render: (_, record) => (
        <Checkbox
          checked={selectedIds.includes(record.id)}
          onChange={() => toggleSelect(record.id)}
        />
      ),
    },
    {
      title: '商品',
      render: (_, record) => (
        <div
          style={{ display: 'flex', alignItems: 'center', gap: 12, cursor: 'pointer' }}
          onClick={() => navigate(`/products/${record.product}`)}
        >
          <Avatar
            shape="square"
            size={60}
            src={record._image || undefined}
            icon={!record._image ? <ShoppingOutlined /> : undefined}
            style={{ flexShrink: 0 }}
          />
          <Text ellipsis style={{ maxWidth: 200 }}>{record.product_name}</Text>
        </div>
      ),
    },
    {
      title: '单价',
      render: (_, record) => (
        <Text>¥{parseFloat(record.product_price).toFixed(2)}</Text>
      ),
    },
    {
      title: '数量',
      dataIndex: 'quantity',
      render: (quantity, record) => (
        <InputNumber
          min={1}
          max={99}
          value={quantity}
          onChange={(value) => value && handleUpdateQuantity(record.id, value)}
        />
      ),
    },
    {
      title: '小计',
      render: (_, record) => (
        <Text style={{ color: '#ff4d4f', fontWeight: 'bold' }}>
          ¥{parseFloat(record.subtotal).toFixed(2)}
        </Text>
      ),
    },
    {
      title: '操作',
      render: (_, record) => (
        <Button danger icon={<DeleteOutlined />} onClick={() => handleDelete(record.id)}>
          删除
        </Button>
      ),
    },
  ];

  return (
    <div>
      <Card title="购物车">
        {cartItems.length > 0 ? (
          <>
            <Table
              columns={columns}
              dataSource={cartItems}
              rowKey="id"
              loading={loading}
              pagination={false}
            />
            <Divider />
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                已选择 {selectedIds.length} 件商品，合计：
                <Text style={{ color: '#ff4d4f', fontSize: 24, fontWeight: 'bold' }}>
                  ¥{totalAmount.toFixed(2)}
                </Text>
              </div>
              <Button
                type="primary"
                size="large"
                disabled={selectedIds.length === 0}
                onClick={() => navigate('/checkout')}
              >
                去结算
              </Button>
            </div>
          </>
        ) : (
          <Empty description="购物车是空的" />
        )}
      </Card>
    </div>
  );
};

export default Cart;
