#!/usr/bin/env bash
# SauceDemo Robot Framework - Test Runner (Linux/Mac)
# Usage: ./run_tests.sh [tags]  e.g. ./run_tests.sh smoke   or   ./run_tests.sh login

OUTPUT_DIR=reports
SCREENSHOT_DIR=$OUTPUT_DIR/screenshots
mkdir -p "$OUTPUT_DIR" "$SCREENSHOT_DIR"

if [ -z "$1" ]; then
  echo "Running all tests..."
  robot --outputdir "$OUTPUT_DIR" --loglevel INFO --variable BROWSER:chrome tests/
else
  echo "Running tests with tag: $1"
  robot --outputdir "$OUTPUT_DIR" --loglevel INFO --variable BROWSER:chrome --include "$1" tests/
fi
echo "Reports: $OUTPUT_DIR/report.html"
