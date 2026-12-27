*** Settings ***
Library     RequestsLibrary
Library     Collections
Library     python_scripts/db_listings.py

*** Variables ***
${BASE_URL}     http://127.0.0.1:5000

*** Keywords ***
Get Listings From API
    Create Session      api     ${BASE_URL}
    ${response}=     GET On Session      api     /listings
    Status Should Be    200     ${response}
    ${listings}=    Set Variable    ${response.json()}
    RETURN      ${listings}


*** Test Cases ***
TC-1 GET Listings With No Login
    Create Session      api     ${BASE_URL}
    ${response}=    GET On Session      api     /listings
    Status Should Be    200     ${response}

TC-1 Confirm Every Listing Returned Is In Database
    ${api_listings}=    Get Listings From API
    ${db_listings}=     Get Listings From Database
    FOR     ${item}     IN      @{api_listings}
        List Should Contain Value       ${db_listings}      ${item}
    END

TC-1 Confirm API Did Not Leave Out A Row In Database
    ${api_listings}=    Get Listings From API
    ${db_listings}=     Get Listings From Database
    FOR     ${item}     IN      @{db_listings}
        List Should Contain Value       ${api_listings}     ${item}
    END

TC-1 GET Listings Returns Required Fields
    Create Session      api     ${BASE_URL}
    ${response}=    GET On Session      api     /listings
    Status Should Be    200     ${response}

    ${listings}=    Set Variable    ${response.json()}
    Should Not Be Empty     ${listings}

    FOR     ${item}     IN      @{listings}
        Dictionary Should Contain Key       ${item}     city
        Dictionary Should Contain Key       ${item}     condition
        Dictionary Should Contain Key       ${item}     id
        Dictionary Should Contain Key       ${item}     price
        Dictionary Should Contain Key       ${item}     size
        Dictionary Should Contain Key       ${item}     status
        Dictionary Should Contain Key       ${item}     title
    END

TC-2 Listing Fields Have Required Types And Values
    ${api_listings}=    Get Listings From API
    Should Not Be Empty     ${api_listings}

    FOR     ${item}     IN      @{api_listings}
        Dictionary Should Contain Key       ${item}     city
        Dictionary Should Contain Key       ${item}     condition
        Dictionary Should Contain Key       ${item}     id
        Dictionary Should Contain Key       ${item}     price
        Dictionary Should Contain Key       ${item}     size
        Dictionary Should Contain Key       ${item}     status
        Dictionary Should Contain Key       ${item}     title

        Should Be True      isinstance($item["city"], str)
        Should Be True      isinstance($item["condition"], str)
        Should Be True      type($item["id"]) is int
        Should Be True      type($item["price"]) in (int, float) and $item["price"] >= 0
        Should Be True      isinstance($item["size"], str)
        Should Be True      isinstance($item["status"], str) and ($item["status"] == "available" or $item["status"] == "sold")
        Should Be True      isinstance($item["title"], str)
    END