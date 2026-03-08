#!/usr/bin/env sh

JOB=${1:-hello}
MSG=${2:-Hello World}
DATE=$(date +%s)000000000

if curl -sSf \
    -X POST "http://localhost:3100/loki/api/v1/push" \
    -H "Content-Type: application/json" \
    -d '{
  "streams": [
    {
      "stream": {
        "job": "'"$JOB"'"
      },
      "values": [
        [
          "'"$DATE"'",
          "'"$MSG"'"
        ]
      ]
    }
  ]
}'; then
    echo "Log is sent job=$JOB date=$DATE msg=$MSG"
else
    echo "Error :("
fi
