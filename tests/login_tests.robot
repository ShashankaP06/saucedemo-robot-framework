*** Settings ***
Documentation     Login test scenarios - valid, invalid, data-driven
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Setup        Open Browser To Base Url
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}login-fail-${TEST NAME}.png

Default Tags      login    smoke

*** Test Cases ***
Valid Login With Standard User
    [Tags]    login    valid    smoke
    Navigate To Login Page
    Login With Credentials    standard_user    secret_sauce
    Verify Login Successful

Invalid Login Wrong Password
    [Tags]    login    invalid
    Navigate To Login Page
    Login With Credentials    standard_user    wrong_password
    Verify Login Page Error Message    Epic sadface: Username and password do not match
    Verify Still On Login Page

Invalid Login Locked Out User
    [Tags]    login    invalid
    Navigate To Login Page
    Login With Credentials    locked_out_user    secret_sauce
    Verify Login Page Error Message    Epic sadface: Sorry, this user has been locked out
    Verify Still On Login Page

Invalid Login Blank Credentials
    [Tags]    login    invalid
    Navigate To Login Page
    Click Element    ${LOGIN_BUTTON}
    Verify Login Page Error Message    Epic sadface: Username is required
    Verify Still On Login Page

Data Driven Login Valid And Invalid
    [Tags]    login    data_driven
    [Template]    Template Login With Expected Result
    standard_user             secret_sauce     pass
    invalid_user              wrong_pass       fail
    locked_out_user           secret_sauce     fail

*** Keywords ***
Template Login With Expected Result
    [Documentation]    Template: login with credentials and assert pass/fail
    [Arguments]    ${username}    ${password}    ${expected}=pass
    Navigate To Login Page
    Login With Credentials    ${username}    ${password}
    Run Keyword If    """${expected}""" == "pass"    Verify Login Successful
    Run Keyword If    """${expected}""" == "fail"    Verify Still On Login Page
