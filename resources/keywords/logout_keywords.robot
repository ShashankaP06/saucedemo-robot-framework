*** Settings ***
Documentation     Logout and menu keywords (Page Object Model)
Resource          ../variables.robot
Resource          ../locators/locators.robot
Resource          common_keywords.robot

*** Keywords ***
Open Menu
    [Documentation]    Opens the hamburger menu
    Wait And Click    ${MENU_BUTTON}
    Wait Until Element Is Visible    ${MENU_LOGOUT_LINK}    timeout=${ELEMENT_TIMEOUT}

Logout
    [Documentation]    Opens menu and clicks Logout
    Open Menu
    Wait And Click    ${MENU_LOGOUT_LINK}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    ${BASE_URL}
    Title Should Be    Swag Labs

Verify Logged Out
    [Documentation]    Asserts user is on login page (logged out)
    Element Should Be Visible    ${LOGIN_USERNAME_INPUT}
    Element Should Be Visible    ${LOGIN_PASSWORD_INPUT}
    Element Should Be Visible    ${LOGIN_BUTTON}
    Location Should Not Contain    inventory
