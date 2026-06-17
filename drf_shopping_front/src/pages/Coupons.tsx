import React, { useState, useEffect } from 'react';
import { Card, Row, Col, Button, Empty, message, Tag, Statistic, Spin } from 'antd';
import { GiftOutlined } from '@ant-design/icons';
import { couponAPI } from '../api/coupon';
import type { Coupon, UserCoupon } from '../types/coupon';
import dayjs from 'dayjs';

const Coupons: React.FC = () => {
  const [availableCoupons, setAvailableCoupons] = useState<Coupon[]>([]);
  const [myCoupons, setMyCoupons] = useState<UserCoupon[]>([]);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    fetchCoupons();
  }, []);

  const fetchCoupons = async () => {
    try {
      setLoading(true);
      const [available, my] = await Promise.all([
        couponAPI.getAvailableCoupons(),
        couponAPI.getMyCoupons(),
      ]);
      // Axios 拦截器已经返回 response.data，所以直接使用
      setAvailableCoupons(available as Coupon[]);
      setMyCoupons(my as UserCoupon[]);
    } catch (error) {
      message.error('获取优惠券失败');
    } finally {
      setLoading(false);
    }
  };

  const handleClaim = async (couponId: number) => {
    try {
      await couponAPI.claimCoupon({ coupon: couponId });
      message.success('领取成功');
      fetchCoupons();
    } catch (error: any) {
      message.error(error.message || '领取失败');
    }
  };

  const couponTypeMap = {
    0: '满减券',
    1: '折扣券',
    2: '无门槛券',
  };

  const statusMap = {
    0: { text: '未使用', color: 'success' },
    1: { text: '已使用', color: 'default' },
    2: { text: '已过期', color: 'error' },
  };

  return (
    <Spin spinning={loading}>
      <div>
        <Card title="可领取优惠券" style={{ marginBottom: 24 }}>
        {availableCoupons.length > 0 ? (
          <Row gutter={[16, 16]}>
            {availableCoupons.map((coupon) => (
              <Col xs={24} sm={12} md={8} lg={6} key={coupon.id}>
                <Card>
                  <div style={{ textAlign: 'center' }}>
                    <GiftOutlined style={{ fontSize: 48, color: '#ff4d4f' }} />
                    <h3>{coupon.name}</h3>
                    <Tag>{couponTypeMap[coupon.coupon_type]}</Tag>
                    <Statistic
                      value={coupon.value}
                      prefix="¥"
                      precision={2}
                      styles={{
                        content: { color: '#ff4d4f', fontSize: 24 }
                      }}
                    />
                    <p>满 ¥{coupon.min_purchase} 可用</p>
                    <p>剩余: {coupon.remaining_count} / {coupon.total_count}</p>
                    <Button
                      type="primary"
                      onClick={() => handleClaim(coupon.id)}
                      disabled={coupon.remaining_count === 0}
                    >
                      立即领取
                    </Button>
                  </div>
                </Card>
              </Col>
            ))}
          </Row>
        ) : (
          <Empty description="暂无可领取优惠券" />
        )}
      </Card>

      <Card title="我的优惠券">
        {myCoupons.length > 0 ? (
          <Row gutter={[16, 16]}>
            {myCoupons.map((userCoupon) => (
              <Col xs={24} sm={12} md={8} lg={6} key={userCoupon.id}>
                <Card>
                  <div style={{ textAlign: 'center' }}>
                    <h3>{userCoupon.coupon.name}</h3>
                    <Tag color={statusMap[userCoupon.status].color}>
                      {statusMap[userCoupon.status].text}
                    </Tag>
                    <Statistic
                      value={userCoupon.coupon.value}
                      prefix="¥"
                      precision={2}
                      styles={{
                        content: { color: '#ff4d4f' }
                      }}
                    />
                    <p>领取时间: {dayjs(userCoupon.get_time).format('YYYY-MM-DD')}</p>
                  </div>
                </Card>
              </Col>
            ))}
          </Row>
        ) : (
          <Empty description="暂无优惠券" />
        )}
      </Card>
    </div>
    </Spin>
  );
};

export default Coupons;
