# APS

A Ruby on Rails application for internal administrative operations, originally built to support day-to-day business processes around employees, contracts, meetings, devices, maintenance, salaries, vacations, notifications, and access control.

The project has been modernized from its original Rails 5 codebase to **Ruby 3.1.7 and Rails 6.1.7.10**, with a focus on maintainability, safer configuration, stronger domain rules, automated testing, reproducible local setup, and CI.

## What this project demonstrates

- Modernizing and stabilizing a legacy Rails application
- Authentication with Devise
- Role-based authorization with CanCanCan
- Domain validations and business rules
- Service-object extraction from controller logic
- PostgreSQL-backed application design
- Environment-based configuration with Dotenv
- Idempotent seed data for reproducible setup
- RSpec and Shoulda Matchers
- GitHub Actions CI
- External integration through Twilio
- Excel reporting and administrative workflows

## Main capabilities

- Employee management
- User activation and deactivation
- Password recovery
- Role-based access control
- Meeting and event scheduling
- Participant notifications
- Device inventory
- Device maintenance tracking
- Contract management
- Automatic contract execution-rate calculation
- Salary records
- Vacation records
- Language switching
- Excel exports
- SMS integration
- Reproducible demo data

## Tech stack

- Ruby 3.1.7
- Rails 6.1.7.10
- PostgreSQL
- Devise
- CanCanCan
- RSpec
- Shoulda Matchers
- jQuery
- Turbolinks
- Bootstrap Sass
- DataTables
- CarrierWave
- MiniMagick
- CKEditor
- caxlsx
- Twilio
- Dotenv
- GitHub Actions

## Modernization and backend hardening

The repository includes work to improve the original application without rewriting its business behavior from scratch.

Key improvements include:

- upgraded runtime support to Ruby 3.1.7
- upgraded Rails to 6.1.7.10
- replaced hard-coded database credentials with environment variables
- added local `.env` support for development and test
- added `.env.example` for reproducible setup
- introduced idempotent demo seeds
- strengthened model validations
- improved ownership and role-based authorization
- changed account mutations to safer non-GET routes
- extracted event participant notification logic into a service object
- replaced unsafe notification query construction with parameterized ActiveRecord queries
- reduced controller responsibilities
- expanded RSpec coverage across models, requests, controllers, and services
- added PostgreSQL-backed CI with GitHub Actions

## Architecture

Authentication is handled by **Devise** and authorization by **CanCanCan**.

Business behavior that does not belong directly in controllers is progressively extracted into service objects.

Example:

```text
app/services/events/notify_participants.rb
```

This service resolves event participants and creates the related notifications without keeping that behavior inside the controller.

The application also includes a dedicated SMS integration:

```text
app/services/send_sms.rb
```

## Core domain models

```text
User
Event
Contract
Device
Maintaince
Salary
Vacation
Notification
Message
Language
Archive
```

Examples of domain behavior include:

- users can be active or inactive
- events validate that their end time is later than their start time
- devices require a unique inventory number
- contracts calculate their execution percentage from total and executed values

## Project structure

```text
app/
  controllers/
  models/
  services/
    events/
      notify_participants.rb
    send_sms.rb

spec/
  controllers/
  models/
  requests/
  services/

.github/
  workflows/
    ci.yml
```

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

Create the local environment file:

```bash
cp .env.example .env
```

Example configuration:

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

Real credentials should never be committed.

## Database

Prepare the development database:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Load demo data:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:seed
```

The seed is idempotent and can be executed multiple times safely.

## Demo data

The seed creates:

- 1 administrator
- 2 languages
- 2 events
- 2 devices
- 2 contracts

Default local administrator:

```text
Email: admin@aps.local
Password: Password123!
```

The password can be overridden through `SEED_ADMIN_PASSWORD`.

## Run the application

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

Then open:

```text
http://localhost:3000
```

## Tests

Prepare the test database:

```bash
RAILS_ENV=test DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Run the suite:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rspec
```

The suite covers core model behavior, authorization, event notification logic, services, and request/controller behavior.

## Continuous integration

GitHub Actions runs the test suite against PostgreSQL on pushes and pull requests.

The workflow:

- starts PostgreSQL 13
- installs Ruby 3.1.7
- installs Bundler 2.6.9
- prepares the test database
- runs RSpec

## Upgrade strategy

The application currently runs Rails 6.1 while retaining its previous Rails 5.2 framework defaults.

That separation is intentional: runtime/dependency upgrades are validated independently from framework-default behavioral changes, reducing the risk of mixing unrelated migration problems in the same step.
