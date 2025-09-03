# Niche E-commerce Platform

Full-featured e-commerce platform with Stripe payment processing, product management, and modern React TypeScript frontend. Built with Ruby on Rails, PostgreSQL, and React.

## Features
- JWT authentication (register, login)
- Product catalog with search, filtering, and sorting
- Shopping cart functionality
- Stripe payment processing
- Order management and tracking
- Admin product management
- Responsive React TypeScript frontend
- Comprehensive RSpec test suite
- Dockerized stack (PostgreSQL, Rails, React)

## Tech Stack
- Backend: Ruby on Rails 7.1, PostgreSQL, JWT
- Frontend: React 18, TypeScript, Vite
- Payment: Stripe API integration
- Database: PostgreSQL with money-rails
- Containerization: Docker, docker-compose

## Getting Started

### Prerequisites
- Docker and Docker Compose installed
- Stripe account with API keys

### Setup
1. Copy environment template and edit values:
   ```bash
   cp .env.example .env
   ```
2. Add your Stripe API keys to `.env`
3. Build and start all services:
   ```bash
   docker compose up --build
   ```
4. Open the frontend at `http://localhost:3000` and API at `http://localhost:4000`.

### Local Development (without Docker)
- Backend:
  ```bash
  cd backend
  bundle install
  rails db:create db:migrate db:seed
  rails server -p 4000
  ```
- Frontend:
  ```bash
  cd frontend
  npm install
  npm run dev
  ```

### Testing
```bash
cd backend
bundle exec rspec
```

### Environment Variables
- `STRIPE_SECRET_KEY` - Your Stripe secret key
- `STRIPE_PUBLISHABLE_KEY` - Your Stripe publishable key
- `JWT_SECRET` - Secret for JWT tokens
- `DATABASE_URL` - PostgreSQL connection string

### API Endpoints
- `POST /api/v1/auth/register` - User registration
- `POST /api/v1/auth/login` - User login
- `GET /api/v1/products` - Product listing with filters
- `GET /api/v1/products/:id` - Product details
- `POST /api/v1/orders` - Create order with Stripe
- `GET /api/v1/orders` - User orders
- `POST /api/v1/cart_items` - Add to cart
- `GET /api/v1/cart_items` - View cart

### Stripe Integration
The platform integrates with Stripe for:
- Payment intent creation
- Secure payment processing
- Order confirmation
- Refund handling (planned)

## License
MIT
