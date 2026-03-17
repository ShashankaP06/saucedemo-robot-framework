*** Settings ***
Documentation     Cart page tests - verify items, proceed to checkout
Resource          ../resources/resource.robot
Suite Setup       Apply Environment Config
Suite Teardown    Close Browser Session
Test Setup       Run Keywords    Apply Environment Config    AND    Open Browser To Base Url    AND    Login With Valid User
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot    ${OUTPUT_DIR}${/}screenshots${/}cart-fail-${TEST NAME}.png

Default Tags      cart    smoke

*** Test Cases ***
Verify Items In Cart
    [Tags]    cart    smoke
    Add First Product To Cart
    ${product_name}=    Get First Product Name
    Open Cart
    Verify Cart Page Loaded
    Verify Cart Contains Item    ${product_name}

Verify Cart Item Count
    [Tags]    cart
    Add Product To Cart By Index    1
    Add Product To Cart By Index    2
    Open Cart
    Verify Cart Item Count    2
    @{names}=    Get Cart Item Names
    Length Should Be    ${names}    2

Proceed To Checkout From Cart
    [Tags]    cart    checkout
    Add First Product To Cart
    Open Cart
    Proceed To Checkout
    Element Should Be Visible    ${CHECKOUT_FIRST_NAME}
    Location Should Contain    checkout-step-one
