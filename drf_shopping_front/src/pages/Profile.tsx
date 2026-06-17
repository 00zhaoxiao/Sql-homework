import React, { useState, useEffect } from 'react';
import { Card, Tabs, Form, Input, Button, Table, message, Modal, Descriptions } from 'antd';
import type { ColumnsType } from 'antd/es/table';
import { userAPI } from '../api/user';
import { useAuthStore } from '../stores/authStore';
import type { Address, CreateAddressRequest } from '../types/user';

const Profile: React.FC = () => {
  const { user } = useAuthStore();
  const [addresses, setAddresses] = useState<Address[]>([]);
  const [form] = Form.useForm();
  const [addressForm] = Form.useForm();
  const [sellerForm] = Form.useForm();

  useEffect(() => {
    fetchAddresses();
  }, []);

  const fetchAddresses = async () => {
    try {
      const data = await userAPI.getAddressList();
      setAddresses(data);
    } catch (error) {
      message.error('获取地址列表失败');
    }
  };

  const handleUpdateProfile = async (values: any) => {
    if (!user) return;
    try {
      await userAPI.updateUserInfo(user.id, values);
      message.success('更新成功');
    } catch (error: any) {
      message.error(error.message || '更新失败');
    }
  };

  const handleAddAddress = async (values: CreateAddressRequest) => {
    try {
      await userAPI.createAddress(values);
      message.success('添加成功');
      addressForm.resetFields();
      fetchAddresses();
    } catch (error: any) {
      message.error(error.message || '添加失败');
    }
  };

  const handleDeleteAddress = (id: number) => {
    Modal.confirm({
      title: '确认删除',
      content: '确定要删除这个地址吗？',
      onOk: async () => {
        try {
          await userAPI.deleteAddress(id);
          message.success('删除成功');
          fetchAddresses();
        } catch (error) {
          message.error('删除失败');
        }
      },
    });
  };

  const handleApplySeller = async (values: any) => {
    try {
      await userAPI.applySeller(values);
      message.success('申请提交成功，请等待审核');
      sellerForm.resetFields();
    } catch (error: any) {
      message.error(error.message || '申请失败');
    }
  };

  const addressColumns: ColumnsType<Address> = [
    { title: '收货人', dataIndex: 'receiver_name' },
    { title: '电话', dataIndex: 'phone' },
    { 
      title: '地址', 
      render: (_, record) => record.full_address 
    },
    { 
      title: '默认', 
      dataIndex: 'is_default',
      render: (isDefault) => isDefault ? '是' : '否'
    },
    {
      title: '操作',
      render: (_, record) => (
        <Button danger onClick={() => handleDeleteAddress(record.id)}>
          删除
        </Button>
      ),
    },
  ];

  const items = [
    {
      key: '1',
      label: '个人信息',
      children: (
        <Card>
          <Form
            form={form}
            layout="vertical"
            onFinish={handleUpdateProfile}
            initialValues={{
              email: user?.email,
              first_name: user?.first_name,
              last_name: user?.last_name,
            }}
          >
            <Form.Item name="email" label="邮箱" rules={[{ required: true, type: 'email' }]}>
              <Input />
            </Form.Item>
            <Form.Item name="first_name" label="名">
              <Input />
            </Form.Item>
            <Form.Item name="last_name" label="姓">
              <Input />
            </Form.Item>
            <Form.Item>
              <Button type="primary" htmlType="submit">保存</Button>
            </Form.Item>
          </Form>
        </Card>
      ),
    },
    {
      key: '2',
      label: '收货地址',
      children: (
        <Card>
          <Form form={addressForm} layout="inline" onFinish={handleAddAddress} style={{ marginBottom: 16 }}>
            <Form.Item name="receiver_name" rules={[{ required: true }]}>
              <Input placeholder="收货人" />
            </Form.Item>
            <Form.Item name="phone" rules={[{ required: true }]}>
              <Input placeholder="电话" />
            </Form.Item>
            <Form.Item name="province" rules={[{ required: true }]}>
              <Input placeholder="省份" />
            </Form.Item>
            <Form.Item name="city" rules={[{ required: true }]}>
              <Input placeholder="城市" />
            </Form.Item>
            <Form.Item name="district" rules={[{ required: true }]}>
              <Input placeholder="区县" />
            </Form.Item>
            <Form.Item name="detail_address" rules={[{ required: true }]}>
              <Input placeholder="详细地址" />
            </Form.Item>
            <Form.Item name="is_default" valuePropName="checked">
              <Input type="checkbox" /> 设为默认
            </Form.Item>
            <Form.Item>
              <Button type="primary" htmlType="submit">添加地址</Button>
            </Form.Item>
          </Form>
          <Table columns={addressColumns} dataSource={addresses} rowKey="id" pagination={false} />
        </Card>
      ),
    },
    {
      key: '3',
      label: '申请成为卖家',
      children: (
        <Card>
          <Form form={sellerForm} layout="vertical" onFinish={handleApplySeller}>
            <Form.Item name="shop_name" label="店铺名称" rules={[{ required: true }]}>
              <Input />
            </Form.Item>
            <Form.Item name="shop_description" label="店铺描述">
              <Input.TextArea rows={4} />
            </Form.Item>
            <Form.Item name="contact_phone" label="联系电话">
              <Input />
            </Form.Item>
            <Form.Item name="contact_email" label="联系邮箱">
              <Input />
            </Form.Item>
            <Form.Item>
              <Button type="primary" htmlType="submit">提交申请</Button>
            </Form.Item>
          </Form>
        </Card>
      ),
    },
  ];

  return (
    <div>
      <Card style={{ marginBottom: 16 }}>
        <Descriptions title="用户信息">
          <Descriptions.Item label="用户名">{user?.username}</Descriptions.Item>
          <Descriptions.Item label="邮箱">{user?.email}</Descriptions.Item>
          <Descriptions.Item label="注册时间">
            {user?.date_joined ? new Date(user.date_joined).toLocaleDateString() : '-'}
          </Descriptions.Item>
        </Descriptions>
      </Card>
      <Tabs items={items} defaultActiveKey="1" />
    </div>
  );
};

export default Profile;
