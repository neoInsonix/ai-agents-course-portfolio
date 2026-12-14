#!/bin/bash
# Usage: ./run-tests.sh <WEBHOOK_TEST_URL>   (click "Execute workflow" in n8n before EACH call when using the Test URL)
URL="$1"
for t in test-01 test-02 test-03 test-04 test-05; do
  echo "== $t =="; curl -s -X POST "$URL" -H "Content-Type: application/json" -d @"$(dirname "$0")/$t.json"; echo; read -p "Press Enter for next test (re-arm the webhook in n8n first)..."
done
