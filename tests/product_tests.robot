*** Settings ***
Documentation     Product page tests - list, add to cart, remove from cart
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Setup       Run Keywords    Apply Environment Config    AND    Open Browser To Base Url    AND    Login With Valid User
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}product-fail-${TEST NAME}.png

Default Tags      products    smoke

*** Test Cases ***
Validate Product List Displayed
    [Tags]    products    smoke
    Verify Products Page Loaded
    ${count}=    Get Product Count
    Should Be True    ${count} >= 1    At least one product should be visible

Add Product To Cart
    [Tags]    products    cart
    Verify Products Page Loaded
    Add First Product To Cart
    Verify Cart Badge Count    1
    Open Cart
    Verify Cart Contains Item

Remove Product From Cart
    [Tags]    products    cart
    Add First Product To Cart
    Verify Cart Badge Count    1
    Click Button    css:.inventory_list .inventory_item:nth-child(1) button.btn_secondary
    Element Should Not Be Visible    ${CART_BADGE}
    Open Cart
    ${count}=    Get Element Count    ${CART_ITEM}
    Should Be Equal As Numbers    ${count}    0

Add Multiple Products To Cart
    [Tags]    products    cart
    Add Product To Cart By Index    1
    Add Product To Cart By Index    2
    Verify Cart Badge Count    2
    Open Cart
    Verify Cart Item Count    2
