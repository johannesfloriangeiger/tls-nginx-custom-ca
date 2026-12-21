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
    RESPONSE=$(./rust/reqwest/target/debug/rust-reqwest "$HOST")
  else
    RESPONSE=$(./rust/reqwest/target/debug/rust-reqwest "$HOST" "$CA_CERTIFICATE")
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
scenario "N1/R1" 000 "$NO_CA" "$N1_URL"
scenario "N1/R2" 000 "$ROOT_CA" "$N1_URL"
scenario "N1/R3" 200 "$INTERMEDIATE_CA" "$N1_URL"
scenario "N1/R4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N1_URL"
scenario "N1/R5" 000 "$LOCALHOST" "$N1_URL"
scenario "N1/R6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N1_URL"
scenario "N1/R7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N1_URL"

N2_URL="https://localhost:8444"
scenario "N2/R1" 000 "$NO_CA" "$N2_URL"
scenario "N2/R2" 200 "$ROOT_CA" "$N2_URL"
scenario "N2/R3" 200 "$INTERMEDIATE_CA" "$N2_URL"
scenario "N2/R4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N2_URL"
scenario "N2/R5" 000 "$LOCALHOST" "$N2_URL"
scenario "N2/R6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N2_URL"
scenario "N2/R7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N2_URL"

N3_URL="https://localhost:8445"
scenario "N3/R1" 000 "$NO_CA" "$N3_URL"
scenario "N3/R2" 200 "$ROOT_CA" "$N3_URL"
scenario "N3/R3" 200 "$INTERMEDIATE_CA" "$N3_URL"
scenario "N3/R4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N3_URL"
scenario "N3/R5" 000 "$LOCALHOST" "$N3_URL"
scenario "N3/R6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N3_URL"
scenario "N3/R7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N3_URL"