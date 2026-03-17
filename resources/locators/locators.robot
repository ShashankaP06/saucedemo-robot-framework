*** Variables ***
# =============================================================================
# SauceDemo - Locators (Page Object Model)
# Clean, maintainable locator strategy - IDs/CSS preferred for stability
# =============================================================================

# ----- Login Page -----
${LOGIN_USERNAME_INPUT}       id:user-name
${LOGIN_PASSWORD_INPUT}       id:password
${LOGIN_BUTTON}               id:login-button
${LOGIN_ERROR_MESSAGE}        css:[data-test="error"]
${LOGIN_ERROR_CONTAINER}      css:.error-message-container

# ----- Products / Inventory Page -----
${PRODUCTS_TITLE}             css:.title
${PRODUCT_LIST}               css:.inventory_list
${PRODUCT_ITEM}               css:.inventory_item
${PRODUCT_ITEM_NAME}          css:.inventory_item_name
${PRODUCT_ITEM_PRICE}         css:.inventory_item_price
${ADD_TO_CART_BUTTON}         css:button.btn_inventory
${REMOVE_FROM_CART_BUTTON}    css:button.btn_inventory.btn_secondary
${CART_BADGE}                 css:.shopping_cart_badge
${CART_LINK}                  css:.shopping_cart_link
${SORT_DROPDOWN}              css:.product_sort_container

# Add to cart by product name (use string replacement: add-to-cart-{product-id})
${ADD_TO_CART_BY_ID}          id:add-to-cart-{product_id}
${REMOVE_FROM_CART_BY_ID}     id:remove-{product_id}

# ----- Menu (sidebar) -----
${MENU_BUTTON}                id:react-burger-menu-btn
${MENU_LOGOUT_LINK}           id:logout_sidebar_link
${MENU_CLOSE_BUTTON}          id:react-burger-cross-btn

# ----- Cart Page -----
${CART_TITLE}                 css:.title
${CART_ITEM}                  css:.cart_item
${CART_ITEM_NAME}             css:.inventory_item_name
${CART_CHECKOUT_BUTTON}       id:checkout
${CART_CONTINUE_SHOPPING}     id:continue-shopping

# ----- Checkout Step One (Information) -----
${CHECKOUT_FIRST_NAME}        id:first-name
${CHECKOUT_LAST_NAME}         id:last-name
${CHECKOUT_POSTAL_CODE}       id:postal-code
${CHECKOUT_CONTINUE_BUTTON}   id:continue
${CHECKOUT_ERROR}             css:[data-test="error"]

# ----- Checkout Step Two (Overview) -----
${CHECKOUT_SUMMARY}           css:.summary_info
${CHECKOUT_FINISH_BUTTON}     id:finish
${CHECKOUT_CANCEL_BUTTON}     id:cancel

# ----- Checkout Complete -----
${COMPLETE_HEADER}            css:.complete-header
${COMPLETE_TEXT}              css:.complete-text
${BACK_HOME_BUTTON}           id:back-to-products
