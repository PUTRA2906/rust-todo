# Customer Management App

Aplikasi Customer Management sederhana dengan stack:
- **Frontend**: Vite + React + Tailwind CSS
- **Backend**: Rust (Axum + sqlx + utoipa/Swagger)
- **Database**: MariaDB 10.11
- **Deployment**: Docker Compose

## Quick Start

```bash
cd /home/putra/customer-app
docker compose up --build
```

Akses:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8080
- Swagger UI: http://localhost:8080/swagger-ui
- OpenAPI JSON: http://localhost:8080/api-docs/openapi.json

## Project Structure

```
customer-app/
├── docker-compose.yml
├── database/
│   └── init.sql              # Schema + seed data
├── backend/
│   ├── Dockerfile
│   ├── Cargo.toml
│   ├── .env
│   └── src/main.rs           # API server (Axum)
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   └── src/
│       ├── main.jsx
│       ├── App.jsx
│       ├── index.css
│       ├── api/customers.js
│       └── components/
│           └── CustomerForm.jsx
└── README.md
```

## API Documentation

### Base URL
```
http://localhost:8080/api
```

### Swagger UI
Akses dokumentasi interaktif di:
```
http://localhost:8080/swagger-ui
```

### OpenAPI Spec (JSON)
```
http://localhost:8080/api-docs/openapi.json
```

---

## Endpoints

### 1. GET /api/customers

List semua customers dengan pagination.

**Query Parameters:**
| Parameter | Type   | Required | Default | Description          |
|-----------|--------|----------|---------|----------------------|
| page      | u32    | No       | 1       | Nomor halaman        |
| limit     | u32    | No       | 10      | Jumlah item per page |

**Response 200:**
```json
[
  {
    "id": 1,
    "name": "Budi Santoso",
    "email": "budi@example.com",
    "phone": "081234567890",
    "address": "Jl. Merdeka No. 1, Jakarta",
    "created_at": "2026-06-27T10:00:00Z",
    "updated_at": "2026-06-27T10:00:00Z"
  }
]
```

**cURL:**
```bash
curl http://localhost:8080/api/customers?page=1&limit=10
```

---

### 2. GET /api/customers/{id}

Ambil detail satu customer.

**Path Parameters:**
| Parameter | Type | Description   |
|-----------|------|---------------|
| id        | i32  | Customer ID   |

**Response 200:**
```json
{
  "id": 1,
  "name": "Budi Santoso",
  "email": "budi@example.com",
  "phone": "081234567890",
  "address": "Jl. Merdeka No. 1, Jakarta",
  "created_at": "2026-06-27T10:00:00Z",
  "updated_at": "2026-06-27T10:00:00Z"
}
```

**Response 404:**
```
Customer not found
```

**cURL:**
```bash
curl http://localhost:8080/api/customers/1
```

---

### 3. POST /api/customers

Buat customer baru.

**Request Body:**
```json
{
  "name": "Customer Baru",
  "email": "baru@example.com",
  "phone": "081111222333",
  "address": "Jl. Baru No. 1"
}
```

| Field   | Type    | Required | Description  |
|---------|---------|----------|--------------|
| name    | string  | Yes      | Nama lengkap |
| email   | string  | Yes      | Email (unik) |
| phone   | string  | No       | No. telepon  |
| address | string  | No       | Alamat       |

**Response 201:**
```json
{
  "id": 6,
  "name": "Customer Baru",
  "email": "baru@example.com",
  "phone": "081111222333",
  "address": "Jl. Baru No. 1",
  "created_at": "2026-06-27T12:00:00Z",
  "updated_at": "2026-06-27T12:00:00Z"
}
```

**cURL:**
```bash
curl -X POST http://localhost:8080/api/customers \
  -H "Content-Type: application/json" \
  -d '{"name":"Customer Baru","email":"***@example.com","phone":"081111222333","address":"Jl. Baru No. 1"}'
```

---

### 4. PUT /api/customers/{id}

Update customer.

**Path Parameters:**
| Parameter | Type | Description   |
|-----------|------|---------------|
| id        | i32  | Customer ID   |

**Request Body (semua field opsional):**
```json
{
  "name": "Nama Diupdate",
  "email": "update@example.com"
}
```

**Response 200:**
```json
{
  "id": 1,
  "name": "Nama Diupdate",
  "email": "update@example.com",
  "phone": "081234567890",
  "address": "Jl. Merdeka No. 1, Jakarta",
  "created_at": "2026-06-27T10:00:00Z",
  "updated_at": "2026-06-27T12:30:00Z"
}
```

**cURL:**
```bash
curl -X PUT http://localhost:8080/api/customers/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Nama Diupdate"}'
```

---

### 5. DELETE /api/customers/{id}

Hapus customer.

**Path Parameters:**
| Parameter | Type | Description   |
|-----------|------|---------------|
| id        | i32  | Customer ID   |

**Response 200:** (empty body, success)

**Response 404:** Customer not found

**cURL:**
```bash
curl -X DELETE http://localhost:8080/api/customers/1
```

---

### 6. GET /api/customers/search?q=keyword

Cari customer berdasarkan nama atau email.

**Query Parameters:**
| Parameter | Type   | Required | Description                 |
|-----------|--------|----------|-----------------------------|
| q         | string | No       | Keyword pencarian           |

**Response 200:**
```json
[
  {
    "id": 1,
    "name": "Budi Santoso",
    "email": "budi@example.com",
    "phone": "081234567890",
    "address": "Jl. Merdeka No. 1, Jakarta",
    "created_at": "2026-06-27T10:00:00Z",
    "updated_at": "2026-06-27T10:00:00Z"
  }
]
```

**cURL:**
```bash
curl "http://localhost:8080/api/customers/search?q=budi"
```

---

## Database Schema

```sql
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

## Development (tanpa Docker)

### Backend
```bash
cd backend
cargo run
```

### Frontend
```bash
cd frontend
npm install
npm run dev
```

## Stop & Cleanup

```bash
docker compose down
docker compose down -v   # Hapus volume database juga
```
# rust-todo
# rust-todo
