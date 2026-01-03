# 🚀 KASSIRA — Modern POS & Inventory App

**Smart. Simple. Seamless.**

Modern point-of-sale and inventory management system built for UMKM.

## 🎯 Features

- ✅ Modern, clean UI/UX
- ✅ Offline-first transactions
- ✅ Real-time inventory tracking
- ✅ Sales reports & analytics
- ✅ Role-based access control
- ✅ Auto-sync when online

## 🔧 Tech Stack

### Mobile App
- **Flutter** (Null Safety)
- **Riverpod** (State Management)
- **Hive** (Local Database)
- **Dio** (HTTP Client)
- Clean Architecture

### Backend API
- **Laravel 10+**
- **Sanctum** (Authentication)
- **MySQL/MariaDB**
- Service-Repository Pattern
- RESTful API

## 📁 Project Structure

```
kassira/
├── mobile/          # Flutter mobile app
└── backend/         # Laravel REST API
```

## 🚀 Quick Start

### Backend Setup

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```

### Mobile Setup

```bash
cd mobile
flutter pub get
flutter run
```

## 🎨 Branding

**Primary Color:** #3E79FF (Kassira Blue)
**Typography:** Poppins (Headings), Inter (Body)
**Design:** Minimalist, modern, clean spacing

## 📱 Screenshots

Coming soon...

## 📄 License

MIT License
