*** Settings ***
Documentation     Cart page keywords (Page Object Model)
Resource          ../variables.robot
Resource          ../locators/locators.robot
Resource          common_keywords.robot

*** Keywords ***
Verify Cart Page Loaded
    [Documentation]    Asserts cart page is displayed
    Wait Until Element Is Visible    ${CART_TITLE}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    cart.html

Verify Cart Contains Item
    [Documentation]    Asserts cart has at least one item with optional name check
    [Arguments]    ${item_name}=${EMPTY}
    Wait Until Element Is Visible    ${CART_ITEM}    timeout=${ELEMENT_TIMEOUT}
    ${count}=    Get Element Count    ${CART_ITEM}
    Should Be True    ${count} >= 1    msg=Cart should contain at least one item
    Run Keyword If    """${item_name}""" != ""    Element Should Contain    ${CART_ITEM}    ${item_name}

Verify Cart Item Count
    [Documentation]    Asserts cart has exactly N items
    [Arguments]    ${expected_count}
    Wait Until Element Is Visible    ${CART_ITEM}    timeout=${ELEMENT_TIMEOUT}
    ${count}=    Get Element Count    ${CART_ITEM}
    Should Be Equal As Numbers    ${count}    ${expected_count}

Get Cart Item Names
    [Documentation]    Returns list of product names in cart
    @{names}=    Get WebElements    ${CART_ITEM_NAME}
    @{result}=    Create List
    FOR    ${el}    IN    @{names}
        ${text}=    Get Text    ${el}
        Append To List    ${result}    ${text}
    END
    Return From Keyword    @{result}

Proceed To Checkout
    [Documentation]    Clicks Checkout button on cart page
    Wait And Click    ${CART_CHECKOUT_BUTTON}
    Wait Until Element Is Visible    ${CHECKOUT_FIRST_NAME}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    checkout-step-one
