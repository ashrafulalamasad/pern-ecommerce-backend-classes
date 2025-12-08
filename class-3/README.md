# Node.js + Express Backend API Intro 🚀

**Topic:** Building a JSON-based CRUD REST API  
**Module:** PERN Stack Mastery (Level-1)

---

Welcome to Class 3 of the PERN Stack Mastery course. In this session, we transition from basic JavaScript to backend development, building our first REST API with Node.js and Express.js.

## Agenda

- What is Node.js? Why do we use it?
- Browser vs Node.js Environment
- Built-in modules in Node.js
- File System Module in Node.js
- Creating a Server with raw Node.js
- What is Express? Why do we need a backend framework?
- Creating a server with Express.js
- Understanding RESTFul APIs
- Creating CRUD APIs for Users with Express

## System Architecture

The architecture shows how Node.js fits into the full-stack picture, running on the server to handle backend logic and API requests.

## Creating a Server with raw Node.js

Before using Express, let's understand how servers work at the core level:

```javascript
const http = require('node:http');

const hostname = '127.0.0.1'; // localhost
const port = 3000;

const server = http.createServer((req, res) => {
    // Set the HTTP header for the response
    res.statusCode = 200; // OK
    res.setHeader('Content-Type', 'text/plain');

    // Send the response body
    res.end('Hello World from the server!\n');
});

server.listen(port, hostname, () => {
    console.log(`Server running at http://${hostname}:${port}/`);
});
```

**Problems with Raw Node.js:**
- Manual routing (need to check `req.url` manually)
- No built-in JSON parsing
- Verbose code for simple tasks

**Solution:** Use Express.js! 🎉

## What is Express? Why do we need a backend framework?

Express.js simplifies backend development by providing:
- **Routing:** Clean URL handling (`app.get()`, `app.post()`, etc.)
- **Middleware:** Built-in support for CORS, JSON parsing, etc.
- **Error Handling:** Structured approach to handling errors
- **Code Organization:** Better structure for larger applications

## Creating a Server with Express.js

Here's a basic Express.js server setup:

```javascript
const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());           // Enable CORS
app.use(express.json());   // Parse JSON bodies

// Routes
app.get('/', (req, res) => {
    res.json({ message: 'Hello from Express.js!' });
});

app.get('/api/users', (req, res) => {
    res.json({ users: [] });
});

// You can add more routes here...

// Start the server
app.listen(PORT, () => {
    console.log(`Express server running on http://localhost:${PORT}`);
});
```

This basic Express server is much cleaner than the raw Node.js version and includes essential middleware for modern API development.

## 🛠️ Project: User Management System

This project is a fully functional **REST API** for managing users. Instead of a real database (like PostgreSQL), we used a local `data.json` file to persist data. This demonstrates how databases essentially work (Reading/Writing data) under the hood.

### 📂 File Structure
| File | Description |
| :--- | :--- |
| **`server.js`** | The main backend application containing all routes and logic. |
| **`data.json`** | Acts as our database. Stores user data in JSON array format. |
| **`package.json`** | Manages project dependencies (`express`, `cors`, etc.). |

### 🚀 How to Run the Project

#### 1. Install Dependencies
```bash
npm install
```

#### 2. Start the Server
```bash
npm run dev
```

The server will start running at: **`http://localhost:3000`**

## Browser vs Node.js Environment

| Feature | Browser | Node.js |
|:---|:---|:---|
| **Purpose** | Run JavaScript for web pages | Run JavaScript on servers/computers |
| **Global Object** | `window` | `global` |
| **DOM Access** | ✅ Yes | ❌ No |
| **File System** | ❌ No | ✅ Yes (`fs` module) |
| **Use Cases** | Interactive websites | APIs, CLI tools, servers |

### Why Node.js?
- JavaScript everywhere (frontend + backend)
- Non-blocking I/O (handles many requests efficiently)
- Massive ecosystem (npm packages)
- Fast execution (V8 engine)

### Why Express.js?
Raw Node.js HTTP server is too low-level. Express simplifies:
- Routing (`app.get()`, `app.post()`, etc.)
- Middleware (CORS, JSON parsing)
- Error handling
- Code organization

## Understanding RESTful APIs

**REST** = **RE**presentational **S**tate **T**ransfer

### Key Principles:
1. **Resources:** Everything is a resource (users, products, etc.)
2. **HTTP Verbs:** Actions on resources
3. **Stateless:** Each request is independent

### HTTP Methods (CRUD Operations):

| HTTP Method | CRUD Operation | Example |
|:---|:---|:---|
| **GET** | Read | Get all users / Get user by ID |
| **POST** | Create | Create a new user |
| **PUT** | Update (Full) | Replace entire user data |
| **PATCH** | Update (Partial) | Update specific fields |
| **DELETE** | Delete | Remove a user |

## 📋 What We Built

In this class, we created a complete **User Management System** with the following features:

- ✅ **Raw Node.js Server**: Understanding the fundamentals
- ✅ **Express.js Server**: Building on top of raw Node.js
- ✅ **RESTful API**: Full CRUD operations for users
- ✅ **File-based Storage**: Using JSON file as database
- ✅ **Error Handling**: Proper HTTP status codes
- ✅ **Middleware**: CORS and JSON parsing

The API supports all CRUD operations and demonstrates the power of Express.js over raw Node.js development.

## 📡 API Endpoints Documentation

### Base URL: `http://localhost:3000`

| Method | Endpoint | Description | Request Body |
|:---|:---|:---|:---|
| **GET** | `/users` | Get all users | None |
| **GET** | `/users/:id` | Get user by ID | None |
| **POST** | `/users` | Create new user | `{ name, job, country }` |
| **PUT** | `/users/:id` | Replace user (full update) | `{ name, job, country }` |
| **PATCH** | `/users/:id` | Update user (partial) | Any user fields you want to update|
| **DELETE** | `/users/:id` | Delete user | None |

## Example Requests:

### 1. Get All Users
```js
GET http://localhost:3000/users
```
No request body is needed to fetch all users.

**Response (200 OK)**  
It will show the list of all users in JSON format.
```json
[
  {
    "id": 1,
    "name": "Ashraful Alam",
    "job": "Full Stack Developer",
    "country": "Bangladesh"
  },
  // Other users...
]
```

### 2. Create a New User
```js
POST http://localhost:3000/users
```
**Request Body:**
```json
{
  "name": "Jane Smith",
  "job": "Designer",
  "country": "UK"
}
```

**Response (201 Created):**  
A new user will be added to the list with a unique ID that is automatically generated by the server.
```json
{
  "id": 2, // It will be 1 greater than the previous max ID
  "name": "Jane Smith",
  "job": "Designer",
  "country": "UK"
}
```

### 3. Update User (Full)
```js
PUT http://localhost:3000/users/:id
```
Replace :id with the ID of the user you want to update. I am using id 2 here.

**Request Body:**
```json
{
  "name": "John Smith",
  "job": "Senior Developer",
  "country": "Canada"
}
```
**Response (200 OK):**  
The updated user data:
```json
//Before update
{
  "id": 2,
  "name": "Jane Smith",
  "job": "Designer",
  "country": "UK"
}
//After update
{
  "id": 2,
  "name": "John Smith",
  "job": "Senior Developer",
  "country": "Canada"
}
```

### 4. Update User (Partial)
```js
PATCH http://localhost:3000/users/:id
```
Replace :id with the ID of the user you want to update. I am using id 2 here. It will update the specific fields provided in the request body.

**Request Body:**  
```json
{
  "job": "Project Manager"
}
```
**Response (200 OK):**  
The updated user data:
```json
//Before update
{
  "id": 2,
  "name": "John Smith",
  "job": "Senior Developer",
  "country": "Canada"
}
//After update
{
  "id": 2,
  "name": "John Smith",
  "job": "Project Manager", // Updated field
  "country": "Canada"
}
```

### 5. Delete User
```js
DELETE http://localhost:3000/users/:id
```
Replace :id with the ID of the user you want to delete. I am using id 2 here.

To delete user only id is needed no need to pass anything at request body

**Response (204 No Content)**  
The user will be removed from the users list.

---

## 🔑 Key Concepts Learned

### 1. **File System Module (`fs/promises`)**
- `fs.readFile()` - Read file contents
- `fs.writeFile()` - Write/overwrite file
- Uses async/await for non-blocking operations

### 2. **Middleware**
```javascript
app.use(cors())          // Allows frontend apps to call this API
app.use(express.json())  // Parses JSON request bodies
```

### 3. **Route Parameters**
```javascript
app.get('/users/:id', ...)  // :id is a dynamic parameter
req.params.id               // Access the value
```

### 4. **HTTP Status Codes**
- `200` - OK
- `201` - Created (for POST requests)
- `204` - No Content (for DELETE)
- `404` - Not Found
- `500` - Internal Server Error

### 5. **Auto-Increment IDs**
```javascript
const maxId = users.length > 0 ? Math.max(...users.map(u => u.id)) : 0;
const newId = maxId + 1;
```

### 6. **PUT vs PATCH**
- **PUT:** Replaces entire resource (all fields required)
- **PATCH:** Updates specific fields only
