*** Settings ***
Documentation     Reusable keywords for browser, navigation, and utilities
Resource          ../variables.robot
Resource          ../locators/locators.robot
Library           SeleniumLibrary    implicit_wait=${IMPLICIT_WAIT}    run_on_failure=Capture Page Screenshot

*** Keywords ***
Apply Environment Config
    [Documentation]    Override BASE_URL, BROWSER, HEADLESS from environment if set.
    ${url}=    Get Base Url From Environment
    ${browser}=    Get Browser From Environment
    ${headless}=    Get Headless From Environment
    Set Suite Variable    ${BASE_URL}    ${url}
    Set Suite Variable    ${BROWSER}    ${browser}
    Set Suite Variable    ${HEADLESS}    ${headless}

Open Browser To Base Url
    [Documentation]    Opens browser and navigates to base URL. Supports headless via HEADLESS variable.
    ${browser}=    Set Variable If    ${HEADLESS}    headlesschrome    ${BROWSER}
    Open Browser    url=${BASE_URL}    browser=${browser}
    Set Selenium Timeout    ${ELEMENT_TIMEOUT}
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Maximize Browser Window
    Title Should Be    Swag Labs

Close Browser Session
    [Documentation]    Closes the browser and cleans up
    Close All Browsers

Capture Screenshot On Failure
    [Documentation]    Captures screenshot to reports/screenshots on failure (called by listener or manually)
    Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}failure-${TEST NAME}-{index}.png

Wait And Click
    [Documentation]    Waits for element and clicks it
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=${ELEMENT_TIMEOUT}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Waits for element and clears then inputs text
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}    timeout=${ELEMENT_TIMEOUT}
    Clear Element Text    ${locator}
    Input Text    ${locator}    ${text}

Get Base Url From Environment
    [Documentation]    Returns BASE_URL; can be overridden by env ROBOT_BASE_URL
    ${env_url}=    Get Environment Variable    ROBOT_BASE_URL    default=
    Return From Keyword If    """${env_url}""" != ""    ${env_url}
    Return From Keyword    ${BASE_URL}

Get Browser From Environment
    [Documentation]    Returns browser; can be overridden by env ROBOT_BROWSER
    ${env_browser}=    Get Environment Variable    ROBOT_BROWSER    default=
    Return From Keyword If    """${env_browser}""" != ""    ${env_browser}
    Return From Keyword    ${BROWSER}

Get Headless From Environment
    [Documentation]    Returns headless flag; can be overridden by env ROBOT_HEADLESS
    ${env_headless}=    Get Environment Variable    ROBOT_HEADLESS    default=
    Return From Keyword If    """${env_headless}""" == "true"    ${TRUE}
    Return From Keyword If    """${env_headless}""" == "1"    ${TRUE}
    Return From Keyword    ${HEADLESS}

Run Keyword With Retry
    [Documentation]    Runs the given keyword up to N times until it passes (for flaky tests).
    [Arguments]    ${keyword_name}    @{args}    ${retries}=${RETRY_COUNT}
    FOR    ${i}    IN RANGE    ${retries}
        ${status}    ${error}=    Run Keyword And Ignore Error    Run Keyword    ${keyword_name}    @{args}
        Return From Keyword If    """${status}""" == "PASS"
        Log    Attempt ${i + 1}/${retries} failed: ${error}    level=WARN
    END
    Fail    Keyword "${keyword_name}" failed after ${retries} retries
