# 🚀 GradNet – College Networking Platform

GradNet is a **full‑stack college social networking application** designed exclusively for students to connect, interact, and collaborate within their institution using official college email IDs.

This project demonstrates **real‑world full‑stack development practices** with a strong focus on **backend architecture, security, and scalability**.

---

## ✨ Features

### 🔐 Authentication & Security

* College email–based user registration
* Secure login using **JWT (JSON Web Tokens)**
* Password hashing with **bcrypt**
* Protected routes using NestJS Guards

### 📝 Posts & Interaction

* Create posts (authenticated users only)
* View posts from all users
* Ownership‑based authorization (only post owners can delete their posts)

### 🧠 Backend Architecture

* Modular NestJS architecture
* Prisma ORM with PostgreSQL
* Clean separation of controllers, services, and modules
* RESTful API design

### 🎨 Frontend

* Flutter Web application
* Clean UI with reusable widgets
* Auth flow integrated with backend APIs

---

## 🛠️ Tech Stack

### Backend

* **NestJS** (Node.js, TypeScript)
* **Prisma ORM**
* **PostgreSQL**
* **JWT Authentication**

### Frontend

* **Flutter (Web)**

### Tools & Others

* Git & GitHub
* Postman (API testing)
* pgAdmin (Database management)

---

## 📂 Project Structure

```
GradNet/
│
├── backend/
│   └── gradnet-api/
│       ├── src/
│       │   ├── auth/
│       │   ├── posts/
│       │   ├── prisma/
│       │   └── main.ts
│       ├── prisma/
│       │   └── schema.prisma
│       └── package.json
│
├── frontend/
│   └── gradnet_app/
│       ├── lib/
│       ├── assets/
│       └── pubspec.yaml
│
└── README.md
```

---

## ⚙️ Backend Setup Instructions

> Prerequisites: Node.js, PostgreSQL, npm

```bash
cd backend/gradnet-api
npm install
```

Create a `.env` file:

```env
DATABASE_URL=postgresql://USER:PASSWORD@localhost:5432/gradnet_db
JWT_SECRET=your_jwt_secret
```

Run Prisma:

```bash
npx prisma generate
npx prisma migrate dev
```

Start backend server:

```bash
npm run start:dev
```

Backend runs on:

```
http://localhost:3000
```

---

## ⚙️ Frontend Setup Instructions

> Prerequisites: Flutter SDK

```bash
cd frontend/gradnet_app
flutter pub get
flutter run -d chrome
```

---

## 🔗 API Endpoints (Sample)

| Method | Endpoint       | Description                |
| ------ | -------------- | -------------------------- |
| POST   | /auth/register | Register user              |
| POST   | /auth/login    | Login user                 |
| GET    | /posts         | Get all posts              |
| POST   | /posts         | Create post (JWT required) |

---

## 🧪 Security Highlights

* Passwords are never stored in plain text
* JWT used for stateless authentication
* Authorization enforced at route & service level
* Environment variables excluded from GitHub

---

## 📌 Resume‑Ready Description

> **GradNet** is a full‑stack college networking platform built using **NestJS, Prisma, PostgreSQL, and Flutter Web**, featuring secure JWT‑based authentication, modular backend architecture, and ownership‑based authorization.

---

## 👤 Author

**Amulya**
GitHub: [https://github.com/amulya195](https://github.com/amulya195)

---

## ⭐ Future Enhancements

* Comments system
* Likes & reactions
* Pagination & search
* Role‑based access (Admin/Student)

---

⭐ If you like this project, feel free to star the repository!
