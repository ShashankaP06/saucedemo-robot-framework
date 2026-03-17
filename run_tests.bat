@echo off
REM SauceDemo Robot Framework - Test Runner (Windows)
REM Usage: run_tests.bat [tags]  e.g. run_tests.bat smoke   or   run_tests.bat login

set OUTPUT_DIR=reports
set SCREENSHOT_DIR=%OUTPUT_DIR%\screenshots
if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"
if not exist "%SCREENSHOT_DIR%" mkdir "%SCREENSHOT_DIR%"

if "%~1"=="" (
    echo Running all tests...
    robot --outputdir %OUTPUT_DIR% --loglevel INFO --variable BROWSER:chrome tests/
) else (
    echo Running tests with tag: %~1
    robot --outputdir %OUTPUT_DIR% --loglevel INFO --variable BROWSER:chrome --include %~1 tests/
)
echo Reports: %OUTPUT_DIR%\report.html
