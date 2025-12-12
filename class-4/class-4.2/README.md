# Class 4.2: User Authentication + Prisma (Part 2) 🔐

**Topic:** JWT implementation, middleware, and modular architecture
**Module:** PERN Stack Mastery (Level-1)

---

## 📋 Agenda

- Revisiting Prisma (CRUD with Prisma)
- Build remaining authentication APIs (sign-in, auth/me)
- Implement JWT and auth middleware
- Move to a modular folder structure (controllers, routes, middleware, database)
- Secure secrets with `.env`

---

## Project Structure

We refactored the single-file example into a small MVC-style layout for clarity and scale.

```
class-4.2/
├─ node_modules/
├─ prisma/
|  ├─migrations/
│  └─ schema.prisma
├─ src/
│  ├─ controllers/
│  │  ├─ authController.js
│  │  └─ userController.js
│  ├─ routes/
│  │  ├─ authRoutes.js
│  │  └─ userRoutes.js
│  ├─ middleware/
│  │  └─ authMiddleware.js
│  ├─ database/
│  |  └─ prisma.js
|  └─ app.js
├─ .env
├─ .gitignore
├─ package.json
├─ package-lock.json
├─ prisma.config.ts
├─ tsconfig.json
└─ README.md
```

Key files you implemented:
- `src/controllers/authController.js` — sign-up, sign-in, getCurrentUser
- `src/controllers/userController.js` — getAll/getById/update/delete
- `src/middleware/authMiddleware.js` — verifies JWT, loads user into `req.user`
- `src/routes/authRoutes.js` & `src/routes/userRoutes.js` — route definitions

---

## 🧠 Core Concepts (quick)

### JSON Web Token (JWT) — quick recap

- JWT proves "this user is authenticated". It's compact and signed.
- Flow used in this project:
    1. Client sends credentials to `POST /auth/sign-in`
    2. Server verifies credentials and issues a signed token (JWT) with user id in `sub`.
    3. Client sends `Authorization: Bearer <token>` to protected routes.
    4. `authMiddleware` verifies the token and attaches user (without `passwordHash`) to `req.user`.

JWT is stateless — no server-side session storage required.

### Middleware

Middleware is a function between request and controller. We use it for:
- Parsing JSON (`express.json()`)
- CORS (`cors()`)
- Auth guard (`authMiddleware`) — verifies JWT and loads user

Example of how `authMiddleware` is used in routes:

```js
// src/routes/authRoutes.js
router.get('/me', authMiddleware, getCurrentUser);
```

---

## 🔌 API Endpoints (what's implemented now)

Base URL: `http://localhost:3000`

Auth routes (prefix `/auth`):

- `POST /auth/sign-up` — Public — register a new user (Class 4.1 -> sign-up implemented)
    - Validates input (Zod), hashes password (bcrypt), saves via Prisma.
    - Returns created user object (includes timestamps and id).

- `POST /auth/sign-in` — Public — login and receive JWT
    - Validates input, compares password, returns `accessToken` (JWT).

- `GET /auth/me` — Private — returns current user profile
    - Requires `Authorization: Bearer <token>` header; middleware populates `req.user`.

User routes (prefix `/users`):

- `GET /users` — Public — returns list of users (omits passwordHash)
- `GET /users/:id` — Public — return one user by id (validated as UUID)
- `PATCH /users/:id` — Public — partial update (validated)
- `DELETE /users/:id` — Public — delete user (validated)

Notes:
- Controllers use `prisma.user.*` operations and omit `passwordHash` from responses.
- Validation is implemented with Zod in controllers.

---

## 🔐 Environment variables (required)

Create a `.env` file at repository root and set:

```js
DATABASE_URL="postgresql://your-username:your-password@localhost:5432/your-database-name?schema=public"
JWT_SECRET="your_super_secret_key"
```

Keep the real secret out of VCS.

---

## 🚀 How to run locally (quick)

1. Install dependencies

```bash
npm install
```

2. Apply Prisma migrations (creates tables)

```bash
npx prisma migrate dev --name init
```
or
```bash
npx prisma migrate dev --name "your-migration-name"
```

3. Generate Prisma client

```bash
npx prisma generate
```

4. Compile TypeScript

```bash
npx tsc
```

5. Start dev server

```bash
npm run dev
```

Server will listen at `http://localhost:3000`.
---

## 🧪 Quick examples

Sign up (already implemented in Class 4.1 and present in Class 4.2 codebase):

```js
POST http://localhost:3000/auth/sign-up
```
**Request Body:**
```js
{
  "firstName":"John",
  "lastName":"Doe",
  "email":"john@example.com",
  "password":"password123"
}
```

Sign in (returns `accessToken`):

```js
POST http://localhost:3000/auth-sign-in
```
**Request Body:**
```js
{
  "email":"john@example.com",
  "password":"password123"
}
```
**Response (200 OK):**
```js
{
    "status": "success",
    "message": "User signed in successfully",
    "data": {
        "accessToken": "<token>"
    }
}
```

Get current user (replace `<token>` with actual token):

```js
"Authorization: Bearer <token>" http://localhost:3000/auth/me
```
**Response (200 OK):**
```json
{
    "status": "success",
    "message": "User fetched successfully",
    "data": {
        "user": {
            "id": "uuid-generated-by-prisma",
            "firstName": "test",
            "lastName": "user",
            "email": "test@gmail.com",
            "createdAt": "a timestamp",
            "updatedAt": "a timestamp"
        }
    }
}
```

---

## 🔑 Key takeaways

- Authentication implemented across classes 4.1 (sign-up) and 4.2 (sign-in + JWT + middleware).
- Code is modular: controllers, routes, middleware, database.
- Use `.env` to secure secrets and `JWT_SECRET` to sign tokens.
- Prisma handles schema, migrations, and type-safe queries.

---


