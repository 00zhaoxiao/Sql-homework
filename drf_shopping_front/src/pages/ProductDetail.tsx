import React, { useState, useEffect } from 'react';
import { Card, Row, Col, Image, Button, Descriptions, message, Tag, Result } from 'antd';
import { useParams } from 'react-router-dom';
import { ShoppingCartOutlined, HeartOutlined } from '@ant-design/icons';
import { productAPI } from '../api/product';
import { cartAPI } from '../api/cart';
import { favoriteAPI } from '../api/cart';
import type { Product } from '../types/product';

const ProductDetail: React.FC = () => {
  const { id } = useParams<{ id: string }>();
  const [product, setProduct] = useState<Product | null>(null);
  const [loading, setLoading] = useState(false);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);

  useEffect(() => {
    if (id) {
      fetchProductDetail(parseInt(id));
    }
  }, [id]);

  const fetchProductDetail = async (productId: number) => {
    try {
      setLoading(true);
      setErrorMsg(null);
      const data = await productAPI.getPublicProductDetail(productId);
      setProduct(data);
    } catch (error: any) {
      const msg = error.message || '获取商品详情失败';
      setErrorMsg(msg);
      message.error(msg);
      console.error('ProductDetail error:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleAddToCart = async () => {
    if (!product) return;
    try {
      await cartAPI.addToCart({ product: product.id, quantity: 1 });
      message.success('已添加到购物车');
    } catch (error: any) {
      message.error(error.message || '添加失败');
    }
  };

  const handleToggleFavorite = async () => {
    if (!product) return;
    try {
      const response = await favoriteAPI.toggleFavorite({ product: product.id });
      message.success(response.detail);
    } catch (error: any) {
      message.error(error.message || '操作失败');
    }
  };

  if (loading) {
    return <div style={{ textAlign: 'center', padding: 50 }}>加载中...</div>;
  }

  if (errorMsg || !product) {
    return (
      <Result
        status="error"
        title="加载失败"
        subTitle={errorMsg || '商品不存在'}
        extra={<Button onClick={() => id && fetchProductDetail(parseInt(id))}>重试</Button>}
      />
    );
  }

  const statusMap = {
    0: { text: '下架', color: 'default' },
    1: { text: '上架', color: 'success' },
    2: { text: '售罄', color: 'error' },
  };

  return (
    <div>
      <Card loading={loading}>
        <Row gutter={[24, 24]}>
          <Col xs={24} md={12}>
            <Image
              src={product.images[0]?.image || 'https://via.placeholder.com/600'}
              style={{ width: '100%', maxHeight: 500, objectFit: 'contain' }}
            />
          </Col>
          <Col xs={24} md={12}>
            <h1>{product.name}</h1>
            <div style={{ marginBottom: 16 }}>
              <Tag color={statusMap[product.status].color}>
                {statusMap[product.status].text}
              </Tag>
              {product.is_hot && <Tag color="red">热销</Tag>}
              {product.is_new && <Tag color="green">新品</Tag>}
            </div>
            
            <div style={{ marginBottom: 24 }}>
              <div style={{ fontSize: 32, color: '#ff4d4f', fontWeight: 'bold' }}>
                ¥{parseFloat(product.final_price as any).toFixed(2)}
              </div>
              {product.discount_price && (
                <div style={{ fontSize: 16, textDecoration: 'line-through', color: '#999' }}>
                  原价: ¥{parseFloat(product.price as any).toFixed(2)}
                </div>
              )}
            </div>

            <Descriptions column={1} bordered>
              <Descriptions.Item label="分类">{product.category.name}</Descriptions.Item>
              <Descriptions.Item label="品牌">{product.brand.name}</Descriptions.Item>
              <Descriptions.Item label="库存">{product.stock}</Descriptions.Item>
              <Descriptions.Item label="销量">{product.sales}</Descriptions.Item>
              <Descriptions.Item label="店铺">{product.seller.shop_name}</Descriptions.Item>
            </Descriptions>

            <div style={{ marginTop: 24 }}>
              <p>{product.description}</p>
            </div>

            <div style={{ marginTop: 24, display: 'flex', gap: 12 }}>
              <Button
                type="primary"
                size="large"
                icon={<ShoppingCartOutlined />}
                onClick={handleAddToCart}
                disabled={product.status !== 1 || product.stock === 0}
              >
                加入购物车
              </Button>
              <Button
                size="large"
                icon={<HeartOutlined />}
                onClick={handleToggleFavorite}
              >
                收藏
              </Button>
            </div>
          </Col>
        </Row>
      </Card>
    </div>
  );
};

export default ProductDetail;
