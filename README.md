# APS

APS is a Ruby on Rails application for internal administrative operations. It manages employees, meetings, contracts, devices, maintenance records, salaries, vacations, notifications, languages, and role-based access.

The project was originally built on Rails 5 and has been modernized to run on Ruby 3.1.7 and Rails 6.1.7.10 while preserving the existing application behavior. The hardening work focuses on maintainability, safer configuration, stronger domain rules, authorization, automated tests, reproducible demo data, and continuous integration.

## Tech stack

- Ruby 3.1.7
- Rails 6.1.7.10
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
- GitHub Actions

The application currently retains its original Rails 5.2 framework defaults while running on Rails 6.1. This keeps the runtime upgrade separate from framework-default behavioral changes.

## Main capabilities

- Employee management and account activation/deactivation
- Role-based authorization
- Password reset through Devise
- Meeting and event scheduling
- Participant notifications
- Device inventory and maintenance records
- Contract tracking with automatic execution-rate calculation
- Salary and vacation records
- Language switching
- Excel exports
- Seeded demo data for local evaluation

## Backend hardening

The modernization work includes:

- Ruby 3.1 compatibility
- Rails 6.1 migration
- Environment-based database configuration
- Dotenv support for development and test
- Idempotent demo seeds
- Domain validations
- Ownership-based authorization
- Safer non-GET routes for account mutations
- Event notification service extraction
- Parameterized notification queries
- Reduced controller responsibilities
- RSpec coverage for core behavior
- Removal of hard-coded local credentials
- PostgreSQL-backed GitHub Actions CI

## Requirements

- Ruby 3.1.7
- Bundler 2.6.9
- PostgreSQL 13+ recommended

## Setup

Clone the repository:

```bash
git clone https://github.com/marcs16/aps.git
cd aps
```

Install dependencies:

```bash
bundle _2.6.9_ install
```

Create your local environment file:

```bash
cp .env.example .env
```

Adjust the values in `.env` for your local PostgreSQL installation.

## Environment variables

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=aps_development
DB_NAME_TEST=aps_test
DB_USERNAME=postgres
DB_USERNAME_TEST=postgres
DB_PASSWORD=
SEED_ADMIN_PASSWORD=Password123!
```

The `.env` file is ignored by Git and should never contain committed credentials.

## Database setup

Prepare the development database:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Load demo data:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:seed
```

The seed is idempotent, so it can be executed repeatedly without duplicating the demo records.

## Demo data

The seed creates:

- 1 administrator
- 2 languages
- 2 meetings/events
- 2 devices
- 2 contracts

Default local administrator:

```text
Email: admin@aps.local
Password: Password123!
```

Change the local seed password through `SEED_ADMIN_PASSWORD` in `.env`.

## Running the application

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

Open:

```text
http://localhost:3000
```

On macOS, if an Objective-C fork safety error appears:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

## Tests

Prepare the test database:

```bash
RAILS_ENV=test DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Run the full RSpec suite:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rspec
```

The suite covers model validations, authorization rules, event notifications, services, and request/controller behavior.

## Continuous integration

GitHub Actions runs the RSpec suite against PostgreSQL on every push and pull request.

The workflow:

- starts PostgreSQL 13
- installs Ruby 3.1.7 and Bundler 2.6.9
- prepares the test database
- runs the full RSpec suite

## Key domain components

```text
app/models/
  user.rb
  event.rb
  contract.rb
  device.rb
  maintaince.rb
  salary.rb
  vacation.rb
  notification.rb
  language.rb

app/services/
  events/notify_participants.rb
  send_sms.rb

spec/
  models/
  requests/
  services/
  controllers/
```

## Architecture notes

Authentication is handled with Devise and authorization with CanCanCan. Business behavior that does not belong in controllers is progressively extracted into service objects, such as event participant notification. Database configuration is environment-driven, and local secrets are loaded from `.env` only in development and test.

## Upgrade strategy

Rails 6.1 is introduced first while the application keeps its previous framework defaults. Moving `config.load_defaults` can be handled separately so dependency/runtime changes are not mixed with framework-default behavioral changes.
