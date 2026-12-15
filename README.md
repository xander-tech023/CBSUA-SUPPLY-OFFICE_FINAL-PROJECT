# CBSUA Supply Office Management System

## Subject

ITELEC 3 Web System and Development & IT108 Advanced Database System

## Course

Bachelor of Science in Information Technology

## Brief Overview

The CBSUA Supply Office Management System is a web-based application designed to manage supply office operations, including inventory, stock requests, receipts, issuances, office allocations, and stock movements. It provides administrators, staff, and end users with a centralized platform for monitoring inventory, processing requests, and maintaining accurate supply records. The system uses a database-driven backend to ensure that transactions and records are stored and managed securely.

## Frameworks and Technologies

- **Front End:** React, Vite, TypeScript, and Tailwind CSS
- **Back End:** Node.js, Express, and TypeScript
- **Database:** MariaDB

## How to Operate, Execute, and Run the System

### Prerequisites

Install the following:

- Node.js version 20.19 or newer
- MariaDB Server
- A database account with permission to access or create the `cbsua_supply_office` database

### Installation

1. Open PowerShell in the project folder.
2. Install the required packages:

   ```powershell
   npm install
   ```

3. Start the MariaDB service and make sure it is available at `127.0.0.1:3306`.
4. Copy `.env.example` to `.env`.
5. Set the database information in `.env`:

   ```env
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_NAME=cbsua_supply_office
   DB_USER=your_database_username
   DB_PASSWORD=your_database_password
   ```

### Run the System

From the project folder, run:

```powershell
npm start
```

The application will build the front end and back end, start the API server, and open the system in the default browser at:

```text
http://127.0.0.1:3001/
```

### Run in Development Mode

To run the API and front end separately with front-end hot reload:

1. In the first PowerShell terminal, run:

   ```powershell
   npm run api
   ```

2. In the second PowerShell terminal, run:

   ```powershell
   npm --prefix vite-cbsua_supply_office run dev -- --host 127.0.0.1 --port 5173
   ```

3. Open:

   ```text
   http://127.0.0.1:5173/
   ```

4. Press `Ctrl+C` in both terminals to stop the development servers.
