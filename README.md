# RelayDesk

RelayDesk is a full-stack **Customer Support & SLA Triage Desk** built with **Flutter**, **Serverpod 4**, **PostgreSQL**, and **Redis**.

## Features

- **Role-Based Authentication**: Sign Up, Sign In, Sign Out, salted SHA-256 password hashing (`AppUser` + `AuthSessionToken`), and role-scoped permissions (`Customer`, `Agent`, `Admin`).
- **Role-Scoped Ticket Visibility**: Customers view and manage only their own tickets and public replies; Agents/Admins view all queues, internal agent notes, and desk-wide SLA metrics.
- **SLA Policies & Support Queues**: Queues (`Billing & Invoices`, `API & Webhooks`, `Account & SSO`) define first-response and resolution SLA targets; ticket deadlines scale automatically by priority (`Urgent`, `High`, `Medium`, `Low`).
- **Threaded Conversations & Internal Notes**: Public customer replies and private internal agent notes, plus one-click insertion of Canned Replies / Macros.
- **Redis Caching & Real-Time Streaming**: Staff desk summaries are cached via Serverpod's global cache (`RelaydeskService.summaryCachePrefix`, 30s TTL) with automatic invalidation, plus live updates over `DeskEndpoint.streamUpdates`.

## First-Time Setup (Local)

1. **Start PostgreSQL and Redis** (requires Docker Desktop):
   ```bash
   cd relaydesk_server
   docker compose up --build --detach
   ```
2. **Apply migrations and start Serverpod**:
   ```bash
   cd ..
   dart pub get
   cd relaydesk_server
   serverpod start --apply-migrations
   ```
3. **Run the Flutter app**:
   ```bash
   cd relaydesk_flutter
   flutter run -d chrome
   ```

## Running Tests

- **Serverpod Integration Tests** (`relaydesk_server/`, uses embedded PostgreSQL):
  ```bash
  dart test -j 1
  ```
- **Flutter Widget Tests** (`relaydesk_flutter/`):
  ```bash
  flutter test
  ```
