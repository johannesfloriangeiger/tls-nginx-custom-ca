#!/bin/zsh

function scenario() {
  SCENARIO=$1
  EXPECTED_STATUS_CODE=$2
  CA_CERTIFICATE=$3
  HOST=$4

  if [ "$EXPECTED_STATUS_CODE" = 200 ]; then
    EXPECTED_OUTCOME="succeed";
  elif [ "$EXPECTED_STATUS_CODE" = 000 ]; then
    EXPECTED_OUTCOME="fail";
  fi

  if [ "$CA_CERTIFICATE" = "" ]; then
    RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" "$HOST")
  else
    RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" --cacert "$CA_CERTIFICATE" "$HOST")
  fi

  if [ "$RESPONSE" -ne "$EXPECTED_STATUS_CODE" ]; then
    echo "$SCENARIO expected to $EXPECTED_OUTCOME" 1>&2;
    exit 1;
  else
    echo "$SCENARIO ${EXPECTED_OUTCOME}ed as expected";
  fi;
}

NO_CA=""
ROOT_CA="./certificates/root-ca.pem"
INTERMEDIATE_CA="./certificates/intermediate-ca.pem"
INTERMEDIATE_CA_ROOT_CA="./certificates/intermediate-ca-root-ca.pem"
LOCALHOST="./certificates/localhost.pem"
LOCALHOST_INTERMEDIATE_CA="./certificates/localhost-intermediate-ca.pem"
LOCALHOST_INTERMEDIATE_CA_ROOT_CA="./certificates/localhost-intermediate-ca-root-ca.pem"

N1_URL="https://localhost:8443"
scenario "N1/C1" 000 "$NO_CA" "$N1_URL"
scenario "N1/C2" 000 "$ROOT_CA" "$N1_URL"
scenario "N1/C3" 200 "$INTERMEDIATE_CA" "$N1_URL"
scenario "N1/C4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N1_URL"
scenario "N1/C5" 200 "$LOCALHOST" "$N1_URL"
scenario "N1/C6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N1_URL"
scenario "N1/C7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N1_URL"

N2_URL="https://localhost:8444"
scenario "N2/C1" 000 "$NO_CA" "$N2_URL"
scenario "N2/C2" 200 "$ROOT_CA" "$N2_URL"
scenario "N2/C3" 200 "$INTERMEDIATE_CA" "$N2_URL"
scenario "N2/C4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N2_URL"
scenario "N2/C5" 200 "$LOCALHOST" "$N2_URL"
scenario "N2/C6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N2_URL"
scenario "N2/C7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N2_URL"

N3_URL="https://localhost:8445"
scenario "N3/C1" 000 "$NO_CA" "$N3_URL"
scenario "N3/C2" 200 "$ROOT_CA" "$N3_URL"
scenario "N3/C3" 200 "$INTERMEDIATE_CA" "$N3_URL"
scenario "N3/C4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N3_URL"
scenario "N3/C5" 200 "$LOCALHOST" "$N3_URL"
scenario "N3/C6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N3_URL"
scenario "N3/C7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N3_URL"