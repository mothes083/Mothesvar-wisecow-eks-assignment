#!/bin/bash

# Application Health Checker

URL="$1"

if [ -z "$URL" ]; then
    echo "Usage: $0 <application-url>"
    exit 1
fi

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
    --connect-timeout 5 --max-time 10 "$URL")

echo "===================================="
echo "     APPLICATION HEALTH CHECK"
echo "===================================="

echo "Application URL: $URL"
echo "HTTP Status Code: $HTTP_STATUS"

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    echo "Application Status: UP"
else
    echo "Application Status: DOWN"
fi

echo "===================================="
