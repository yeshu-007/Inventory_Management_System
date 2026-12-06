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
  frontend/      React application built with Vite
  security-labs/ Synthetic security-testing examples
  semgrep-rules/ Custom Semgrep rules
  trufflehog-custom.yml
```

## Run with Docker Compose

Install Git and Docker Desktop on Windows or macOS. On Linux, install Docker
Engine and the Docker Compose v2 plugin. Start Docker with Linux containers
enabled and make sure `docker compose version` prints a version.

Clone the repository and start the app:

```sh
git clone https://github.com/yeshu-007/Inventory_Management_System.git
cd Inventory_Management_System
docker compose up --build --wait
```

The first run needs internet access to pull base images and install dependencies.
Compose builds the frontend and backend and starts MongoDB automatically.
Docker handles Node.js and MongoDB inside the containers. The default
configuration generates the JWT signing key at startup.

### Use the app

1. Open [the inventory app](http://127.0.0.1:5173). The [API health endpoint](http://127.0.0.1:5000/api/health) should show `{"status":"ok"}`.
2. Enter a test email and a password of at least eight characters. Click **Register**, then **Login** with the same details.
3. Fill in the product editor and click **Add**. Try the product name `Notebook`, SKU `NB-001`, category `Stationery`, supplier `Demo Supplier`, quantity `10`, and price `50`.
4. Use **Search** to filter by product name, **Edit** and **Update** to change a product, or **Delete** to remove it.

### Manage the containers

| Task | Command |
| --- | --- |
| Check service status | `docker compose ps` |
| View startup errors or app logs | `docker compose logs --tail=100` |
| Stop and remove containers | `docker compose down` |
| Rebuild and restart after pulling changes | `docker compose up --build --wait` |

Both published ports bind to loopback. If port 5173 or 5000 is occupied,
set `IMS_WEB_PORT` or `IMS_API_PORT` in your shell before starting and use
the new port in your browser.

Registered accounts and products persist in the MongoDB volume across
`docker compose down` and subsequent starts. If the backend uses its
default temporary signing key, sign in again after a restart.

## GitHub Actions security checks

The **Inventory Security Pipeline** runs on pushes, pull requests, and manual
runs. Open its run in **Actions → Artifacts** for the available reports.

| Check | Reports | Failure condition |
| --- | --- | --- |
| Semgrep SAST | JSON and SARIF | Any rule finding or scanner error |
| TruffleHog secret detection | Redacted JSON with commit, file, and line | Any detected credential candidate or scanner error |
| OWASP ZAP passive DAST | HTML and JSON for the frontend and API health endpoint | Any medium or high alert, or a scan error |

**Final Security Gate** checks the results of all three scanners. ZAP builds
and starts a temporary Compose stack to scan the running app. The baseline
contains intentional classroom findings, so a failed gate can be expected.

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
