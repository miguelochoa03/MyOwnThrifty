Feature: List listings

	Scenario: TC-1 GET listings with no login
		Given the API is running
		When I request the listings endpoint with no login
		Then the response status is 200

	Scenario: TC-1 Confirm Every Listing Returned Is In Database
		Given the API is running
		When I request the listings endpoint with no login
		Then every listing returned by the API is in the database