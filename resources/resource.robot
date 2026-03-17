*** Settings ***
Documentation     Main resource file - imports all keywords and locators for tests
Resource          variables.robot
Resource          locators/locators.robot
Resource          keywords/common_keywords.robot
Resource          keywords/login_keywords.robot
Resource          keywords/products_keywords.robot
Resource          keywords/cart_keywords.robot
Resource          keywords/checkout_keywords.robot
Resource          keywords/logout_keywords.robot
Resource          keywords/data_driven_keywords.robot
