*** Settings ***
Documentation     Login page keywords (Page Object Model)
Resource          ../variables.robot
Resource          ../locators/locators.robot
Resource          common_keywords.robot

*** Keywords ***
Navigate To Login Page
    [Documentation]    Opens app and ensures login page is displayed
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${LOGIN_USERNAME_INPUT}    timeout=${ELEMENT_TIMEOUT}
    Page Should Contain Element    ${LOGIN_BUTTON}

Login With Credentials
    [Documentation]    Performs login with given username and password
    [Arguments]    ${username}    ${password}
    Wait And Input Text    ${LOGIN_USERNAME_INPUT}    ${username}
    Wait And Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}
    Wait And Click    ${LOGIN_BUTTON}

Login With Valid User
    [Documentation]    Login using default valid credentials
    Login With Credentials    ${DEFAULT_USERNAME}    ${DEFAULT_PASSWORD}
    Wait Until Location Contains    inventory    timeout=${ELEMENT_TIMEOUT}
    Wait Until Element Is Visible    ${PRODUCTS_TITLE}    timeout=${ELEMENT_TIMEOUT}

Verify Login Page Error Message
    [Documentation]    Verifies that an error message is shown on login page
    [Arguments]    ${expected_message}=Epic sadface:
    Wait Until Element Is Visible    ${LOGIN_ERROR_MESSAGE}    timeout=${ELEMENT_TIMEOUT}
    Element Should Contain    ${LOGIN_ERROR_MESSAGE}    ${expected_message}

Verify Login Successful
    [Documentation]    Asserts user is on products/inventory page
    Wait Until Location Contains    inventory    timeout=${ELEMENT_TIMEOUT}
    Element Should Be Visible    ${PRODUCT_LIST}
    Title Should Be    Swag Labs

Verify Still On Login Page
    [Documentation]    Asserts current page is login (invalid login scenario)
    Location Should Contain    saucedemo.com
    Element Should Be Visible    ${LOGIN_BUTTON}
    Element Should Be Visible    ${LOGIN_USERNAME_INPUT}
