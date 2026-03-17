*** Settings ***
Documentation     End-to-end: Login -> Add to cart -> Checkout -> Logout
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}e2e-fail-${TEST NAME}.png

Default Tags      e2e    full_flow    smoke

*** Test Cases ***
E2E Complete Purchase And Logout
    [Tags]    e2e    smoke    full_flow
    Open Browser To Base Url
    Login With Valid User
    Verify Products Page Loaded
    Add First Product To Cart
    Verify Cart Badge Count    1
    Open Cart
    Verify Cart Contains Item
    Proceed To Checkout
    Fill Checkout Information    John    Doe    12345
    Click Checkout Continue
    Finish Checkout
    Verify Order Success Message    Thank you for your order!
    Verify Checkout Complete Page
    Logout
    Verify Logged Out

E2E With Data Driven Checkout
    [Tags]    e2e    data_driven
    Open Browser To Base Url
    Login With Valid User
    Add First Product To Cart
    Open Cart
    Proceed To Checkout
    ${data}=    Get Checkout Data From Csv
    ${row}=    Set Variable    ${data}[0]
    Fill Checkout With Data Row    ${row}
    Click Checkout Continue
    Finish Checkout
    Verify Order Success Message    Thank you for your order!
    Logout
    Verify Logged Out
