# MyOwnThrifty

MyOwnThrifty.com is a local online thrift board. People post clothes they want to sell or give away, and other people browse those posts. Viewing and posting do not require an account. The first release stays in one area and uses local pickup. Photos, payments, chat, and shipping come after the listing API and the website work.

This repository is a personal project for learning full-stack development and software test engineering. Use sample listings while you build. Do not put real customer payments or personal data in it.

The project folder is `MyOwnThrifty`. The website name is MyOwnThrifty.com.

## What exists now

- `GET /listings` returns listings stored in PostgreSQL
- Each listing includes `id`, `title`, `price`, `size`, `condition`, `city`, and `status`
- No account is required to view listings
- REQ-1 and REQ-2 are in `docs/requirements.md`
- TC-1 and TC-2 are in `docs/test-protocol.md`
- Robot Framework automates those cases in `tests/robot/listings.robot`
- The latest run summary is in `docs/test-reports.md`

The React website, posting, photos, Cucumber, Jasmine, and GitHub Actions are not built yet.

## What version 1 includes

You own the look, the category names, and the wording. Version 1 does not use accounts:

- Browse listings and filter by city, category, or size
- Open one listing and see its title, price, size, condition, city, and photo
- Post a listing with a photo. Title, price, city, and photo are required
- Mark a listing sold, or delete it

## How to work like a small team

For each feature, write three things before moving on:

1. **Requirement** in `docs/requirements.md`, numbered `REQ-1`, `REQ-2`, and so on.
2. **Test case** in `docs/test-protocol.md`, numbered `TC-1`, with the expected result.
3. **Code and automation.** API change in `backend/`, screen change in `frontend/` when a screen exists, and automated tests in `tests/`.

API tests can be automated before the React screens exist. When a test fails because the app is wrong, write a defect in `docs/defects/` with the steps, the expected result, and the actual result. Record each run in `docs/test-reports.md`. Add a new dated section for each run. Do not keep the Robot `report.html`, `log.html`, or `output.xml` files.

## How the repo is organized

| Area | Folder | What belongs there |
| --- | --- | --- |
| Product and test writing | `docs/` | Requirements, test cases, defect reports, and the test-run summary |
| Website | `frontend/` | React, TypeScript, CSS, and Vite. Not started yet |
| API and data | `backend/` | Flask JSON API and the listing model |
| Test automation | `tests/` | Robot Framework now. Cucumber and Jasmine next, against the same API |

Do not put tests inside `frontend/` or `backend/`. Do not put React code in `backend/`.

## Repository layout

```text
MyOwnThrifty/
  frontend/                         React, TypeScript, CSS, Vite (not started)
  backend/
    app.py                          Flask JSON API
  tests/
    robot/
      listings.robot                TC-1 and TC-2
      db_listings.py                Reads listings from PostgreSQL
    typescript/
      cucumber/                     Same API checks, not started
      jasmine/                      Same API checks, not started
  docs/
    requirements.md
    test-protocol.md
    test-reports.md
    defects/
  requirements.txt
  README.md
```

## Tools

| Piece | What it is | Status |
| --- | --- | --- |
| Python and Flask | JSON API | `GET /listings` works |
| PostgreSQL | Stores listings | Running locally as a system service |
| React, TypeScript, CSS, Vite | The website | Not started |
| Robot Framework | API tests now. Selenium and Playwright libraries after the screens exist | TC-1 and TC-2 pass |
| Cucumber | TypeScript API checks, written as feature steps | Next |
| Jasmine | TypeScript API checks, written as specs | Next |
| WebdriverIO | Browser tests | After the screens exist |
| GitHub Actions | Run the suites on every push and save the reports | After the local suites pass |
| Docker and AWS | Package and host the site | After the tests and the website work |

Work in WSL Ubuntu. GitHub Actions is the CI/CD tool for this repo because the project is hosted on GitHub.

## Architecture

```text
GET /listings
      |
      v
Flask API
      |
      v
PostgreSQL listing table
```

Later, the React website will call this API. The API does not render pages.

## What to do next

1. Add the same TC-1 and TC-2 checks in Cucumber and in Jasmine.
2. Run Robot Framework, Cucumber, and Jasmine on your machine.
3. Record the run in `docs/test-reports.md`.
4. Add GitHub Actions after those suites pass locally.
5. Build the React screens, then add Selenium, Playwright, and WebdriverIO against the UI.

## Run the Robot tests

Start PostgreSQL and the API first. Then, from the project root:

```bash
source .venv/bin/activate
robot --pythonpath tests/robot tests/robot/listings.robot
```

## CI/CD with GitHub Actions

CI means every push is tested on a clean machine. CD means a change that passes those tests is deployed. The workflow does not exist yet. It should be added only after Robot Framework, Cucumber, and Jasmine pass locally.

When it exists, a run will check out the code, start PostgreSQL and the API, run the three suites, and save the reports. A passing run on `main` can later build and deploy. Secrets stay in GitHub's secret settings, not in the workflow file.

## Local setup

```bash
cd "/mnt/c/Users/Anthony/!projects/MyOwnThrifty"
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Put the database URL in `.env`. Do not commit `.env`.

## Start the database

PostgreSQL has to be running before the API. Run these in Ubuntu. `sudo` will ask for your Ubuntu password.

```bash
sudo service postgresql start
sudo service postgresql status
```

The status should say the server is online.

The first time only, create the local user and database. Use lowercase `-u`:

```bash
sudo -u postgres psql
```

At the `postgres=#` prompt:

```sql
CREATE USER myownthrifty WITH PASSWORD 'choose-a-local-password';
CREATE DATABASE myownthrifty OWNER myownthrifty;
\q
```

Put the same password in `.env`. Do not commit `.env`.

```text
DATABASE_URL=postgresql+psycopg://myownthrifty:YOUR_PASSWORD@localhost:5432/myownthrifty
```

If the user or database already exists, skip the create step. Check with:

```bash
sudo -u postgres psql -c "\du" -c "\l"
```

## Start the API

Run these in Ubuntu. Leave this terminal open while you test. Stop the API with Ctrl+C.

```bash
cd "/mnt/c/Users/Anthony/!projects/MyOwnThrifty"
source .venv/bin/activate
pip install -r requirements.txt
cd backend
python app.py
```

The API listens at http://127.0.0.1:5000. Check the listings with:

```bash
curl -s http://127.0.0.1:5000/listings
```

Start PostgreSQL first. The first API start creates the `listing` table in PostgreSQL and adds the sample listings if the table is empty. No account is required.
