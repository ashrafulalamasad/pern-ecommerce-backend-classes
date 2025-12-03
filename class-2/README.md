# Database Design & Data Modeling 🗄️

**Topic:** ER Diagram, Data Modeling & SQL Schema  
**Module:** PERN Stack Mastery (Level-1)

---

Welcome to Class 2 of the PERN Stack Mastery course. In this session, we'll design the database schema for our e-commerce application, learning about entity relationships, data modeling, and creating SQL tables.

## Agenda

- Understand what data our e-commerce project needs
- Identify core entities (Users, Products, Categories, Orders, etc.)
- Learn the basics of data modeling
- Build the ERD (Entity Relationship Diagram)
- Define relationships (1–M, M–N)
- Convert the ERD into actual database tables
- Create tables in PostgreSQL using SQL
- Insert sample data and run basic queries

---

## 📚 Core Concepts

## What is Data?

**Data** is the information your application needs to remember so it can function properly.

In an e-commerce app, data includes:

- Who the user is
- What products exist
- What's inside the cart
- Which orders were placed
- How much stock is left

Whenever the app needs to *store*, *retrieve*, or *update* information, that is data.

## What is Data Modeling?

Before doing anything else, we should design the **blueprint** of our data:

- **Entities** → the main objects (User, Product, Order…)
- **Attributes** → details of each object (name, price, stock…)
- **Relationships** → how objects connect (1 user → many orders)

This visual plan is called an **ERD (Entity Relationship Diagram)**.

---

## 📂 Repository Files
This folder contains the complete design and script for the database.

| File | Description |
| :--- | :--- |
| **`schema.dbml`** | Contains the **Database DBML Language** code. Can be visualized using [dbdiagram.io](https://dbdiagram.io). |
| **`schema.sql`** | The raw **SQL script** generated from the design. Run this file to create all tables and relationships in PostgreSQL. |

---

## Data Model Overview (Core Entities)
We designed a Relational Database Schema containing the following core entities and their specific roles:

### 1. 👥 Users Table (`users`)
Stores information about all registered users in the system.
* **Role:** Differentiates between `admin` (store managers) and `customer` (buyers).
* **Key Attributes:** `id`, `name`, `email` (unique), `password` (hashed), `role`.
* **Relationship:** A user can place **Many** orders.

### 2. 🗂️ Categories Table (`categories`)
Used to organize products into logical groups (e.g., Electronics, Clothing).
* **Key Attributes:** `id`, `name` (unique).
* **Relationship:** One category contains **Many** products.

### 3. 📦 Products Table (`products`)
Represents the items available for sale in the store.
* **Key Attributes:** `id`, `name`, `price`, `stock` (inventory count), `is_active`.
* **Foreign Key:** Links to `categories` table.
* **Relationship:** A product can appear in **Many** order items.

### 4. 🛒 Orders Table (`orders`)
Tracks the high-level details of a purchase made by a user.
* **Key Attributes:** `id`, `total_price`, `status` (pending, shipped, delivered, cancelled), `created_at`.
* **Foreign Key:** Links to `users` table.
* **Relationship:** An order contains **Many** order items.

### 5. 🧾 Order Items Table (`order_items`)
Acts as a bridge between Orders and Products. It stores exactly what was bought in a specific order.
* **Why needed?** Because a single order can have multiple products with different quantities.
* **Key Attributes:** `quantity`, `price` (snapshot of the product price at the time of purchase).
* **Foreign Keys:** Links to `orders` and `products`.

---

## ⚙️ How to Use

### To Visualize the ER Diagram:
1. Copy the code from `schema.dbml`.
2. Paste it into [dbdiagram.io](https://dbdiagram.io/d).

### To Create the Database:
1. Open **pgAdmin** or a terminal connected to PostgreSQL.
2. Create a database: `CREATE DATABASE pern_ecommerce;`
3. Execute the script found in `schema.sql`.



