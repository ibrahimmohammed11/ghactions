#!/bin/bash

echo "Running tests..."

# Test the function output
result=$(node -e "const greet = require('./src/app.js'); console.log(greet('world'));")

expected="Hello, world!"

if [ "$result" = "$expected" ]; then
    echo "PASS: greet('world')"
else
    echo "FAIL: Expected '$expected' but got '$result'"
    exit 1
fi

echo "All tests passed!"