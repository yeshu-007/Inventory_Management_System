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

## Run with Docker Compose

Start Docker Desktop, then run this from the repository root:

```powershell
docker compose up --build --wait
```

Compose pulls MongoDB, builds the frontend and backend images, and starts all
three services in dependency order. Open [the inventory app](http://127.0.0.1:5173)
or check [API health](http://127.0.0.1:5000/api/health). Ports bind to loopback.
If a port is occupied, set `IMS_WEB_PORT` or `IMS_API_PORT` before starting.

The API generates a temporary JWT signing key at startup if `JWT_SECRET` is
unset, so an API restart signs users out. MongoDB data persists in a named
volume when you stop the stack with `docker compose down`.

## GitHub Actions security checks

The **Inventory Security Pipeline** runs on pushes, pull requests, and manual
runs. Open its run in **Actions → Artifacts** for the available reports.

| Check | Reports | Failure condition |
| --- | --- | --- |
| Semgrep SAST | JSON and SARIF | Any rule finding or scanner error |
| TruffleHog secret detection | Redacted JSON with commit, file, and line | Any detected credential candidate or scanner error |
| OWASP ZAP passive DAST | HTML and JSON for the frontend and API health endpoint | Any medium or high alert, or a scan error |

**Final Security Gate** checks all three scan jobs. The final Compose image
build runs only after the gate passes. ZAP builds its own temporary stack so
it has a running app to scan. The baseline contains intentional classroom
findings, so a failed gate can be the expected result.

## Requirements for running without Docker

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
