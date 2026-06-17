import React, { useState } from 'react';
import { Layout, Menu, Badge } from 'antd';
import { Outlet, useNavigate, useLocation } from 'react-router-dom';
import {
  HomeOutlined,
  ShoppingOutlined,
  ShoppingCartOutlined,
  HeartOutlined,
  GiftOutlined,
  FileTextOutlined,
  UserOutlined,
  LogoutOutlined,
} from '@ant-design/icons';
import { useAuthStore } from '../stores/authStore';

const { Header, Content, Footer, Sider } = Layout;

const MainLayout: React.FC = () => {
  const navigate = useNavigate();
  const location = useLocation();
  const { user, logout } = useAuthStore();
  const [collapsed, setCollapsed] = useState(false);

  const menuItems = [
    { key: '/', icon: <HomeOutlined />, label: '首页' },
    { key: '/products', icon: <ShoppingOutlined />, label: '商品列表' },
    { key: '/cart', icon: <ShoppingCartOutlined />, label: '购物车' },
    { key: '/favorites', icon: <HeartOutlined />, label: '我的收藏' },
    { key: '/coupons', icon: <GiftOutlined />, label: '优惠券' },
    { key: '/orders', icon: <FileTextOutlined />, label: '我的订单' },
    { key: '/profile', icon: <UserOutlined />, label: '个人中心' },
  ];

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider
        collapsible
        collapsed={collapsed}
        onCollapse={setCollapsed}
        style={{
          position: 'fixed',
          left: 0,
          top: 0,
          bottom: 0,
          height: '100vh',
          overflow: 'auto',
          zIndex: 100,
        }}
      >
        <div style={{ 
          height: 32, 
          margin: 16, 
          background: 'rgba(255, 255, 255, 0.2)',
          borderRadius: 6,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          color: 'white',
          fontWeight: 'bold',
          fontSize: collapsed ? 12 : 16
        }}>
          {collapsed ? '商城' : '购物商城'}
        </div>
        <Menu
          theme="dark"
          selectedKeys={[location.pathname]}
          mode="inline"
          items={menuItems}
          onClick={({ key }) => navigate(key)}
        />
      </Sider>
      <Layout style={{ marginLeft: collapsed ? 80 : 200, transition: 'margin-left 0.2s' }}>
        <Header style={{ 
          padding: '0 24px', 
          background: '#fff',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          boxShadow: '0 2px 8px rgba(0,0,0,0.1)'
        }}>
          <div style={{ fontSize: 18, fontWeight: 'bold' }}>
            DRF Shopping Mall
          </div>
          <div style={{ display: 'flex', alignItems: 'center', gap: 16 }}>
            <span>欢迎，{user?.username}</span>
            <Badge count={0} size="small">
              <ShoppingCartOutlined 
                style={{ fontSize: 20, cursor: 'pointer' }}
                onClick={() => navigate('/cart')}
              />
            </Badge>
            <LogoutOutlined 
              style={{ fontSize: 20, cursor: 'pointer' }}
              onClick={handleLogout}
              title="退出登录"
            />
          </div>
        </Header>
        <Content style={{ margin: '24px 16px' }}>
          <Outlet />
        </Content>
        <Footer style={{ textAlign: 'center' }}>
          DRF Shopping Mall ©{new Date().getFullYear()} Created with React + Ant Design
        </Footer>
      </Layout>
    </Layout>
  );
};

export default MainLayout;
