*** Settings ***
Documentation     Data-driven keywords using CSV
Resource          ../variables.robot
Resource          login_keywords.robot
Resource          checkout_keywords.robot
Library           ../../libraries/csv_reader.py

*** Keywords ***
Get Login Data From Csv
    [Documentation]    Returns list of dicts from login_data.csv (username, password, expected_result/notes)
    [Arguments]    ${file_name}=login_data.csv
    ${data}=    Get Login Data    ${file_name}
    Return From Keyword    ${data}

Get Checkout Data From Csv
    [Documentation]    Returns list of dicts from checkout_data.csv (first_name, last_name, postal_code)
    [Arguments]    ${file_name}=checkout_data.csv
    ${data}=    Get Checkout Data    ${file_name}
    Return From Keyword    ${data}

Login With Data Row
    [Documentation]    Performs login using a data row dict (keys: username, password)
    [Arguments]    ${row}
    Login With Credentials    ${row}[username]    ${row}[password]

Fill Checkout With Data Row
    [Documentation]    Fills checkout info from a data row dict (first_name, last_name, postal_code)
    [Arguments]    ${row}
    Fill Checkout Information    ${row}[first_name]    ${row}[last_name]    ${row}[postal_code]
