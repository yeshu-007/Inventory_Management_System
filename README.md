# Inventory Management System

A small inventory management application with a React frontend and an Express,
MongoDB, and JWT-backed API. The repository currently contains the
`baseline-v1` implementation and security-training fixtures.

> **Warning:** `baseline-v1` is for local learning and security testing only.
> Do not deploy it publicly or use real product data, credentials, or accounts.

## Project layout

```text
baseline-v1/
  backend/       Express API and MongoDB models
  frontend/      React application served by Vite
  security-labs/ Synthetic security-testing examples
  semgrep-rules/ Custom Semgrep rules
  trufflehog-custom.yml
```

## Requirements

- Node.js 22
- MongoDB running locally, or a disposable Atlas database
- npm

## Run locally

Open two PowerShell terminals from the repository root.

### 1. Start the API

In the first terminal:

```powershell
cd .\baseline-v1\backend
npm install
Copy-Item .env.example .env
```

Edit `baseline-v1\backend\.env` and set `MONGO_URI` and `JWT_SECRET`. The
example file uses a local MongoDB database. To generate a development JWT
secret, run:

```powershell
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

Keep the generated value private and do not commit `.env`. Then start the API:

```powershell
npm start
```

The API listens on `http://127.0.0.1:5000`.

### 2. Start the frontend

In the second terminal:

```powershell
cd .\baseline-v1\frontend
npm install
Copy-Item .env.example .env
npm run dev
```

Open [http://127.0.0.1:5173](http://127.0.0.1:5173). The frontend's API URL
defaults to `http://127.0.0.1:5000/api`; set `VITE_API_URL` in its `.env` only
if you need to change that URL.

To create a production frontend bundle, run `npm run build` from
`baseline-v1\frontend`.

## API routes

| Method | Route | Description |
| --- | --- | --- |
| `GET` | `/api/health` | Health check |
| `POST` | `/api/register` | Register an account |
| `POST` | `/api/login` | Sign in and receive a JWT |
| `GET` | `/api/products` | List products (JWT required) |
| `POST` | `/api/products` | Create a product (JWT required) |
| `GET` | `/api/products/:id` | Get a product (JWT required) |
| `PUT` | `/api/products/:id` | Update a product (JWT required) |
| `DELETE` | `/api/products/:id` | Delete a product (JWT required) |

## Security lab

The `security-labs/` folder and scanner configuration files contain
training examples and synthetic fixtures. Use them only in an authorized,
isolated test environment. Do not replace fixture values with real credentials
or scan systems without permission.

The Vite development server configuration is for local use, not production
security configuration. Stop both development servers before switching
branches or environments, and use a separate database for each environment.
