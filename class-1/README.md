# Course Intro + System Architecture

**Topic:** Software Architecture & Environment Setup  
**Module:** PERN Stack Mastery (Level-1)

---

Welcome to Class 1 of the PERN Stack Mastery course. In this session, we'll explore the fundamental concepts of software architecture and set up our development environment for building full-stack applications.

## 📖 What is Software Architecture?
Software architecture is the **high-level blueprint** of a software system. It defines:
* How the system is structured.
* How its components interact.
* How data flows between components.

It focuses on **big-picture decisions**:
1. What parts will the system have?
2. How will those parts communicate?
3. Where will the data live?

> **⭐ Key Difference: Architecture vs. Design**
> * **Software Architecture:** Defines the *skeleton* and high-level components.
> * **Software Design:** Responsible for *code-level* details (modules, class scope, function purposes).

---

## 🏢 Architectural Tiers
A **tier** is a logical layer that groups specific functionality.

### 🔹 1-Tier Architecture
* **Definition:** UI, Business Logic, and Data live in **one single environment** (one computer).
* **Example:** Offline desktop apps (Notepad, Photoshop).

### 🔹 2-Tier Architecture
* **Definition:** Separates the system into **Client** and **Server** (Database). The client communicates directly with the DB.
* **Example:** React apps using Firebase/Supabase directly.

### 🔹 3-Tier Architecture (Standard Web Apps)
Introduces a dedicated middle layer.
1. **Presentation Layer:** Frontend/UI.
2. **Application Layer:** API / Business Logic.
3. **Database Layer:** Data Storage.

### 🔹 N-Tier Architecture (Multi-Tier)
Extends the 3-tier model by adding specialized layers (Caching, Queues, Microservices).
* **Example:** Large systems like Amazon, Netflix, Walmart.

---

## 🌐 Client-Server Model
Every website (Facebook, Twitter, Banking apps) works on a **Request-Response** model.

* **Client:** Sends a request.
* **Server:** Processes and responds with information.
* **Protocol:** Communication happens via **HTTP/HTTPS** (formatted requests) and **TCP/IP** (data travel).

---

## 🧩 Why Architecture Matters?
Software is essentially **Logic + Communication**. Language (Python, Node.js, Java) doesn't matter as much as how the parts fit together.

> "When you understand architecture, every system becomes a set of **Lego blocks**. Once you recognize the pattern, you can build almost anything."

---

## 🛠️ Environment Setup
To build a Fullstack PERN application, we need the following tools:

### ✅ A. Node.js (Runtime Environment)
Runs our backend (Express) and manages frontend tooling.

* **Option A:** Download Installer (Windows/macOS) from [Node.js Official Site](https://nodejs.org/).
* **Option B (Recommended):** Use **NVM** (Node Version Manager).
    ```bash
    # Install Node LTS version using NVM
    nvm install --lts
    nvm use --lts
    
    # Check versions
    node -v
    npm -v
    ```

### ✅ B. PostgreSQL (Database)
Our relational database management system.

* **Option A:** Manual Installer (includes pgAdmin).
* **Option B (macOS):** Postgres.app.
* **Option C (Recommended):** **Docker** 🐳.
    * *Note:* Docker consumes RAM. If you have ≤ 8GB RAM, manual installation might be better.

---



