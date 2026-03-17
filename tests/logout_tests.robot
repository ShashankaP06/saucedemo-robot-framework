*** Settings ***
Documentation     Logout test scenarios
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Setup       Open Browser To Base Url
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}logout-fail-${TEST NAME}.png

Default Tags      logout    smoke

*** Test Cases ***
Logout From Products Page
    [Tags]    logout    smoke
    Login With Valid User
    Verify Products Page Loaded
    Logout
    Verify Logged Out

Logout After Adding To Cart
    [Tags]    logout
    Login With Valid User
    Add First Product To Cart
    Logout
    Verify Logged Out
    Navigate To Login Page
    Login With Valid User
    Open Cart
    Verify Cart Item Count    0
