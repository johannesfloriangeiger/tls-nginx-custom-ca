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
    RESPONSE=$(java -jar ./java/target/java.jar "$HOST")
  else
    RESPONSE=$(java -jar ./java/target/java.jar "$HOST" "$CA_CERTIFICATE")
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
scenario "N1/J1" 000 "$NO_CA" "$N1_URL"
scenario "N1/J2" 000 "$ROOT_CA" "$N1_URL"
scenario "N1/J3" 200 "$INTERMEDIATE_CA" "$N1_URL"
scenario "N1/J4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N1_URL"
scenario "N1/J5" 200 "$LOCALHOST" "$N1_URL"
scenario "N1/J6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N1_URL"
scenario "N1/J7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N1_URL"

N2_URL="https://localhost:8444"
scenario "N2/J1" 000 "$NO_CA" "$N2_URL"
scenario "N2/J2" 200 "$ROOT_CA" "$N2_URL"
scenario "N2/J3" 200 "$INTERMEDIATE_CA" "$N2_URL"
scenario "N2/J4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N2_URL"
scenario "N2/J5" 200 "$LOCALHOST" "$N2_URL"
scenario "N2/J6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N2_URL"
scenario "N2/J7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N2_URL"

N3_URL="https://localhost:8445"
scenario "N3/J1" 000 "$NO_CA" "$N3_URL"
scenario "N3/J2" 200 "$ROOT_CA" "$N3_URL"
scenario "N3/J3" 200 "$INTERMEDIATE_CA" "$N3_URL"
scenario "N3/J4" 200 "$INTERMEDIATE_CA_ROOT_CA" "$N3_URL"
scenario "N3/J5" 200 "$LOCALHOST" "$N3_URL"
scenario "N3/J6" 200 "$LOCALHOST_INTERMEDIATE_CA" "$N3_URL"
scenario "N3/J7" 200 "$LOCALHOST_INTERMEDIATE_CA_ROOT_CA" "$N3_URL"