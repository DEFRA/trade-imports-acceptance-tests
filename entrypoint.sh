#!/bin/sh

echo "run_id: $RUN_ID"
rm -rf allure-results allure-report
./node_modules/.bin/mocha --config .mocharc.json
test_exit_code=$?

./node_modules/.bin/allure generate allure-results --single-file --clean
./bin/publish-tests.sh
publish_exit_code=$?

if [ "$publish_exit_code" -ne 0 ]; then
  echo "failed to publish test results"
  exit "$publish_exit_code"
fi

if [ "$test_exit_code" -ne 0 ]; then
  echo "test suite failed"
  exit "$test_exit_code"
fi

echo "test suite passed"
exit 0
