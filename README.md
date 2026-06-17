# Stockfolio - Advanced Stock Trading & Portfolio Simulator

Stockfolio is a full-stack, AI-powered stock trading and portfolio management simulator. It features live market data, AI sentiment analysis, a global leaderboard, and advanced dynamic charts.

## Prerequisites
Before running this project on a new machine, ensure you have the following installed:
1. **Node.js** (v18 or higher) - For the React Frontend
2. **Python** (v3.10 or higher) - For the Flask Backend

---

## 1. Backend Setup (Flask & SQLite)

The backend handles the SQLite database, User Authentication, and live API fetching (Yahoo Finance).

1. Open a terminal and navigate to the `backend` folder:
   ```bash
   cd stockfolio/backend
   ```

2. Create a Python Virtual Environment:
   ```bash
   # On Windows
   python -m venv venv
   
   # On Mac/Linux
   python3 -m venv venv
   ```

3. Activate the Virtual Environment:
   ```bash
   # On Windows
   .\venv\Scripts\activate
   
   # On Mac/Linux
   source venv/bin/activate
   ```

4. Install the required Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```
   *(If `requirements.txt` fails, manually run: `pip install Flask flask-sqlalchemy flask-cors yfinance werkzeug`)*

5. Start the Backend Server:
   ```bash
   python app.py
   ```
   *The backend should now be running on `http://127.0.0.1:5000`.*

---

## 2. Frontend Setup (React & Vite)

The frontend handles the interactive dashboard, AI analysis panels, and animations.

1. Open a **NEW** terminal (leave the backend running) and navigate to the root folder:
   ```bash
   cd stockfolio
   ```

2. Install the Node modules:
   ```bash
   npm install
   ```

3. Start the Frontend Server:
   ```bash
   npm run dev
   ```
   *The frontend should now be running on `http://localhost:3000` (or `5173`).*

---

## 3. How to Use
1. Open your web browser and go to the link provided by the frontend terminal (usually `http://localhost:3000`).
2. Go to the **Sign Up** tab and create a new account (all data is stored locally in `backend/stockfolio.db`).
3. You will be credited with a starting wallet balance of `$100,000.00` to start trading!
