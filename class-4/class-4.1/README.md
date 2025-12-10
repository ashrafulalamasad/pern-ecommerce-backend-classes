# Class 4.1: User Authentication + Prisma (Part 1) 🔐

**Topic:** Building Secure Authentication System with Database Integration
**Module:** PERN Stack Mastery (Level-1)

---

## 📋 Agenda

- What is Authentication?
- APIs we need to build for authentication
- How to pass data through a request
- Intro to data validation and Zod
- Insert into Database with Prisma

---

## 🛠️ Tech Stack & Features
* **Runtime:** Node.js (ES Modules using `import/export`)
* **Framework:** Express.js
* **ORM:** Prisma (for PostgreSQL)
* **Validation:** Zod Library
* **Security:** bcrypt for password hashing
* **Module System:** ES6 Modules (`"type": "module"` in package.json)

---

## 📂 Folder Structure Overview
| File/Folder | Description |
| :--- | :--- |
| **`src/index.js`** | Main server entry point with auth routes. |
| **`src/prisma.js`** | Singleton Prisma Client instance. |
| **`prisma/schema.prisma`** | Database schema with User model. |
| **`prisma/migrations/`** | Database migration history. |
| **`.env`** | Environment variables (DATABASE_URL). |

---

# 🧠 Core Concepts

## 🔐 Authentication

**Authentication = "Who are you?"**

- It's the process of verifying the identity of a user or client.
- Usually done with:
  - Email + password
  - OAuth (Google, GitHub, etc.)
  - API keys / tokens

### Authentication vs Authorization

- **Authentication** → Are you really Ashraful?
- **Authorization** → Now that I know you're Ashraful, *what* are you allowed to do?

### Why we need Authentication

- Protect private data (profile, orders, payment info)
- Track user-specific actions
- Prevent abuse of APIs

---

## 🚀 APIs for Authentication

**In Class 4.1, we implement the foundation with the Sign Up endpoint.**

### ✅Base URL: `http://localhost:3000`

### ✅ 1. Sign Up – `POST /auth/sign-up`
**Purpose:** Create a new user account.

**Request Body (JSON):**
```json
{
  "firstName": "Ashraful",
  "lastName": "Alam",
  "email": "ashraful@example.com",
  "password": "password123"
}
```

**Flow:**
- ✅ Validate input with Zod
- ✅ Hash password with bcrypt
- ✅ Save user to PostgreSQL via Prisma
- ✅ Return user info (without password)

### 🔄 2. Sign In – `POST /auth/sign-in` (Class 4.2)
**Purpose:** Log in existing user and provide access token.

**Request Body:**
```json
{
  "email": "ashraful@example.com",
  "password": "password123"
}
```

**Flow:** (Will be implemented in Class 4.2)
- 🔄 Validate input
- 🔄 Find user by email
- 🔄 Compare password with hashed password
- 🔄 If match → create JWT and return: `{ user, token }`

### 🔄 3. Get Current User – `GET /auth/me` (Class 4.2)
**Purpose:** Return info about logged-in user.

**Flow:** (Will be implemented in Class 4.2)
- 🔄 Client sends JWT in `Authorization: Bearer <token>`
- 🔄 Middleware verifies token, attaches `req.user`
- 🔄 Controller returns `req.user` data

---

## 📡 How Data Travels in an HTTP Request

A request consists of: **Method + URL + Headers + Body**

### Common Ways to Send Data:

- **Route params**: `/users/:id` → `/users/123`
- **Query params**: `/users?page=2&limit=10`
- **Headers**: `Authorization: Bearer <token>`
- **Body (payload)**: JSON in POST/PUT/PATCH requests

### Step-by-Step Example: POST /auth/sign-up

1. **Frontend creates JSON payload:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

2. **HTTP Request Structure:**
   - **Method:** POST
   - **URL:** `http://localhost:3000/auth/sign-up`
   - **Headers:** `Content-Type: application/json`
   - **Body:** The JSON payload above

3. **Server Processing:**
   - `express.json()` middleware parses raw JSON
   - Access data as `req.body` in controller
   - Validate with Zod, hash password, save to DB

---

## 🛡️ Data Validation with Zod

**Why validate?**
- Don't trust client data
- Prevent invalid/malicious data
- Give clear errors to frontend

### Zod Schema Example:
```javascript
import { z } from "zod";

const signUpSchema = z.object({
  firstName: z.string().min(3),
  lastName: z.string().min(3),
  email: z.string().email(),
  password: z.string().min(8),
});

// In route handler
const { success, data, error } = signUpSchema.safeParse(req.body);

if (!success) {
  return res.status(400).json({
    message: 'Validation failed',
    errors: error.flatten()
  });
}

// Use validated data
const user = data;
```

### What We Validate:
- `/auth/sign-up` request body
- `/auth/sign-in` request body
- Email format, password length, name requirements

---

## 📦 CommonJS vs ES6 Modules

### CommonJS (Older Style)
```javascript
const express = require("express");
const { z } = require("zod");

module.exports = app;
```

### ES6 Modules (Modern)
```javascript
import express from "express";
import { z } from "zod";

export default app;
```

**How Node.js Decides:**
- `"type": "module"` in package.json → ES6 Modules
- Without it → CommonJS (default)

**Why ES6 for this course:**
- Consistent with frontend code
- Modern JavaScript standard
- Better tree-shaking support

---

## 🗄️ Database Schema (Prisma)

```prisma
model User {
  id String @id @default(uuid()) @db.Uuid()
  firstName String @db.VarChar(255)
  lastName String @db.VarChar(255)
  email String @unique @db.VarChar(255)
  passwordHash String @db.VarChar(255)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

**Key Features:**
- UUID primary key (secure, unique)
- Unique email constraint
- Password stored as hash (never plain text)
- Automatic timestamps

---

## 🚀 How to Run Locally

### 1. Install Dependencies
```bash
npm install
```

### 2. Setup Environment
Create `.env` file in root directory:
```bash
DATABASE_URL="postgresql://your-username:your-password@localhost:5432/your-database-name?schema=public"
```

### 3. Run Prisma Migration
```bash
npx prisma migrate dev --name init
```
or
```bash
npx prisma migrate dev --name "your-migration-name"
```
After migration check your database and you will find out that two tables were created automatically.

### 4. Generate Prisma Client
```bash
npx prisma generate
```
### 5. Compile TypeScript
```bash
npx tsc
```
### 6. Start Server
```bash
npm run dev
```

**Server runs at:** `http://localhost:3000`

---

## 🧪 Test the API

### Sign Up a New User:
```js
POST http://localhost:3000/auth/sign-up
```
**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**Response (201 Created):**
```json
{
  "user": {
    "id": "uuid-generated-by-prisma",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john@example.com",
    "createdAt": "2025-12-22T...",
    "updatedAt": "2025-12-22T..."
  }
}
```
### Sign In and Get Current User will be implemented in Class 4.2 and their routes will be:

```js
POST http://localhost:3000/auth/sign-in
```
and
```js
GET http://localhost:3000/auth/me
```
---

## 🔑 Key Concepts Learned

### 1. **Security First**
- Never store plain text passwords
- Validate all input data
- Use HTTPS in production

### 2. **Prisma ORM Benefits**
- Type-safe database queries
- Automatic migrations
- Better developer experience

### 3. **Zod Validation**
- Runtime type checking
- Clear error messages
- TypeScript-like validation in JavaScript

### 4. **HTTP Request Flow**
- Headers for metadata
- Body for data payload
- Status codes for responses

---

**Next:** Class 4.2 will implement JWT tokens, sign-in endpoint, and protected routes! 🚀
