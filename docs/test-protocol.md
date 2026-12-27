# MyOwnThrifty.com Test Protocol

## TC-1
Verifies: REQ-1
Objective: Confirm GET /listings returns listings with the required fields.

Precondition:
- The database is running and the listings table has at least one row.
- The API is running.
- The request is sent with no account and no sign-in.

Steps:
1. Send GET /listings with no login.
2. Read the response body.

Expected result:
- The response is a list of the listings stored in the database.
- Each item includes id, title, price, size, condition, city, and status.
- No required field is missing.
- The request succeeds without an account.

Pass: the response is a list, every item has all seven fields, every item is in the database and no sign-in was required.
Fail: the response is not a list, any item is missing one of those fields, any item is not in the database or the request is rejected because no account was provided.

## TC-2
Verifies: REQ-2
Objective: Confirm each listing field has the required type and allowed value.

Precondition:
- The API is running.
- At least one sample listing exists.

Steps:
1. Send GET /listings.
2. Check the type and value of each field on every item.

Expected result:
- id is an integer.
- title, size, condition, and city are text.
- price is a number greater than or equal to 0.
- status is available or sold.

Pass: every item matches those types and values.
Fail: any field has the wrong type, or status is not available or sold.