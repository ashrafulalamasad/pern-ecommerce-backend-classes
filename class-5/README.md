# Class 5: Product & Category APIs 🛡️

**Topic:** Role-Based Access Control (RBAC), Admin Middleware & CRUD  
**Module:** PERN Stack Mastery (Level-1)

---

## 📋 Class Agenda
In the previous class, we handled *Authentication* (Who are you?). In this class, we implemented **Authorization** (What are you allowed to do?).

1.  **Admin Middleware:** Creating logic to verify if a user has an `admin` role.
2.  **Middleware Chaining:** Securing routes using multiple checks (`Auth` -> `Admin`).
3.  **Category Management:** Full CRUD operations for Categories.
4.  **Product Management:** Full CRUD operations for Products.
5.  **Public vs Private Routes:** Deciding which APIs are open to everyone and which are restricted.

---

## 🏗️ Project Structure Updates
We added new controllers, routes, and a critical middleware for authorization.

| Type | New Files | Description |
| :--- | :--- | :--- |
| **Middleware** | `src/middleware/adminMiddleware.js` | Checks if `req.user.role === 'ADMIN'`. |
| **Controllers** | `categoryController.js`, `productController.js` | Logic for managing inventory. |
| **Routes** | `categoryRoutes.js`, `productRoutes.js` | API endpoints definition. |

---

## 🧠 Core Concepts

### 1. Authorization vs Authentication
* **Authentication:** Verifying the Token (Logged in or not?). handled by `authMiddleware`.
* **Authorization:** Verifying the Role (Admin or Customer?). handled by `adminMiddleware`.

### 2. Middleware Chaining 🔗
We used a chain of responsibilities to protect sensitive data.
> **Flow:** Request ➡️ `authMiddleware` (Is Token Valid?) ➡️ `adminMiddleware` (Is Admin?) ➡️ `Controller` (Execute Logic)

If any step fails, the request is stopped immediately.

---

## 🔌 API Endpoints Implemented

### 📦 Product Routes (`/products`)
| Method | Endpoint | Access | Description |
| :--- | :--- | :--- | :--- |
| **GET** | `/product` | 🌍 Public | Get all products. |
| **GET** | `/product/:id` | 🌍 Public | Get single product details. |
| **POST** | `/product` | 🔒 **Admin** | Create a new product. |
| **PUT** | `/product/:id` | 🔒 **Admin** | Update product details. |
| **DELETE** | `/product/:id` | 🔒 **Admin** | Remove a product. |

### 🗂️ Category Routes (`/categories`)
| Method | Endpoint | Access | Description |
| :--- | :--- | :--- | :--- |
| **GET** | `/category` | 🌍 Public | List all categories. |
| **GET** | `/category/:id` | 🌍 Public | Get single category details. |
| **POST** | `/category` | 🔒 **Admin** | Create a new category. |
| **PUT** | `/category/:id` | 🔒 **Admin** | Update a category. |
| **DELETE** | `/category/:id` | 🔒 **Admin** | Delete a category. |

---

## 🚀 How to Run locally

### 1. Install Dependencies
```bash
npm install
```

### 2. Setup Environment
Create a .env file in the root directory and add:

```js
DATABASE_URL="postgresql://your-username:your-password@localhost:5432/your-database-name?schema=public"
JWT_SECRET="your_super_secret_key"
```

### 3. Run Prisma Migration
Sync your database schema with the latest changes:

```js
npx prisma migrate dev --name init
```
or
```js
npx prisma migrate dev --name "your-migration-name"
```

### 4. Compile TypeScript

```js
npx tsc
```

### 5. Start Server
Run the development server:

```js
npm run dev
```

---
