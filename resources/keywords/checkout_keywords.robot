*** Settings ***
Documentation     Checkout flow keywords (Page Object Model)
Resource          ../variables.robot
Resource          ../locators/locators.robot
Resource          common_keywords.robot

*** Keywords ***
Fill Checkout Information
    [Documentation]    Fills first name, last name, postal code on checkout step one
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait And Input Text    ${CHECKOUT_FIRST_NAME}    ${first_name}
    Wait And Input Text    ${CHECKOUT_LAST_NAME}    ${last_name}
    Wait And Input Text    ${CHECKOUT_POSTAL_CODE}    ${postal_code}

Click Checkout Continue
    [Documentation]    Clicks Continue on checkout step one
    Wait And Click    ${CHECKOUT_CONTINUE_BUTTON}
    Wait Until Element Is Visible    ${CHECKOUT_FINISH_BUTTON}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    checkout-step-two

Finish Checkout
    [Documentation]    Clicks Finish on overview to complete order
    Wait And Click    ${CHECKOUT_FINISH_BUTTON}
    Wait Until Element Is Visible    ${COMPLETE_HEADER}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    checkout-complete

Verify Order Success Message
    [Documentation]    Verifies thank you / success message on complete page
    [Arguments]    ${expected_header}=Thank you for your order!
    Wait Until Element Is Visible    ${COMPLETE_HEADER}    timeout=${ELEMENT_TIMEOUT}
    Element Text Should Be    ${COMPLETE_HEADER}    ${expected_header}

Verify Checkout Complete Page
    [Documentation]    Asserts user is on checkout complete page
    Location Should Contain    checkout-complete
    Element Should Be Visible    ${COMPLETE_HEADER}
    Element Should Be Visible    ${BACK_HOME_BUTTON}
