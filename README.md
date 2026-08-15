# Fintech SmartCard App

A full-stack fintech smart card application with a Laravel 12 API backend and a React + Vite frontend.

## Features

### User app (React + Vite)
- Register / login / logout with Sanctum token auth
- Create virtual smart cards (Visa, Mastercard, Amex) with Luhn-valid card numbers
- View card balances and masked card numbers
- Add funds to a card
- Freeze / unfreeze cards
- Change card PIN
- Transfer money between cards (PIN required)
- Transaction history with filters (type, status, date range, search, per-card)

### Admin panel (server-rendered Blade)
- Login at `/admin/login` (default: `admin@fintech.dev` / `admin123`)
- Dashboard with platform stats
- Manage users (view, update, toggle admin, delete)
- Manage cards (toggle active, delete)
- View all transactions

## Tech stack
- **Backend:** Laravel 12, SQLite, Sanctum, Laravel Vite plugin
- **Frontend:** React 18, React Router, Vite, Tailwind-style custom CSS, lucide-react

## Project structure

```
fintech/
├── backend/      Laravel API + admin panel
└── frontend/     React single-page app (dev server on :5173, proxies /api to :8000)
```

## Setup

### Backend
```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed   # creates tables + default admin user
php artisan serve            # http://localhost:8000
```

### Frontend
```bash
cd frontend
npm install
npm run dev                  # http://localhost:5173
```

## API endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/register` | Create an account |
| POST | `/api/login` | Login, returns bearer token |
| GET | `/api/me` | Current user |
| POST | `/api/logout` | Revoke token |
| GET/POST | `/api/cards` | List / create cards |
| GET/PUT/DELETE | `/api/cards/{id}` | View / update / delete a card |
| POST | `/api/cards/{id}/toggle` | Freeze / unfreeze |
| POST | `/api/cards/{id}/change-pin` | Change PIN |
| GET | `/api/cards/{id}/transactions` | Card transactions |
| GET | `/api/transactions` | All user transactions (filterable) |
| POST | `/api/transfer` | Transfer between cards |
| POST | `/api/add-funds` | Add funds to a card |
