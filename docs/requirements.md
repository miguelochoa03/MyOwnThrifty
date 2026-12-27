# MyOwnThrifty.com Requirements

## REQ-1
- Listings are stored in the database
- Viewing listings does not require an account
- GET /listings returns the listings stored in the database
- Each listing includes id, title, price, size, condition, city, and status.

## REQ-2
Each listing field has a defined type and allowed values.
- id is an integer
- title, size, condition, and city are text
- price is a number greater than or equal to 0
- status is one of: available, sold

