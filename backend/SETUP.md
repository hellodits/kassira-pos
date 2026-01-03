# KASSIRA Backend Setup Guide

## Prerequisites

- PHP 8.1+
- Composer
- MySQL/MariaDB
- Git

## Installation Steps

### 1. Install Dependencies

```bash
cd backend
composer install
```

### 2. Environment Setup

```bash
copy .env.example .env
```

Edit `.env` and configure your database:
```
DB_DATABASE=kassira
DB_USERNAME=root
DB_PASSWORD=your_password
```

### 3. Generate Application Key

```bash
php artisan key:generate
```

### 4. Create Database

Create a MySQL database named `kassira`:
```sql
CREATE DATABASE kassira CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 5. Run Migrations & Seeders

```bash
php artisan migrate --seed
```

This will create:
- All database tables
- 3 default users (owner, admin, kasir)
- 50 sample products

### 6. Start Development Server

```bash
php artisan serve
```

API will be available at: `http://localhost:8000`

## Default Login Credentials

- **Owner**: owner@kassira.com / password
- **Admin**: admin@kassira.com / password
- **Kasir**: kasir@kassira.com / password

## API Testing

Test the API:
```bash
curl http://localhost:8000/api/auth/login -X POST -H "Content-Type: application/json" -d "{\"email\":\"admin@kassira.com\",\"password\":\"password\"}"
```

## Troubleshooting

### Permission Issues (Linux/Mac)
```bash
chmod -R 775 storage bootstrap/cache
```

### Clear Cache
```bash
php artisan config:clear
php artisan cache:clear
php artisan route:clear
```

## Production Deployment

1. Set `APP_ENV=production` and `APP_DEBUG=false` in `.env`
2. Run `composer install --optimize-autoloader --no-dev`
3. Run `php artisan config:cache`
4. Run `php artisan route:cache`
5. Set proper file permissions
6. Configure web server (Nginx/Apache)

## API Documentation

See `API_DOCUMENTATION.md` for complete endpoint reference.
