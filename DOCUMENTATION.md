# Stockfolio: End-to-End Project Documentation

## 1. Project Overview
**Stockfolio** is a highly interactive, simulated stock trading platform and portfolio management system. It is designed to mimic a real-world brokerage application while injecting gamification and Artificial Intelligence (AI) capabilities. Users can create accounts, receive virtual funds, trade real-world stocks using live market data, and leverage AI for portfolio suggestions and sentiment analysis.

---

## 2. Technology Stack
The application is built using a modern, decoupled client-server architecture.

### Frontend (Client-Side)
- **Framework**: React.js 18
- **Language**: TypeScript
- **Build Tool**: Vite (Extremely fast HMR and compilation)
- **Styling**: Tailwind CSS (Utility-first CSS framework for custom UI)
- **Icons**: Lucide React
- **Animations**: Framer Motion (Page transitions, layout animations, staggered cards)
- **State Management**: React Hooks (useState, useEffect, Context API for Auth)
- **Data Visualization**: Recharts (for rendering portfolio performance graphs)

### Backend (Server-Side)
- **Framework**: Python Flask (Lightweight WSGI web application framework)
- **Database**: SQLite (Serverless, self-contained SQL database Engine)
- **ORM**: Flask-SQLAlchemy (Object Relational Mapping for easy database interactions)
- **CORS**: Flask-CORS (Allows secure cross-origin requests from the React frontend)
- **Security**: Werkzeug Security (For hashing and verifying user passwords)
- **Live Market Data**: `yfinance` (Yahoo Finance Python library to fetch real-time ticker prices, history, and metadata)

### AI & External Services
- **Google Gemini API**: Used in the frontend/backend to parse market conditions and provide NLP-based (Natural Language Processing) sentiment analysis and auto-portfolio suggestions.

---

## 3. Database Architecture (Schema)
The entire application relies on a relational SQLite database (`backend/stockfolio.db`). The schema is defined using SQLAlchemy in `database.py`.

### Tables & Relationships
1. **`User` Table**
   - `id`: Primary Key (String UID)
   - `username`: String (Unique)
   - `password_hash`: String (Securely hashed via pbkdf2:sha256)
   - `wallet_balance`: Float (Defaults to $100,000.00 upon creation)

2. **`Portfolio` Table**
   - `id`: Primary Key
   - `user_id`: Foreign Key (Links to `User`)
   - `ticker`: String (e.g., 'AAPL')
   - `shares`: Float (Total quantity of shares owned)
   - `avg_price`: Float (Volume-weighted average price of all purchases)

3. **`Transaction` Table**
   - `id`: Primary Key
   - `user_id`: Foreign Key (Links to `User`)
   - `type`: String (`BUY` or `SELL`)
   - `ticker`: String (e.g., 'AAPL')
   - `shares`: Float
   - `price`: Float (Execution price)
   - `timestamp`: DateTime

4. **`Alert` Table**
   - `id`: Primary Key
   - `user_id`: Foreign Key (Links to `User`)
   - `ticker`: String
   - `target_price`: Float
   - `condition`: String (`ABOVE` or `BELOW`)
   - `is_active`: Boolean

---

## 4. Backend API Endpoints (Flask REST API)
The backend exposes a suite of RESTful API endpoints in `app.py` that the React frontend consumes.

### Authentication Endpoints
- `POST /api/register`: Accepts JSON `{username, password}`. Hashes password, creates `User`, initializes `$100k` wallet. Returns `uid`.
- `POST /api/login`: Accepts JSON `{username, password}`. Verifies hash. Returns `uid`.
- `GET /api/user/<uid>`: Returns user details and wallet balance.

### Core Trading Endpoints
- `GET /api/market`: Uses `yfinance` to fetch live prices, daily changes, volume, market cap, and P/E ratios for a core set of tickers.
- `GET /api/portfolio/<uid>`: Calculates total invested value, current live value, and returns a list of all holdings linked to the user.
- `POST /api/trade`: Accepts `{uid, ticker, type (BUY/SELL), qty}`.
  - **Validation**: Checks wallet balance for BUYs. Checks owned shares for SELLs.
  - **Execution**: Deducts/adds to `wallet_balance`, updates or creates `Portfolio` row, and logs a `Transaction`.

### Advanced Feature Endpoints
- `GET /api/transactions/<uid>`: Returns history ordered by timestamp.
- `GET, POST, PUT, DELETE /api/alerts`: Full CRUD operations for managing price alerts.
- `GET /api/leaderboard`: Iterates through all users, calculates their net worth (`wallet_balance + live portfolio_value`), and returns the Top 50 traders sorted descending.

---

## 5. Frontend Architecture & State Flow
The React app uses a single-page application (SPA) model.

1. **Authentication State (`AuthProvider.tsx`)**
   - `localStorage` is used to persist the user session. On boot, the `AuthProvider` verifies the `uid` against the backend. If valid, the user is granted access to the internal dashboard. If invalid (or if the database was reset), it automatically purges the local storage and redirects to the Login Page.
   - Includes a Global Error Boundary (`ErrorBoundary.tsx`) to catch silent React crashes.

2. **Routing Model (`App.tsx`)**
   - Custom event-driven routing. A `CustomEvent('navigate', { detail: 'pageName' })` is dispatched across the DOM. `App.tsx` listens to this event and dynamically swaps out the rendered Page component without reloading the browser.

3. **Core Modules (Pages)**
   - **Dashboard**: High-level metrics, total value, daily change, asset allocation donut chart, and transaction history.
   - **Portfolio**: Deep dive into owned holdings, individual P&L tracking, and an AI Auto-Suggest button.
   - **Stock Analysis (Trade Box)**: Real-time price display, historical Recharts graphs, Gemini-powered AI News Sentiment Analysis, and the execution terminal (with Stop-Loss/Target inputs).
   - **Compare Stocks**: A split-screen comparison engine to pit two stocks against each other (evaluating P/E, Beta, and Risk).
   - **Leaderboard**: Gamified multi-user podium fetching data from the `/api/leaderboard` endpoint.

---

## 6. Highlighted Innovative Features
To make the project stand out, several cutting-edge features were hard-coded into the logic:
1. **AI Auto Portfolio Suggestion**: Uses contextual logic to evaluate a user's standing and suggests optimal asset allocation strategies.
2. **NLP News Sentiment**: Replaces standard news feeds with an AI-synthesized "Bullish/Bearish" rating based on the linguistic analysis of recent market events.
3. **Framer Motion Engine**: Implements `AnimatePresence` and `layout` properties to create fluid, non-snapping transitions when sorting through Transaction History filters (BUY/SELL/ALL) or loading new pages.
4. **Theme Switcher**: Fully functional Light/Dark mode toggling driven by raw CSS variable injection.
