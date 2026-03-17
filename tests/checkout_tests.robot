*** Settings ***
Documentation     Checkout flow tests - fill details, complete purchase, success message
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Setup       Run Keywords    Apply Environment Config    AND    Open Browser To Base Url    AND    Login With Valid User    AND    Add First Product To Cart    AND    Open Cart    AND    Proceed To Checkout
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}checkout-fail-${TEST NAME}.png

Default Tags      checkout    smoke

*** Test Cases ***
Fill User Details And Complete Purchase
    [Tags]    checkout    smoke    e2e
    Fill Checkout Information    John    Doe    12345
    Click Checkout Continue
    Finish Checkout
    Verify Order Success Message    Thank you for your order!
    Verify Checkout Complete Page

Validate Success Message After Purchase
    [Tags]    checkout    smoke
    Fill Checkout Information    Jane    Smith    54321
    Click Checkout Continue
    Finish Checkout
    Element Text Should Be    ${COMPLETE_HEADER}    Thank you for your order!
    Element Should Be Visible    ${BACK_HOME_BUTTON}

Data Driven Checkout
    [Tags]    checkout    data_driven
    [Template]    Template Checkout With Data
    John    Doe        12345
    Jane    Smith      54321
    Test    User       00000

*** Keywords ***
Template Checkout With Data
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Checkout Information    ${first_name}    ${last_name}    ${postal_code}
    Click Checkout Continue
    Finish Checkout
    Verify Order Success Message    Thank you for your order!
