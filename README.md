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

1. **Requirement.** One testable behavior, numbered `REQ-1`, `REQ-2`, and so on, in `docs/requirements.md`.
2. **Test case.** How to prove that requirement, numbered `TC-1`, in `docs/test-protocol.md`, including the expected result.
3. **Implementation and automation.** The API and React screen for that requirement, then one automated test for that case.

You play the product, development, and test roles. Use a small Git branch and a pull request for each requirement. When a test fails because the app is wrong, write a defect in `docs/defects/` with the steps, the expected result, and the actual result.

Building one requirement at a time is the normal way teams ship. Skipping the database, accounts, or tests would be the shortcut.

## Tools

| Layer | Choice | Role |
| --- | --- | --- |
| Website | React, TypeScript, and Vite | The pages people use in the browser |
| API | Python and Flask | JSON only. Gunicorn serves it in Docker and in production |
| Data | PostgreSQL | The same database locally and in the cloud |
| Migrations | Alembic | Versioned changes to the database tables |
| Photos | S3-compatible object storage | Listing images. Local development uses MinIO, which speaks the S3 API |
| Accounts | Email, password hash, and a session cookie | Sign in, and only the owner can edit or delete a listing |
| Local services | Docker Compose | Runs PostgreSQL and MinIO on your machine |
| Tests | Robot Framework | Keyword-driven browser tests. Some cases use the Selenium library. Others use the Playwright library |
| More tests | TypeScript with WebdriverIO or Cucumber | A second suite for a few of the same flows |
| Quality checks | Ruff for Python, ESLint for TypeScript | Run in GitHub Actions with the tests |
| Pipeline | GitHub Actions | Test on every push. Deploy only after the tests pass |
| Cloud | Docker image on AWS, then the domain | HTTPS on MyOwnThrifty.com |

Work in WSL Ubuntu. GitHub Actions is the CI/CD tool for this repo because the project is hosted on GitHub. GitLab CI and Jenkins are other products that do the same job.

## Architecture

```text
React + TypeScript website
   |
   | JSON over HTTPS
   v
Flask API (Gunicorn)
   |
   +-- PostgreSQL
   +-- S3-compatible photo storage
```

Delivery path:

```text
Git push to GitHub
   -> GitHub Actions
   -> lint, then Robot Framework tests and TypeScript tests
   -> save log.html, report.html, and other logs
   -> if the tests pass, build a Docker image and deploy
```

## Build order

1. Write the requirements and test cases for accounts, browse, view, post, photo, and sold or delete.
2. In Ubuntu, create a virtual environment and install the Python dependencies.
3. Add Docker Compose for PostgreSQL and MinIO.
4. Create the Flask JSON API, PostgreSQL models, and Alembic migrations.
5. Create the React and TypeScript website with Vite. Screens call the API.
6. Add accounts before posting is open to more than one person.
7. Add photo upload through the S3-compatible storage.
8. Automate the test cases in Robot Framework as each screen starts working.
9. Add the TypeScript browser suite for a few of those same cases.
10. Add `.github/workflows/tests.yml` so GitHub Actions runs lint and both suites and stores the reports.
11. Write one defect report and one test-run summary.
12. Deploy the Docker image to AWS and point MyOwnThrifty.com at it.

## CI/CD with GitHub Actions

CI means every push is tested on a clean machine. CD means a change that passes those tests is deployed.

When `.github/workflows/tests.yml` exists, a run looks like this:

1. You push a branch or open a pull request.
2. GitHub starts a fresh Ubuntu runner.
3. The runner checks out the code and installs Python, Node, and the dependencies.
4. It starts PostgreSQL, MinIO, the Flask API, and the React website, then runs lint and both test suites.
5. It uploads the logs and HTML reports as artifacts.
6. The commit shows a green check or a red failure.
7. A passing run on the main branch can build the Docker image and deploy it. The Flask development server stays on your machine.

Secrets stay in GitHub's secret settings, not in the workflow file.

## Test engineer checklist

| Skill | Where it will live |
| --- | --- |
| Requirements and test cases | `docs/requirements.md` and `docs/test-protocol.md` |
| Robot Framework, Selenium, and Playwright | `tests/robot/` |
| TypeScript browser tests | `tests/typescript/` |
| CI/CD results | `.github/workflows/tests.yml` and the saved reports |
| Defects | `docs/defects/` |
| Test-run summary | `docs/test-reports/` |

## Local setup

Prerequisites: Python 3, Node.js, Docker, Git, and a virtual environment. Robot Framework's Selenium and Playwright libraries need their browsers installed once.

```bash
cd "/mnt/c/Users/Anthony/!projects/MyOwnThrifty"
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Copy `.env.example` to `.env` and keep `.env` out of Git. The Flask, Vite, and Docker Compose commands will go here after those files exist.

## Repository layout

```text
MyOwnThrifty/
  backend/                 Flask JSON API, models, and Alembic migrations
  frontend/                React, TypeScript, and Vite
  tests/robot/             Robot Framework tests
  tests/typescript/        TypeScript browser tests
  docs/requirements.md
  docs/test-protocol.md
  docs/defects/
  docs/test-reports/
  docker-compose.yml       PostgreSQL and MinIO
  .github/workflows/tests.yml
  requirements.txt
  README.md
```

`backend/` is empty on purpose. Build it from the requirements above.
