*** Settings ***
Documentation     Products / Inventory page keywords (Page Object Model)
Resource          ../variables.robot
Resource          ../locators/locators.robot
Resource          common_keywords.robot

*** Keywords ***
Verify Products Page Loaded
    [Documentation]    Asserts products list is visible and has items
    Wait Until Element Is Visible    ${PRODUCT_LIST}    timeout=${ELEMENT_TIMEOUT}
    Wait Until Element Is Visible    ${PRODUCT_ITEM}    timeout=${ELEMENT_TIMEOUT}
    ${count}=    Get Element Count    ${PRODUCT_ITEM}
    Should Be True    ${count} >= 1    msg=At least one product should be displayed

Get Product Count
    [Documentation]    Returns number of product items on page
    ${count}=    Get Element Count    ${PRODUCT_ITEM}
    Return From Keyword    ${count}

Get First Product Name
    [Documentation]    Returns text of first product name
    Wait Until Element Is Visible    ${PRODUCT_ITEM_NAME}    timeout=${ELEMENT_TIMEOUT}
    ${name}=    Get Text    css:.inventory_list .inventory_item:nth-child(1) .inventory_item_name
    Return From Keyword    ${name}

Add First Product To Cart
    [Documentation]    Clicks Add to cart on the first product
    Wait Until Element Is Visible    ${PRODUCT_ITEM}    timeout=${ELEMENT_TIMEOUT}
    Click Button    css:.inventory_list .inventory_item:nth-child(1) button.btn_inventory
    Wait Until Element Is Visible    ${REMOVE_FROM_CART_BUTTON}    timeout=5

Add Product To Cart By Name
    [Documentation]    Adds product to cart by its display name (e.g. "Sauce Labs Backpack")
    [Arguments]    ${product_name}
    ${add_btn}=    Set Variable    xpath=//div[@class='inventory_item_name' and text()='${product_name}']/ancestor::div[@class='inventory_item']//button[contains(@class,'btn_inventory')]
    Wait And Click    ${add_btn}

Add Product To Cart By Index
    [Documentation]    Adds product to cart by 1-based index (1 = first product)
    [Arguments]    ${index}
    ${locator}=    Set Variable    css:.inventory_item:nth-child(${index}) button.btn_inventory
    Wait And Click    ${locator}

Remove Product From Cart By Index
    [Documentation]    Removes product from cart by 1-based index (only when on products page and item is in cart)
    [Arguments]    ${index}
    ${locator}=    Set Variable    css:.inventory_item:nth-child(${index}) button.btn_secondary
    Wait And Click    ${locator}

Verify Cart Badge Count
    [Documentation]    Asserts cart badge shows expected count
    [Arguments]    ${expected_count}
    Element Should Be Visible    ${CART_BADGE}
    Element Text Should Be    ${CART_BADGE}    ${expected_count}

Verify No Cart Badge Or Zero
    [Documentation]    Asserts cart badge is not visible (0 items) or shows 0
    ${present}=    Run Keyword And Return Status    Element Should Be Visible    ${CART_BADGE}
    Run Keyword If    ${present}    Element Text Should Be    ${CART_BADGE}    0
    Run Keyword Unless    ${present}    Log    Cart badge not visible (0 items)

Open Cart
    [Documentation]    Clicks cart icon to go to cart page
    Wait And Click    ${CART_LINK}
    Wait Until Element Is Visible    ${CART_TITLE}    timeout=${ELEMENT_TIMEOUT}
    Location Should Contain    cart.html
