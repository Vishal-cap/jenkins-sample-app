#!/bin/bash

set -e

echo "Starting application tests..."

test -f index.html

grep -q "<h1>" index.html
grep -q "Jenkins Pipeline Deployment Successful" index.html

echo "All application tests passed."
