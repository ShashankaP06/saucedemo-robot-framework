*** Variables ***
# =============================================================================
# SauceDemo - Global Variables & Configuration
# =============================================================================

# Base URL - configurable via environment variable ROBOT_BASE_URL
${BASE_URL}                 https://www.saucedemo.com
${BROWSER}                  chrome
${HEADLESS}                 ${FALSE}
${IMPLICIT_WAIT}            10
${PAGE_LOAD_TIMEOUT}        30
${SCREENSHOT_DIR}           ${OUTPUT_DIR}${/}screenshots

# Default credentials (fallback when CSV not used)
${DEFAULT_USERNAME}         standard_user
${DEFAULT_PASSWORD}         secret_sauce

# Timeouts
${ELEMENT_TIMEOUT}          15
${RETRY_COUNT}              2
