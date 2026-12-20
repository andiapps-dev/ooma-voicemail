#!/bin/bash
set -e

# vet, build and test with the coverage gate CI enforces. Only the HTML
# parsing helpers are tested so far, so the floor is low: raise it as tests
# are added.

MIN_COVERAGE="${MIN_COVERAGE:-11}"

go vet ./...
go build -o /dev/null ./...

go test -coverprofile=coverage.out ./...
go tool cover -html=coverage.out -o coverage.html

TOTAL=$(go tool cover -func=coverage.out | tail -1 | awk '{print $3}' | tr -d '%')
echo "Total coverage: ${TOTAL}%"

awk -v total="$TOTAL" -v min="$MIN_COVERAGE" 'BEGIN { exit (total + 0 >= min + 0) ? 0 : 1 }' || {
	echo "Coverage ${TOTAL}% is below the ${MIN_COVERAGE}% target" >&2
	exit 1
}
