# KASSIRA API Documentation

Base URL: `http://localhost:8000/api`

## Authentication

All endpoints except login require Bearer token authentication.

### Login
```
POST /auth/login
Content-Type: application/json

{
  "email": "admin@kassira.com",
  "password": "password"
}

Response:
{
  "status": true,
  "message": "Login successful",
  "data": {
    "id": 1,
    "name": "Admin",
    "email": "admin@kassira.com",
    "role": "admin",
    "token": "1|xxxxx"
  }
}
```

### Logout
```
POST /auth/logout
Authorization: Bearer {token}
```

### Get Current User
```
GET /auth/me
Authorization: Bearer {token}
```

## Products

### Get All Products
```
GET /products?search=&category=&per_page=15
Authorization: Bearer {token}
```

### Create Product
```
POST /products
Authorization: Bearer {token}

{
  "name": "Product Name",
  "description": "Description",
  "price": 50000,
  "stock": 100,
  "category": "Electronics",
  "image_url": "https://example.com/image.jpg",
  "is_active": true
}
```

### Update Product
```
PUT /products/{id}
Authorization: Bearer {token}
```

### Delete Product
```
DELETE /products/{id}
Authorization: Bearer {token}
```

### Get Low Stock Products
```
GET /products/low-stock
Authorization: Bearer {token}
```

## Transactions

### Get All Transactions
```
GET /transactions?from=2024-01-01&to=2024-12-31
Authorization: Bearer {token}
```

### Create Transaction
```
POST /transactions
Authorization: Bearer {token}

{
  "total": 150000,
  "payment_method": "cash",
  "discount": 0,
  "tax": 0,
  "items": [
    {
      "product_id": 1,
      "qty": 2,
      "price": 50000
    }
  ]
}
```

### Get Transaction Detail
```
GET /transactions/{id}
Authorization: Bearer {token}
```

## Dashboard

### Get Summary
```
GET /dashboard/summary
Authorization: Bearer {token}

Response:
{
  "status": true,
  "data": {
    "today_sales": 2450000,
    "today_transactions": 24,
    "total_products": 156,
    "low_stock_count": 5,
    "weekly_sales": [...]
  }
}
```

## User Roles

- **owner**: Full access
- **admin**: Manage products & inventory
- **kasir**: POS only

## Default Credentials

- Owner: owner@kassira.com / password
- Admin: admin@kassira.com / password
- Kasir: kasir@kassira.com / password
