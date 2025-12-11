#!/usr/bin/env bash
set -euo pipefail

TEST_DIR="${TEST_DIR:-./tests}"

echo "=== run-tests.sh: starting ==="
echo "Working dir: $(pwd)"
echo "TEST_DIR=${TEST_DIR}"

# ensure tests exist
if [ ! -d "${TEST_DIR}" ]; then
  echo "Error: tests directory '${TEST_DIR}' not found"
  exit 2
fi

# (Optional) Run linting or preparatory steps here

# Run the oracle/reference solution (this simulates the "oracle agent")
echo "--- Running oracle solution (solution.sh) ---"
./solution.sh

# Run Python tests (pytest)
echo "--- Running tests with pytest ---"
pytest -q --maxfail=1 "${TEST_DIR}" || {
  echo "=== Tests failed ==="
  exit 1
}

echo "=== run-tests.sh: all tests passed ==="
