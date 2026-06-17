import React, { useState, useEffect } from 'react';
import {
  Row, Col, Card, Input, Statistic, Badge, List,
  Avatar, Tag, Button, Spin, Empty, Typography, InputNumber,
} from 'antd';
import {
  SearchOutlined, ShoppingCartOutlined, HeartOutlined,
  FileTextOutlined, UserOutlined, GiftOutlined,
  ShoppingOutlined, RightOutlined,
} from '@ant-design/icons';
import { useNavigate } from 'react-router-dom';
import { useAuthStore } from '../stores/authStore';
import { cartAPI, favoriteAPI } from '../api/cart';
import { orderAPI } from '../api/order';
import { couponAPI } from '../api/coupon';
import { productAPI } from '../api/product';
import type { Order } from '../types/order';
import type { UserCoupon } from '../types/coupon';
import type { Product } from '../types/product';

const { Title, Text } = Typography;

// 后端实际返回的购物车结构
interface CartItemRaw {
  id: number;
  product: number;
  product_name: string;
  product_price: string;
  product_status: number;
  quantity: number;
  selected: boolean;
  subtotal: string;
  _image?: string;
}

const orderStatusMap: Record<number, { label: string; color: string }> = {
  0: { label: '待支付', color: 'gold' },
  1: { label: '待发货', color: 'blue' },
  2: { label: '待收货', color: 'cyan' },
  3: { label: '已完成', color: 'green' },
  4: { label: '已取消', color: 'default' },
  5: { label: '售后中', color: 'red' },
};

const Home: React.FC = () => {
  const navigate = useNavigate();
  const { user } = useAuthStore();
  const [searchValue, setSearchValue] = useState('');

  const [cartItems, setCartItems] = useState<CartItemRaw[]>([]);
  const [orders, setOrders] = useState<Order[]>([]);
  const [myCoupons, setMyCoupons] = useState<UserCoupon[]>([]);
  const [favorites, setFavorites] = useState<any[]>([]);
  const [hotProducts, setHotProducts] = useState<Product[]>([]);

  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchAll();
  }, []);

  const fetchAll = async () => {
    setLoading(true);
    try {
      const [cartRes, orderRes, couponRes, favRes, hotRes] = await Promise.allSettled([
        cartAPI.getCartList(),
        orderAPI.getOrderList({ page: 1, size: 3 }),
        couponAPI.getMyCoupons(),
        favoriteAPI.getFavoriteList(),
        productAPI.getPublicProducts({ page: 1, size: 4, ordering: '-sales' }),
      ]);

      if (cartRes.status === 'fulfilled') {
        const list = (Array.isArray(cartRes.value) ? cartRes.value : (cartRes.value as any)?.results ?? []) as CartItemRaw[];
        setCartItems(list);
        // 批量获取购物车商品图片
        const ids = list.map((i) => i.product);
        if (ids.length > 0) {
          const imgResults = await Promise.allSettled(ids.map((id) => productAPI.getPublicProductDetail(id)));
          const imageMap: Record<number, string> = {};
          imgResults.forEach((r, i) => {
            if (r.status === 'fulfilled') imageMap[ids[i]] = r.value.images?.[0]?.image || '';
          });
          setCartItems(list.map((item) => ({ ...item, _image: imageMap[item.product] || '' })));
        }
      }
      if (orderRes.status === 'fulfilled') {
        const orderData = orderRes.value;
        setOrders(Array.isArray(orderData) ? orderData : (orderData as any)?.results ?? []);
      }
      if (couponRes.status === 'fulfilled') {
        const couponData = couponRes.value;
        setMyCoupons(Array.isArray(couponData) ? couponData : (couponData as any)?.results ?? []);
      }
      if (favRes.status === 'fulfilled') {
        const favData = favRes.value as any;
        setFavorites(Array.isArray(favData) ? favData : favData?.results ?? []);
      }
      if (hotRes.status === 'fulfilled') {
        const hotData = hotRes.value;
        setHotProducts(Array.isArray(hotData) ? hotData : (hotData as any)?.results ?? []);
      }
    } finally {
      setLoading(false);
    }
  };

  const handleCartQuantityChange = async (id: number, quantity: number) => {
    try {
      await cartAPI.updateCartItem(id, { quantity });
      setCartItems((prev) => prev.map((item) =>
        item.id === id
          ? { ...item, quantity, subtotal: (parseFloat(item.product_price) * quantity).toFixed(2) }
          : item
      ));
    } catch {
      // ignore
    }
  };

  const cartTotal = (cartItems ?? []).reduce((sum, item) => sum + parseFloat(item.subtotal as any), 0);
  const unusedCoupons = (myCoupons ?? []).filter((c) => c.status === 0);
  const pendingOrders = (orders ?? []).filter((o) => o.order_status === 0 || o.order_status === 1);

  const handleSearch = (value: string) => {
    if (value.trim()) {
      navigate(`/products?search=${encodeURIComponent(value.trim())}`);
    }
  };

  return (
    <Spin spinning={loading}>
      <div style={{ padding: '0 4px' }}>

        {/* 欢迎栏 + 搜索 */}
        <Card
          style={{
            marginBottom: 24,
            background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
            border: 'none',
          }}
          styles={{ body: { padding: '28px 32px' } }}
        >
          <Row align="middle" gutter={[24, 16]}>
            <Col flex="auto">
              <Title level={3} style={{ color: '#fff', margin: 0 }}>
                你好，{user?.username || '用户'} 👋
              </Title>
              <Text style={{ color: 'rgba(255,255,255,0.8)', fontSize: 14 }}>
                欢迎回到购物商城，今天想买点什么？
              </Text>
            </Col>
            <Col xs={24} md={10}>
              <Input.Search
                size="large"
                placeholder="搜索商品..."
                value={searchValue}
                onChange={(e) => setSearchValue(e.target.value)}
                onSearch={handleSearch}
                enterButton={<><SearchOutlined /> 搜索</>}
                style={{ borderRadius: 8 }}
              />
            </Col>
          </Row>
        </Card>

        {/* 统计卡片 */}
        <Row gutter={[16, 16]} style={{ marginBottom: 24 }}>
          {[
            {
              title: '购物车',
              icon: <ShoppingCartOutlined style={{ fontSize: 28, color: '#1890ff' }} />,
              value: cartItems.length,
              suffix: '件商品',
              desc: `合计 ¥${cartTotal.toFixed(2)}`,
              color: '#e6f7ff',
              border: '#91d5ff',
              path: '/cart',
            },
            {
              title: '我的订单',
              icon: <FileTextOutlined style={{ fontSize: 28, color: '#52c41a' }} />,
              value: orders.length,
              suffix: '笔订单',
              desc: pendingOrders.length > 0 ? `${pendingOrders.length} 笔待处理` : '暂无待处理',
              color: '#f6ffed',
              border: '#b7eb8f',
              path: '/orders',
            },
            {
              title: '我的收藏',
              icon: <HeartOutlined style={{ fontSize: 28, color: '#eb2f96' }} />,
              value: favorites.length,
              suffix: '件商品',
              desc: '查看收藏列表',
              color: '#fff0f6',
              border: '#ffadd2',
              path: '/favorites',
            },
            {
              title: '我的优惠券',
              icon: <GiftOutlined style={{ fontSize: 28, color: '#fa8c16' }} />,
              value: unusedCoupons.length,
              suffix: '张可用',
              desc: `共 ${myCoupons.length} 张优惠券`,
              color: '#fff7e6',
              border: '#ffd591',
              path: '/coupons',
            },
          ].map((item) => (
            <Col xs={12} sm={12} md={6} key={item.title}>
              <Card
                hoverable
                onClick={() => navigate(item.path)}
                style={{
                  background: item.color,
                  border: `1px solid ${item.border}`,
                  cursor: 'pointer',
                  height: '100%',
                }}
                styles={{ body: { padding: '20px 24px' } }}
              >
                <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 12 }}>
                  {item.icon}
                  <Text strong style={{ fontSize: 15 }}>{item.title}</Text>
                </div>
                <div style={{ fontSize: 22, fontWeight: 700 }}>
                  <Statistic value={item.value} suffix={item.suffix} />
                </div>
                <Text type="secondary" style={{ fontSize: 12, marginTop: 4, display: 'block' }}>
                  {item.desc}
                </Text>
                <div style={{ textAlign: 'right', marginTop: 8 }}>
                  <Text style={{ color: '#1890ff', fontSize: 12 }}>
                    查看详情 <RightOutlined />
                  </Text>
                </div>
              </Card>
            </Col>
          ))}
        </Row>

        <Row gutter={[16, 16]}>
          {/* 最新订单 */}
          <Col xs={24} lg={12}>
            <Card
              title={
                <span><FileTextOutlined style={{ marginRight: 8, color: '#52c41a' }} />最新订单</span>
              }
              extra={
                <Button type="link" size="small" onClick={() => navigate('/orders')}>
                  全部订单 <RightOutlined />
                </Button>
              }
              style={{ height: '100%' }}
            >
              {orders.length > 0 ? (
                <List
                  dataSource={orders}
                  renderItem={(order) => (
                    <List.Item
                      style={{ cursor: 'pointer', padding: '10px 0' }}
                      onClick={() => navigate('/orders')}
                      extra={
                        <Text strong style={{ color: '#ff4d4f' }}>
                          ¥{parseFloat(order.pay_amount as any).toFixed(2)}
                        </Text>
                      }
                    >
                      <List.Item.Meta
                        avatar={<Avatar icon={<ShoppingOutlined />} style={{ background: '#1890ff' }} />}
                        title={
                          <span>
                            <Text style={{ fontSize: 12, color: '#666' }}>
                              {order.order_number}
                            </Text>
                          </span>
                        }
                        description={
                          <Tag color={orderStatusMap[order.order_status]?.color}>
                            {orderStatusMap[order.order_status]?.label}
                          </Tag>
                        }
                      />
                    </List.Item>
                  )}
                />
              ) : (
                <Empty description="暂无订单" image={Empty.PRESENTED_IMAGE_SIMPLE} />
              )}
            </Card>
          </Col>

          {/* 购物车预览 */}
          <Col xs={24} lg={12}>
            <Card
              title={
                <span>
                  <ShoppingCartOutlined style={{ marginRight: 8, color: '#1890ff' }} />
                  购物车
                  {cartItems.length > 0 && (
                    <Badge count={cartItems.length} style={{ marginLeft: 8 }} />
                  )}
                </span>
              }
              extra={
                <Button type="link" size="small" onClick={() => navigate('/cart')}>
                  去购物车 <RightOutlined />
                </Button>
              }
              style={{ height: '100%' }}
            >
              {cartItems.length > 0 ? (
                <>
                  <List
                    dataSource={cartItems.slice(0, 4)}
                    renderItem={(item) => (
                      <List.Item style={{ padding: '8px 0' }}>
                        <div style={{ display: 'flex', alignItems: 'center', gap: 10, width: '100%' }}>
                          <Avatar
                            shape="square"
                            size={48}
                            src={item._image || undefined}
                            icon={!item._image ? <ShoppingOutlined /> : undefined}
                            style={{ flexShrink: 0, cursor: 'pointer' }}
                            onClick={() => navigate(`/products/${item.product}`)}
                          />
                          <div style={{ flex: 1, minWidth: 0 }}>
                            <Text
                              ellipsis
                              style={{ display: 'block', cursor: 'pointer', fontWeight: 500 }}
                              onClick={() => navigate(`/products/${item.product}`)}
                            >
                              {item.product_name}
                            </Text>
                            <Text style={{ color: '#ff4d4f', fontSize: 13 }}>
                              ¥{parseFloat(item.product_price).toFixed(2)}
                            </Text>
                          </div>
                          <InputNumber
                            min={1}
                            max={99}
                            size="small"
                            value={item.quantity}
                            style={{ width: 70 }}
                            onChange={(val) => val && handleCartQuantityChange(item.id, val)}
                          />
                          <Text strong style={{ color: '#ff4d4f', minWidth: 64, textAlign: 'right' }}>
                            ¥{parseFloat(item.subtotal).toFixed(2)}
                          </Text>
                        </div>
                      </List.Item>
                    )}
                  />
                  {cartItems.length > 4 && (
                    <Text type="secondary" style={{ fontSize: 12 }}>
                      还有 {cartItems.length - 4} 件商品...
                    </Text>
                  )}
                  <div style={{ marginTop: 12, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                    <Text>合计：<Text strong style={{ color: '#ff4d4f', fontSize: 16 }}>¥{cartTotal.toFixed(2)}</Text></Text>
                    <Button type="primary" size="small" onClick={() => navigate('/cart')}>
                      去结算
                    </Button>
                  </div>
                </>
              ) : (
                <Empty description="购物车是空的" image={Empty.PRESENTED_IMAGE_SIMPLE}>
                  <Button type="primary" onClick={() => navigate('/products')}>
                    去逛逛
                  </Button>
                </Empty>
              )}
            </Card>
          </Col>

          {/* 个人信息快捷入口 */}
          <Col xs={24} lg={12}>
            <Card
              title={
                <span><UserOutlined style={{ marginRight: 8, color: '#722ed1' }} />个人中心</span>
              }
              extra={
                <Button type="link" size="small" onClick={() => navigate('/profile')}>
                  编辑资料 <RightOutlined />
                </Button>
              }
            >
              <Row gutter={[0, 16]}>
                <Col span={24}>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 16 }}>
                    <Avatar size={56} icon={<UserOutlined />} style={{ background: '#722ed1' }} />
                    <div>
                      <Text strong style={{ fontSize: 16, display: 'block' }}>
                        {user?.username}
                      </Text>
                      <Text type="secondary" style={{ fontSize: 13 }}>
                        {user?.email || '未设置邮箱'}
                      </Text>
                    </div>
                  </div>
                </Col>
                <Col span={24}>
                  <Row gutter={[8, 8]}>
                    {[
                      { label: '我的订单', icon: <FileTextOutlined />, path: '/orders', color: '#52c41a' },
                      { label: '我的收藏', icon: <HeartOutlined />, path: '/favorites', color: '#eb2f96' },
                      { label: '优惠券', icon: <GiftOutlined />, path: '/coupons', color: '#fa8c16' },
                      { label: '地址管理', icon: <UserOutlined />, path: '/profile', color: '#722ed1' },
                    ].map((item) => (
                      <Col span={12} key={item.label}>
                        <Button
                          block
                          icon={item.icon}
                          onClick={() => navigate(item.path)}
                          style={{ textAlign: 'left', color: item.color, borderColor: item.color }}
                        >
                          {item.label}
                        </Button>
                      </Col>
                    ))}
                  </Row>
                </Col>
              </Row>
            </Card>
          </Col>

          {/* 热门商品 */}
          <Col xs={24} lg={12}>
            <Card
              title={
                <span>
                  <ShoppingOutlined style={{ marginRight: 8, color: '#ff4d4f' }} />
                  热门商品
                </span>
              }
              extra={
                <Button type="link" size="small" onClick={() => navigate('/products')}>
                  查看全部 <RightOutlined />
                </Button>
              }
            >
              {hotProducts.length > 0 ? (
                <List
                  dataSource={hotProducts}
                  renderItem={(product) => (
                    <List.Item
                      style={{ cursor: 'pointer', padding: '8px 0' }}
                      onClick={() => navigate(`/products/${product.id}`)}
                      extra={
                        <Text strong style={{ color: '#ff4d4f' }}>
                          ¥{parseFloat(product.final_price as any).toFixed(2)}
                        </Text>
                      }
                    >
                      <List.Item.Meta
                        avatar={
                          <Avatar
                            shape="square"
                            size={40}
                            src={product.images[0]?.image}
                            icon={<ShoppingOutlined />}
                          />
                        }
                        title={
                          <Text ellipsis style={{ maxWidth: 160 }}>
                            {product.name}
                          </Text>
                        }
                        description={
                          <Text type="secondary" style={{ fontSize: 12 }}>
                            销量 {product.sales}
                          </Text>
                        }
                      />
                    </List.Item>
                  )}
                />
              ) : (
                <Empty description="暂无热门商品" image={Empty.PRESENTED_IMAGE_SIMPLE} />
              )}
            </Card>
          </Col>
        </Row>
      </div>
    </Spin>
  );
};

export default Home;