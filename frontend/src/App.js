import React, { useEffect, useState } from 'react';
import { Table, Form, Input, Button, Typography, Divider, message } from 'antd';

const { Title } = Typography;

function App() {
  // States for database connection and table data
  const [dbStatus, setDbStatus] = useState('Checking...');
  const [loading, setLoading] = useState(true);
  const [animalsData, setAnimalsData] = useState([]);
  const [form] = Form.useForm();

  useEffect(() => {
    async function checkDbConnection() {
      try {
        const response = await fetch('/api/check-db-connection');
        if (!response.ok) throw new Error('Database unavailable');
        const text = await response.text();
        setDbStatus(text);
      } catch (error) {
        setDbStatus('Connection timed out');
      } finally {
        setLoading(false);
      }
    }
    checkDbConnection();
  }, []);


  // Fetch animals table data
  const fetchAnimalsData = async () => {
    try {
      const response = await fetch('/api/animals-table');
      if (!response.ok) throw new Error('Animals unavailable');
      const { data } = await response.json();
      setAnimalsData(data.map(([
        id, fosterPostalCode, fosterAddress, fosterName, shelterPostalCode, shelterAddress, name, species,
      ]) => ({ id, fosterPostalCode, fosterAddress, fosterName, shelterPostalCode, shelterAddress, name, species })));
    } catch (error) {
      console.error('Error fetching animals table:', error);
      message.error('Error fetching animals table data');
    }
  };

  useEffect(() => {
    fetchAnimalsData();
  }, []);

  const handleInsert = async (values) => {
    try {
      const response = await fetch('/api/insert-animals-table', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ ...values, id: Number(values.id) }),
      });

      const responseData = await response.json();
      if (response.ok && responseData.success) {
        message.success('Data inserted successfully!');
        fetchAnimalsData();
        form.resetFields();
      } else {
        message.error('Error inserting data!');
      }
    } catch (error) {
      console.error('Error inserting data:', error);
      message.error('Error inserting data!');
    }
  };

  const animalsColumns = [
    { title: 'ID', dataIndex: 'id', key: 'id' },
    { title: 'Foster Postal Code', dataIndex: 'fosterPostalCode', key: 'fosterPostalCode' },
    { title: 'Foster Address', dataIndex: 'fosterAddress', key: 'fosterAddress' },
    { title: 'Foster Name', dataIndex: 'fosterName', key: 'fosterName' },
    { title: 'Shelter Postal Code', dataIndex: 'shelterPostalCode', key: 'shelterPostalCode' },
    { title: 'Shelter Address', dataIndex: 'shelterAddress', key: 'shelterAddress' },
    { title: 'Name', dataIndex: 'name', key: 'name' },
    { title: 'Species', dataIndex: 'species', key: 'species' },
  ];

  return (
      <div style={{ padding: '20px' }}>
        {/* Database Status Section */}
        <Title level={1}>Database Connection Status:</Title>
        <div style={{ display: 'flex', alignItems: 'center' }}>
          <span style={{ marginRight: '10px' }}>{dbStatus}</span>
          {loading && (
              <img
                  src={"./loading_100px.gif"}
                  alt="Loading..."
              />
          )}
        </div>
        <Divider />

        {/* Animals Table Section */}
        <Title level={2}>Show Animals Table</Title>
        <Table
            rowKey="id"
            dataSource={animalsData}
            columns={animalsColumns}
            bordered
        />

        <Divider />

        {/* Insert Form Section */}
        <Title level={2}>Insert Values into Animals Table</Title>
        <Form
            form={form}
            layout="vertical"
            onFinish={handleInsert}
            style={{ maxWidth: '600px', margin: '0 auto' }}
        >
          <Form.Item name="id" label="ID" rules={[{ required: true, message: 'ID is required' }]}>
            <Input type="number" placeholder="Enter ID" />
          </Form.Item>
          <Form.Item name="fosterPostalCode" label="Foster Postal Code">
            <Input placeholder="Enter Foster Postal Code" maxLength={6} />
          </Form.Item>
          <Form.Item name="fosterAddress" label="Foster Address">
            <Input placeholder="Insert Foster Address" maxLength={255} />
          </Form.Item>
          <Form.Item name="fosterName" label="Foster Name">
            <Input placeholder="Insert Foster Name" maxLength={100} />
          </Form.Item>
          <Form.Item
              name="shelterPostalCode"
              label="Shelter Postal Code"
              rules={[{ required: true, message: 'Shelter Postal Code is required' }]}
          >
            <Input placeholder="Insert Shelter Postal Code" maxLength={6} />
          </Form.Item>
          <Form.Item
              name="shelterAddress"
              label="Shelter Address"
              rules={[{ required: true, message: 'Shelter Address is required' }]}
          >
            <Input placeholder="Insert Shelter Address" maxLength={255} />
          </Form.Item>
          <Form.Item name="name" label="Name">
            <Input placeholder="Enter Name" maxLength={100} />
          </Form.Item>
          <Form.Item name="species" label="Species" rules={[{ required: true, message: 'Species is required' }]}>
            <Input placeholder="Enter Species" maxLength={100} />
          </Form.Item>
          <Form.Item>
            <Button type="primary" htmlType="submit">
              Insert
            </Button>
          </Form.Item>
        </Form>
      </div>
  );
}

export default App;
