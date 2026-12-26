# Repository Guidelines

## Project Structure & Module Organization

This repository is an early-stage learning project for an e-commerce app. The initial folder skeleton is:

```text
frontend/
services/
  auth/
  cart/
  catalog/
  orders/
infra/
  docker/
docs/
  architecture/
```

These are planned boundaries; the directories do not yet contain application code or package manifests. Keep each service and the frontend self-contained, and place tests and static assets alongside or within the component they belong to. Update this guide and the README as the layout gains implementation details.

For the proposed architecture and MVP feature inventory, consult [docs/architecture/c4.md](docs/architecture/c4.md). Treat items marked as proposed or undecided as planning notes, not implemented requirements.

## Technology Stack

- **Frontend:** React with TypeScript, created and run with Vite. Use the latest stable versions that are compatible with one another, and record exact versions in the package manifest and lockfile.
- **Backend:** Node.js services, with one independently deployable service for each application module included in the MVP. Use the latest Active LTS release for production work; avoid prerelease and end-of-life releases.
- **Data ownership:** Each service owns its data and database. Services must not read or write another service's database directly; exchange data through documented service APIs or events.
- **Database ownership:** Use SQL Server for authentication, catalog, and orders, and Redis for the cart. Each SQL Server service must have its own database and credentials. Do not let one service read or write another service's database directly. Define Redis persistence and expiration behavior before relying on it for cart recovery.
- **Local environment:** Use Docker Compose to run the frontend, backend services, and their databases locally. Keep service configuration in environment variables and commit only safe `.env.example` files.

## MVP Scope

The MVP includes a product catalog, cart, order creation without payment, and optional customer accounts. Customers must be able to place an order as guests; do not make authentication a checkout requirement. Payment integration and an admin panel/role are deferred. Catalog data will be loaded from a file or an authorized source; the import method is still undecided. See [docs/architecture/c4.md](docs/architecture/c4.md) for the current feature inventory and open decisions.

Keep this section aligned with the actual implementation. Before adding a technology, document its purpose, the service that owns it, and how it is configured and run. Record API conventions, service-to-service communication, authentication/session strategy, schema migration approach, and supported test commands as those decisions are made.

## Build, Test, and Development Commands

No application code, package manifests, or Compose configuration currently define runnable commands. Once added, document the repository-level setup and commands here. For now, inspect each service's `package.json` for its supported scripts and use the root Docker Compose file, when present, to start the full stack. Do not assume a command works across all services.

## Feature Development Workflow

When implementing a user story or building a feature, use the `user-story-backlog` skill and work in complete vertical slices. Follow the selected story through its database layer, backend and API, and frontend where applicable. Check its acceptance criteria and present the finished changes and verification results for the user's review. Leave room for the user to make or request adjustments before committing.

## Coding Style & Naming Conventions

Follow the formatter and lint rules configured by each service. Use clear, consistent names: PascalCase for React components, camelCase for JavaScript variables and functions, and descriptive lowercase directory names. Keep service-specific code and configuration within that service. Avoid adding a new formatter or style tool without a project need; record any adopted conventions in the relevant service documentation.

## Testing Guidelines

No test framework or coverage target is configured yet. When adding a service or frontend, include focused tests using the framework selected for that package, name test files consistently (for example, `*.test.js`), and add the test command to that package's scripts. Run the relevant package checks before submitting changes.

## Commit & Pull Request Guidelines

The user reviews the changes and creates commits personally. Do not run `git commit` when a slice is complete.

The Git history currently contains only the initial commit, so no commit-message convention is established. Use short, imperative commit subjects that describe one change (for example, `Add catalog service scaffold`). Pull requests should explain the change and its purpose, list verification performed, link related issues when applicable, and include screenshots for visible frontend changes.

## Security & Configuration

Keep credentials and local environment files out of version control. `.env` files are ignored; provide safe configuration examples through `.env.example` without real secrets. Do not commit database dumps, generated build output, or `node_modules`.

## Collaboration Preferences

- Communicate in English throughout this project unless the user asks otherwise.
- At the end of each response, include a brief, natural-sounding correction of the user's latest prompt. Keep the correction separate from the main answer and focused on wording, not the user's ideas.
