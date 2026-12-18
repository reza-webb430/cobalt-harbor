#!/usr/bin/env bash
set -euo pipefail
export TZ=UTC LC_ALL=C

tool=${BASH_SOURCE[0]%/*}/../tool.sh
usage=$'Usage: bash tool.sh NAME [NAME ...]\nCheck that each environment variable is nonempty.'

assert_run() {
  local expected_status=$1 expected_output=$2
  local output status
  shift 2

  if output=$(
    unset COBALT_TEST_ABSENT
    export COBALT_TEST_EMPTY=''
    export COBALT_TEST_PRESENT='configured'
    set -- "$@"
    source "$tool"
  2>&1); then
    status=0
  else
    status=$?
  fi

  if [[ $status != "$expected_status" || $output != "$expected_output" ]]; then
    printf 'FAIL: arguments:' >&2
    printf ' %q' "$@" >&2
    printf '\nExpected status %s and output %q\nGot status %s and output %q\n' \
      "$expected_status" "$expected_output" "$status" "$output" >&2
    exit 1
  fi
}

assert_run 0 "$usage" --help
assert_run 0 "$usage" -h
assert_run 2 "$usage"
assert_run 2 'Invalid variable name: -h' -h COBALT_TEST_PRESENT
assert_run 2 'Invalid variable name: --help' COBALT_TEST_PRESENT --help
assert_run 2 'Invalid variable name: BAD-NAME' BAD-NAME
assert_run 0 '' COBALT_TEST_PRESENT
assert_run 1 'Missing or empty: COBALT_TEST_ABSENT' COBALT_TEST_ABSENT
assert_run 1 'Missing or empty: COBALT_TEST_EMPTY' COBALT_TEST_EMPTY
assert_run 1 $'Missing or empty: COBALT_TEST_ABSENT\nMissing or empty: COBALT_TEST_EMPTY' \
  COBALT_TEST_ABSENT COBALT_TEST_PRESENT COBALT_TEST_EMPTY

printf 'All tests passed.\n'
