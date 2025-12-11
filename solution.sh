#!/usr/bin/env bash
set -euo pipefail

# This is the "oracle" that accomplishes the task deterministically.
# For the sample: create an 'output/FLAG' file with exact content.
OUTDIR="./output"
mkdir -p "${OUTDIR}"

# deterministic artifact the tests will check
echo "TERMINAL-BENCH-HELLO" > "${OUTDIR}/FLAG"

echo "Oracle: Created ${OUTDIR}/FLAG"
