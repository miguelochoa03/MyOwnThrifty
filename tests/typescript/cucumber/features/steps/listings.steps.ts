import { Given, When, Then } from "@cucumber/cucumber";
import assert from "node:assert/strict";
import { getListingsFromDatabase, Listing } from "../../scripts/db_listings";

let response: Response;

Given("the API is running", async function () {
    const response = await fetch("http://127.0.0.1:5000/listings");
    assert.equal(response.status, 200);
})

When("I request the listings endpoint with no login", async function () {
    response = await fetch("http://127.0.0.1:5000/listings")
});

Then("the response status is {int}", async function (status: number) {
    assert.equal(response.status, status);
});

Then("every listing returned by the API is in the database", async function () {
    const apiListings = (await response.json()) as Listing[];
    const dbListings = await getListingsFromDatabase();

    for (const item of apiListings) {
        const found = dbListings.some(
            (row) =>
                row.id === item.id &&
                row.title === item.title &&
                row.price === item.price &&
                row.size === item.size &&
                row.condition === item.condition &&
                row.city === item.city &&
                row.status === item.status
        );
        assert.equal(found, true);
    }
});