# APS

APS is a Ruby on Rails application for internal administrative operations. It manages employees, meetings, contracts, devices, maintenance records, salaries, vacations, notifications, languages, and role-based access.

This repository is being modernized from its original Rails 5 application into a maintainable Rails 6 codebase with stronger domain validation, authorization, automated tests, reproducible seed data, and environment-based configuration.

## Current stack

- Ruby 3.1.7
- Rails 6.1
- PostgreSQL
- Devise
- CanCanCan
- RSpec + Shoulda Matchers
- jQuery / Turbolinks / asset pipeline
- Bootstrap Sass
- DataTables
- CarrierWave + MiniMagick
- CKEditor
- caxlsx
- Twilio integration

The application currently retains its original Rails 5.2 framework defaults while the Rails 6.1 runtime upgrade is validated. This is intentional so framework-default changes can be introduced separately from the runtime upgrade.

## Main capabilities

- Employee management and account activation/deactivation
- Role-based authorization
- Password reset through Devise
- Meeting/event scheduling and participant notifications
- Device inventory and maintenance records
- Contract tracking with automatic execution-rate calculation
- Salary and vacation records
- Language switching
- Excel exports
- Seeded demo data for local evaluation

## Requirements

- Ruby 3.1.7
- Bundler 2.6.9
- PostgreSQL 13+ recommended

## Setup

```bash
git clone https://github.com/marcs16/aps.git
cd aps
git checkout portfolio/backend-hardening
bundle _2.6.9_ install
```

If upgrading an existing checkout from Rails 6.0, refresh the Rails dependency set:

```bash
bundle _2.6.9_ update rails font-awesome-rails tzinfo zeitwerk --conservative
```

## Database configuration

Database credentials are read from environment variables.

```bash
export DB_HOST=localhost
export DB_PORT=5432
export DB_NAME=aps_development
export DB_USERNAME=postgres
export DB_PASSWORD=your_password
```

Create and initialize the database:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:seed
```

## Demo account

The seed creates a local administrator:

```text
Email: admin@aps.local
Password: Password123!
```

Override the password when seeding:

```bash
SEED_ADMIN_PASSWORD='your-password' DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:seed
```

The seed also creates sample languages, meetings, devices, and contracts.

## Running the application

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

On modern macOS, if an Objective-C fork safety error appears:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

Open `http://localhost:3000`.

## Tests

Prepare the test database:

```bash
DB_NAME=aps_test DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare RAILS_ENV=test
```

Run the suite:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rspec
```

The suite covers core model validations, authorization rules, event notifications, and request/controller behavior.

## Hardening work

The hardening branch includes:

- Ruby 3.1 compatibility
- Rails 6.x migration
- Environment-based database configuration
- Idempotent demo seeds
- Domain validations
- Ownership-based authorization
- Safer non-GET routes for account mutations
- Event notification service extraction
- Parameterized notification queries
- Reduced controller responsibilities
- RSpec coverage for core behavior
- Removal of hard-coded local credentials

## Continuous integration

GitHub Actions runs the RSpec suite against PostgreSQL on pushes and pull requests.

## Upgrade strategy

Rails 6.1 is introduced first while the application keeps its previous framework defaults. After runtime compatibility is verified, `config.load_defaults` can be moved separately to reduce the risk of mixing dependency changes with behavioral default changes.
