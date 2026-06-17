import React, { useState, useEffect } from 'react';
import { Card, Row, Col, Button, Empty, message, Spin, Typography } from 'antd';
import { HeartFilled } from '@ant-design/icons';
import { favoriteAPI } from '../api/cart';
import { productAPI } from '../api/product';
import { useNavigate } from 'react-router-dom';
import type { Product } from '../types/product';

const { Text } = Typography;

interface FavoriteItem {
  id: number;
  product: number | { id: number; name: string; price: number | string };
  created_time: string;
}

const Favorites: React.FC = () => {
  const navigate = useNavigate();
  const [favorites, setFavorites] = useState<FavoriteItem[]>([]);
  const [productMap, setProductMap] = useState<Record<number, Product>>({});
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    fetchFavorites();
  }, []);

  const fetchFavorites = async () => {
    try {
      setLoading(true);
      const data = await favoriteAPI.getFavoriteList() as unknown as FavoriteItem[];
      const list = Array.isArray(data) ? data : (data as any)?.results ?? [];
      setFavorites(list);

      // 如果 product 是 ID，批量获取商品详情
      const ids = list
        .map((f) => (typeof f.product === 'number' ? f.product : f.product.id))
        .filter(Boolean);

      if (ids.length > 0) {
        const results = await Promise.allSettled(
          ids.map((id) => productAPI.getPublicProductDetail(id))
        );
        const map: Record<number, Product> = {};
        results.forEach((r, i) => {
          if (r.status === 'fulfilled') map[ids[i]] = r.value;
        });
        setProductMap(map);
      }
    } catch (error) {
      message.error('获取收藏列表失败');
    } finally {
      setLoading(false);
    }
  };

  const handleRemoveFavorite = async (productId: number) => {
    try {
      await favoriteAPI.toggleFavorite({ product: productId });
      message.success('已取消收藏');
      fetchFavorites();
    } catch (error) {
      message.error('操作失败');
    }
  };

  return (
    <Spin spinning={loading}>
      <Card title="我的收藏">
        {favorites.length > 0 ? (
          <Row gutter={[16, 16]}>
            {favorites.map((fav) => {
              const productId = typeof fav.product === 'number' ? fav.product : fav.product.id;
              const product = productMap[productId];
              const name = product?.name ?? (typeof fav.product === 'object' ? fav.product.name : `商品 #${productId}`);
              const price = product?.final_price ?? (typeof fav.product === 'object' ? fav.product.price : undefined);

              return (
                <Col xs={24} sm={12} md={8} lg={6} key={fav.id}>
                  <Card
                    hoverable
                    cover={
                      product?.images?.[0]?.image ? (
                        <img
                          src={product.images[0].image}
                          alt={name}
                          style={{ height: 160, objectFit: 'cover' }}
                        />
                      ) : (
                        <div style={{ height: 160, display: 'flex', alignItems: 'center', justifyContent: 'center', background: '#fafafa' }}>
                          <HeartFilled style={{ fontSize: 48, color: '#ff4d4f' }} />
                        </div>
                      )
                    }
                    actions={[
                      <Button type="link" onClick={() => navigate(`/products/${productId}`)}>
                        查看详情
                      </Button>,
                      <Button type="link" danger onClick={() => handleRemoveFavorite(productId)}>
                        取消收藏
                      </Button>,
                    ]}
                  >
                    <Card.Meta
                      title={<Text ellipsis>{name}</Text>}
                      description={
                        price != null ? (
                          <Text style={{ color: '#ff4d4f', fontSize: 16, fontWeight: 'bold' }}>
                            ¥{parseFloat(price as any).toFixed(2)}
                          </Text>
                        ) : (
                          <Text type="secondary">价格加载中...</Text>
                        )
                      }
                    />
                  </Card>
                </Col>
              );
            })}
          </Row>
        ) : (
          <Empty description="暂无收藏商品" />
        )}
      </Card>
    </Spin>
  );
};

export default Favorites;
