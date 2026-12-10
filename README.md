# APS

APS is a Ruby on Rails application for internal administrative operations. It manages employees, meetings, contracts, devices, maintenance records, salaries, vacations, notifications, languages, and user access.

## Main features

- Employee management
- User activation and deactivation
- Password recovery
- Role-based access control
- Meeting and event scheduling
- Participant notifications
- Device inventory and maintenance tracking
- Contract management
- Salary and vacation records
- Language switching
- Excel exports
- SMS integration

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

## Requirements

- Ruby 3.1.7
- Bundler 2.6.9
- PostgreSQL 13+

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

Update the values in `.env` for your local PostgreSQL configuration.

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

Do not commit real credentials.

## Database setup

Prepare the development database:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Load demo data:

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:seed
```

The seed can be executed multiple times without duplicating the demo records.

## Demo account

```text
Email: admin@aps.local
Password: Password123!
```

The password can be changed through `SEED_ADMIN_PASSWORD`.

## Demo data

The seed creates:

- 1 administrator
- 2 languages
- 2 events
- 2 devices
- 2 contracts

## Run the application

```bash
DISABLE_SPRING=1 bundle _2.6.9_ exec rails server
```

Open:

```text
http://localhost:3000
```

## Tests

Prepare the test database:

```bash
RAILS_ENV=test DISABLE_SPRING=1 bundle _2.6.9_ exec rails db:prepare
```

Run the test suite:

```bash
OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES DISABLE_SPRING=1 bundle _2.6.9_ exec rspec
```

## Continuous integration

GitHub Actions runs the RSpec suite against PostgreSQL on pushes and pull requests.

## Project structure

```text
app/
  controllers/
  models/
  services/

spec/
  controllers/
  models/
  requests/
  services/
```
