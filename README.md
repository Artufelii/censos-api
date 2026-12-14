# Censos API

Business census and registry system for Coacalco City, Mexico. It was used to register roughly 3,500 businesses in the municipal census. A Rust API built with Rocket that also serves the React single-page app.

**Live demo:** [censos.arturoalvarez.website](https://censos.arturoalvarez.website/)  
**Demo access:** `Arturo` / `admin123456`

## Stack

- **Rust + Rocket 0.5** — JSON API and static file serving
- **MySQL** — data storage (`mysql` crate)
- **JWT + bcrypt** — authentication (`jsonwebtoken`)
- **React 18 + TypeScript + Vite + MUI** — frontend in `frontend/`

## Features

- Business registry with folio, contract, activity, address, zone and status.
- Full CRUD for businesses, field notifiers and zones.
- Login and password update with JWT tokens.
- Tables are created on startup if they do not exist (`src/migrations.rs`).
- Serves the compiled frontend from `frontend/dist`, so API and UI share one origin.

## Project structure

```text
src/
  main.rs          Rocket setup, CORS, static files and route mounting
  auth.rs          Login, password update and token verification
  business.rs      Business registry endpoints
  notifiers.rs     Field notifier endpoints
  zones.rs         Zone endpoints
  db.rs            MySQL connection pool
frontend/          React + TypeScript client
migration/         SQL up/down scripts
artemis.sh         Manual migration runner
```

## API

All routes are mounted under `/api`:

| Method | Path | Description |
|---|---|---|
| `POST` | `/api/auth/login` | Authenticate and get a JWT |
| `PUT` | `/api/auth/update-password/<username>` | Update a password |
| `POST` | `/api/auth/verify-token` | Verify a JWT |
| `GET` | `/api/business` | List business records |
| `GET` | `/api/business/<id>` | Get one record |
| `POST` | `/api/business/create` | Create a record |
| `PUT` | `/api/business/update/<id>` | Update a record |
| `DELETE` | `/api/business/delete/<id>` | Delete a record |
| `GET/POST` | `/api/notifiers`, `/api/notifiers/create-notifier` | Field notifiers |
| `PUT/DELETE` | `/api/notifiers/update-notifier/<id>`, `/api/notifiers/delete/<id>` | Field notifiers |
| `GET/POST` | `/api/zones`, `/api/zones/create-zone` | Zones |
| `PUT/DELETE` | `/api/zones/update-zone/<id>`, `/api/zones/delete/<id>` | Zones |

## Run locally

Requirements: Rust, MySQL and Node.js 18+.

1. Create an empty MySQL database.
2. Create a `.env` file in the repository root:

   ```bash
   MYSQL_URL=mysql://user:password@localhost:3306/censos
   ```

3. Build the frontend (optional: `frontend/dist` is versioned, so a clean clone already has it):

   ```bash
   cd frontend
   yarn install
   yarn build
   cd ..
   ```

4. Start the API:

   ```bash
   cargo run
   ```

The app is served at `http://localhost:8000`. The tables are created automatically on first start. If you prefer to apply the SQL by hand:

```bash
DB_USER=censos DB_PASSWORD=secret DB_NAME=CENSOS ./artemis.sh create
```

For frontend development, `yarn dev` proxies `/api` to `http://localhost:8000`.
