# Plans

You are building MyOwnThrifty.com, a local online thrift board. People will sign in, post clothes with a photo, and browse listings. You will build the website, the API, the tests, and later the cloud deploy, one requirement at a time.

The folders stay split the whole way:

docs/ is what the site must do, and how you prove it
frontend/ is the React website people see
backend/ is the Flask API and the database
tests/ is the automated checks
The whole path
1. Write the plan. In docs/requirements.md, number what the site must do: REQ-1, REQ-2, and so on. In docs/test-protocol.md, write the matching check for each one: TC-1, TC-2. Nothing is coded yet.

2. Set up the machine. In Ubuntu, create the Python virtual environment and install requirements.txt. This is preparation, not the website.

3. Start the local services. Docker Compose will run PostgreSQL, which stores listings, and MinIO, which stores photos the same way Amazon S3 will.

4. Build the API. In backend/, Flask answers requests with JSON: list listings, get one listing, create a listing. Alembic records database table changes. The API does not draw pages.

5. Build the website. In frontend/, React and TypeScript draw the screens. Vite turns that code into HTML, CSS, and JavaScript. The screens ask the Flask API for data.

6. Add accounts, then photos. Sign-in comes before posting is open to more than one person. Only the person who posted a listing can mark it sold or delete it. Photos go through the storage that MinIO provides locally.

7. Automate the checks as you go. After a screen works, add a Robot Framework test in tests/robot/ for that TC-. Some tests use the Selenium library. Others use the Playwright library. Later, add a second TypeScript suite in tests/typescript/ for a few of the same cases.

8. Let GitHub run the tests. A workflow in .github/workflows/ runs the checks on every push and saves the reports. A red failure means you investigate. If the app is wrong, you write a defect in docs/defects/.

9. Put it on the cloud. After the site works locally and the tests pass, package the API in Docker, deploy it to AWS, and point MyOwnThrifty.com at it. The React site, the API, and the database are the same ones you built locally. AWS is where they run for other people.

Payments, chat, and shipping stay after that first release.

How one feature moves
For each requirement, the order is always the same: write the REQ, write the TC, build the API piece, build the screen, add the automated test, then go to the next requirement. You do not build the whole website and add tests at the end.





# MyOwnThrifty

MyOwnThrifty.com is a local online thrift board. People create an account, post clothes they want to sell or give away, and other people browse those posts. The first release stays in one area and uses local pickup. Payments, chat, and shipping are separate products and come after this release.

This repository is a personal project for learning full-stack development and software test engineering the way a product team does. Use sample listings while you build. Do not put real customer payments or personal data in it.

The project folder is `MyOwnThrifty`. The website name is MyOwnThrifty.com.

## What version 1 includes

You own the look, the category names, and the wording. Version 1 is still a complete website:

- Create an account and sign in
- Browse listings and filter by city, category, or size
- Open one listing and see its title, price, size, condition, city, photo, and seller
- Post a listing with a photo. Title, price, city, and photo are required
- Mark your own listing sold, or delete it. Another user cannot change it

## How to work like a small team

For each feature, write three things before moving on:

1. **Requirement** in `docs/requirements.md`, numbered `REQ-1`, `REQ-2`, and so on.
2. **Test case** in `docs/test-protocol.md`, numbered `TC-1`, with the expected result.
3. **Code and automation.** API change in `backend/`, screen change in `frontend/`, and one automated test in `tests/`.

Use a small Git branch and a pull request for each requirement. When a test fails because the app is wrong, write a defect in `docs/defects/` with the steps, the expected result, and the actual result.

## How the repo is organized

Four areas, and they stay separate:

| Area | Folder | What belongs there |
| --- | --- | --- |
| Product and test writing | `docs/` | Requirements, test cases, defect reports, test-run summaries |
| Website | `frontend/` | React, TypeScript, CSS, and the Vite setup. This is the HTML, CSS, and JavaScript people see |
| API and data | `backend/` | Flask, database models, Alembic migrations |
| Test automation | `tests/` | Robot Framework in `tests/robot/`. The TypeScript browser suite in `tests/typescript/` |

Delivery files stay at the root or in `.github/`: `docker-compose.yml`, `Dockerfile`, `requirements.txt`, and `.github/workflows/`. Those start the local services, package the API, and run the checks.

Do not put tests inside `frontend/` or `backend/`. Do not put React code in `backend/`. A requirement, the screen, the API, and the test for one feature should be findable in those four places.

## Repository layout

```text
MyOwnThrifty/
  frontend/                         React, TypeScript, CSS, Vite
  backend/                          Flask JSON API
    migrations/                     Alembic database changes
  tests/
    robot/                          Robot Framework tests
    typescript/                     WebdriverIO or Cucumber tests
  docs/
    requirements.md                 REQ-1, REQ-2, ...
    test-protocol.md                TC-1, TC-2, ... linked to a REQ
    defects/                        One file per defect
    test-reports/                   One file per test run
  .github/workflows/tests.yml       Lint, test, save reports, then deploy
  docker-compose.yml                Local PostgreSQL and MinIO
  Dockerfile                        API image that AWS runs
  requirements.txt                  Python dependencies
  .env.example                      Variable names only. Real values stay in .env
  README.md
```

`frontend/` and `backend/` are empty on purpose. Fill them in the build order below.

## What you write, what runs it, and what reaches AWS

The pages are HTML, CSS, and JavaScript. TypeScript and React are how you write them. The other tools run, store, test, or host that site. The same website and API go to AWS. AWS is the hosting layer, not a second app.

| Piece | What it is | On AWS |
| --- | --- | --- |
| React, TypeScript, CSS | The screens | The built HTML, CSS, and JavaScript are deployed |
| Vite | Turns the React app into those browser files and refreshes the page while you work | Stays on your machine and in GitHub Actions |
| Python and Flask | The JSON API | Same code, running in Docker |
| Gunicorn | Runs Flask for real users | Same program, inside the container |
| PostgreSQL | Stores accounts and listings | Same database engine, hosted on AWS (RDS) |
| Alembic | Applies table changes in order | Same migration files run against the cloud database |
| MinIO | Stores photos locally with the S3 API | Replaced by Amazon S3. The upload code stays |
| Docker | Packages the API | The image is what AWS runs |
| Docker Compose | Starts PostgreSQL and MinIO on your computer | Stays local |
| Password hash and session cookie | Sign-in, and only the owner can change a listing | Same code, served over HTTPS |
| Git and GitHub | History and the remote repo | Stay on GitHub |
| Ruff and ESLint | Check Python and TypeScript | Run in GitHub Actions |
| Robot Framework | Browser tests with the Selenium library and the Playwright library | Run in GitHub Actions |
| WebdriverIO or Cucumber | Second TypeScript browser suite | Runs in GitHub Actions |
| GitHub Actions | Lint, test, save reports, deploy after a pass on main | The bridge from your laptop to AWS |
| Domain and HTTPS | MyOwnThrifty.com | Cloud only |
| IAM, networking, logs | Who can reach the servers, and where logs go | Cloud only. Learn these at deploy time |

## Architecture

```text
frontend/   React + TypeScript
               |
               | JSON over HTTPS
               v
backend/    Flask API, run by Gunicorn
               |
               +-- PostgreSQL
               +-- photo storage (MinIO locally, S3 on AWS)

docs/       requirements, test cases, defects, run reports
tests/      Robot Framework and the TypeScript suite
.github/    runs tests, then deploys the Docker image
```

## Build order

1. Write the requirements and test cases for accounts, browse, view, post, photo, and sold or delete.
2. In Ubuntu, create a virtual environment and install the Python dependencies.
3. Add `docker-compose.yml` for PostgreSQL and MinIO.
4. Create the Flask JSON API, models, and Alembic migrations in `backend/`.
5. Create the React and TypeScript website with Vite in `frontend/`. Screens call the API.
6. Add accounts before posting is open to more than one person.
7. Add photo upload through the S3-compatible storage.
8. Automate each new test case in `tests/robot/` as the screen starts working.
9. Add `tests/typescript/` for a few of those same cases.
10. Add `.github/workflows/tests.yml` so GitHub Actions runs lint and both suites and stores the reports.
11. Write one defect report and one test-run summary.
12. Deploy the Docker image to AWS and point MyOwnThrifty.com at it.

## CI/CD with GitHub Actions

CI means every push is tested on a clean machine. CD means a change that passes those tests is deployed.

When `.github/workflows/tests.yml` exists, a run looks like this:

1. You push a branch or open a pull request.
2. GitHub starts a fresh Ubuntu runner.
3. The runner checks out the code and installs Python, Node, and the dependencies.
4. It starts PostgreSQL, MinIO, the Flask API, and the React website, then runs Ruff, ESLint, and both test suites.
5. It uploads the logs and HTML reports as artifacts.
6. The commit shows a green check or a red failure.
7. A passing run on the main branch can build the Docker image and deploy it. The Flask development server stays on your machine.

Secrets stay in GitHub's secret settings, not in the workflow file. Work in WSL Ubuntu. GitLab CI and Jenkins are other CI/CD products. This repo uses GitHub Actions because it is hosted on GitHub.

## Local setup

Prerequisites: Python 3, Node.js, Docker, Git, and a virtual environment. Robot Framework's Selenium and Playwright libraries need their browsers installed once.

```bash
cd "/mnt/c/Users/Anthony/!projects/MyOwnThrifty"
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Copy `.env.example` to `.env` and keep `.env` out of Git. The Flask, Vite, and Docker Compose commands will go here after those files exist.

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
