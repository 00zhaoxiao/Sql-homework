import React, { useState, useEffect } from 'react';
import {
  Card, Row, Col, Input, Select, Slider, Button,
  Tag, Spin, Empty, Pagination, Typography, Space,
} from 'antd';
import {
  SearchOutlined, ShoppingCartOutlined, HeartOutlined, FireOutlined, StarOutlined,
} from '@ant-design/icons';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { productAPI } from '../api/product';
import { cartAPI, favoriteAPI } from '../api/cart';
import { message } from 'antd';
import type { Product, Category, Brand } from '../types/product';

const { Text, Title } = Typography;

const Products: React.FC = () => {
  const navigate = useNavigate();
  const [searchParams, setSearchParams] = useSearchParams();

  const [products, setProducts] = useState<Product[]>([]);
  const [categories, setCategories] = useState<Category[]>([]);
  const [brands, setBrands] = useState<Brand[]>([]);
  const [loading, setLoading] = useState(false);
  const [total, setTotal] = useState(0);

  const [search, setSearch] = useState(searchParams.get('search') || '');
  const [category, setCategory] = useState<number | undefined>();
  const [brand, setBrand] = useState<number | undefined>();
  const [ordering, setOrdering] = useState('-created_time');
  const [page, setPage] = useState(1);
  const pageSize = 12;

  useEffect(() => {
    productAPI.getCategories().then((data) => {
      setCategories(Array.isArray(data) ? data : (data as any)?.results ?? []);
    }).catch(() => {});
    productAPI.getBrands().then((data) => {
      setBrands(Array.isArray(data) ? data : (data as any)?.results ?? []);
    }).catch(() => {});
  }, []);

  useEffect(() => {
    fetchProducts();
  }, [page, category, brand, ordering]);

  const fetchProducts = async (searchVal?: string) => {
    setLoading(true);
    try {
      const params: any = {
        page,
        size: pageSize,
        ordering,
      };
      const q = searchVal !== undefined ? searchVal : search;
      if (q) params.search = q;
      if (category) params.category = category;
      if (brand) params.brand = brand;

      const res = await productAPI.getPublicProducts(params);
      const data = res as any;
      setProducts(Array.isArray(data) ? data : data?.results ?? []);
      setTotal(Array.isArray(data) ? data.length : data?.count ?? 0);
    } catch {
      message.error('获取商品列表失败');
    } finally {
      setLoading(false);
    }
  };

  const handleSearch = (val: string) => {
    setSearch(val);
    setPage(1);
    fetchProducts(val);
  };

  const handleAddToCart = async (e: React.MouseEvent, product: Product) => {
    e.stopPropagation();
    try {
      await cartAPI.addToCart({ product: product.id, quantity: 1 });
      message.success('已加入购物车');
    } catch (err: any) {
      message.error(err.message || '加入购物车失败');
    }
  };

  const handleToggleFavorite = async (e: React.MouseEvent, product: Product) => {
    e.stopPropagation();
    try {
      const res = await favoriteAPI.toggleFavorite({ product: product.id });
      message.success(res.detail || '操作成功');
    } catch (err: any) {
      message.error(err.message || '操作失败');
    }
  };

  return (
    <div>
      {/* 筛选栏 */}
      <Card style={{ marginBottom: 16 }}>
        <Row gutter={[12, 12]} align="middle">
          <Col xs={24} sm={8}>
            <Input.Search
              placeholder="搜索商品名称..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              onSearch={handleSearch}
              enterButton={<><SearchOutlined /> 搜索</>}
              allowClear
            />
          </Col>
          <Col xs={12} sm={4}>
            <Select
              value={category ?? 0}
              style={{ width: '100%' }}
              onChange={(val) => { setCategory(val === 0 ? undefined : val); setPage(1); }}
              options={[
                { value: 0, label: '全部分类' },
                ...categories.map((c) => ({ value: c.id, label: c.name })),
              ]}
            />
          </Col>
          <Col xs={12} sm={4}>
            <Select
              value={brand ?? 0}
              style={{ width: '100%' }}
              onChange={(val) => { setBrand(val === 0 ? undefined : val); setPage(1); }}
              options={[
                { value: 0, label: '全部品牌' },
                ...brands.map((b) => ({ value: b.id, label: b.name })),
              ]}
            />
          </Col>
          <Col xs={24} sm={8}>
            <Select
              style={{ width: '100%' }}
              value={ordering}
              onChange={(val) => { setOrdering(val); setPage(1); }}
              options={[
                { value: '-created_time', label: '最新上架' },
                { value: '-sales', label: '销量最高' },
                { value: 'final_price', label: '价格从低到高' },
                { value: '-final_price', label: '价格从高到低' },
              ]}
            />
          </Col>
        </Row>
      </Card>

      {/* 商品列表 */}
      <Spin spinning={loading}>
        {products.length > 0 ? (
          <>
            <Row gutter={[16, 16]}>
              {products.map((product) => (
                <Col xs={24} sm={12} md={8} lg={6} key={product.id}>
                  <Card
                    hoverable
                    onClick={() => navigate(`/products/${product.id}`)}
                    cover={
                      <div style={{ height: 200, overflow: 'hidden', position: 'relative' }}>
                        <img
                          src={product.images?.[0]?.image || 'https://via.placeholder.com/300x200?text=暂无图片'}
                          alt={product.name}
                          style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                        />
                        {/* 标签 */}
                        <div style={{ position: 'absolute', top: 8, left: 8, display: 'flex', gap: 4, flexWrap: 'wrap' }}>
                          {product.is_hot && <Tag color="red" icon={<FireOutlined />}>热销</Tag>}
                          {product.is_new && <Tag color="green" icon={<StarOutlined />}>新品</Tag>}
                          {product.status === 2 && <Tag color="default">售罄</Tag>}
                        </div>
                      </div>
                    }
                    styles={{ body: { padding: '12px 16px' } }}
                    actions={[
                      <Button
                        type="link"
                        icon={<ShoppingCartOutlined />}
                        size="small"
                        disabled={product.status !== 1 || product.stock === 0}
                        onClick={(e) => handleAddToCart(e, product)}
                      >
                        加入购物车
                      </Button>,
                      <Button
                        type="link"
                        icon={<HeartOutlined />}
                        size="small"
                        onClick={(e) => handleToggleFavorite(e, product)}
                      >
                        收藏
                      </Button>,
                    ]}
                  >
                    <Text ellipsis style={{ display: 'block', fontWeight: 500, marginBottom: 4 }}>
                      {product.name}
                    </Text>
                    <Space align="baseline">
                      <Text style={{ color: '#ff4d4f', fontSize: 18, fontWeight: 700 }}>
                        ¥{parseFloat(product.final_price as any).toFixed(2)}
                      </Text>
                      {product.discount_price && (
                        <Text delete type="secondary" style={{ fontSize: 12 }}>
                          ¥{parseFloat(product.price as any).toFixed(2)}
                        </Text>
                      )}
                    </Space>
                    <br />
                    <Text type="secondary" style={{ fontSize: 12 }}>
                      销量 {product.sales} · 库存 {product.stock}
                    </Text>
                  </Card>
                </Col>
              ))}
            </Row>

            <div style={{ textAlign: 'center', marginTop: 24 }}>
              <Pagination
                current={page}
                total={total}
                pageSize={pageSize}
                onChange={(p) => setPage(p)}
                showSizeChanger={false}
                showTotal={(t) => `共 ${t} 件商品`}
              />
            </div>
          </>
        ) : (
          !loading && <Empty description="暂无商品" style={{ marginTop: 60 }} />
        )}
      </Spin>
    </div>
  );
};

export default Products;
