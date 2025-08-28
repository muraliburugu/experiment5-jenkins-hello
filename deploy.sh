#!/bin/bash
BUILD_NUM=${1:-local}
JAR=$(ls target/*.jar 2>/dev/null || true)
if [ -z "$JAR" ]; then
  echo "No JAR found in target/. Did the build run?"
  exit 1
fi
mkdir -p deploys
cp "$JAR" deploys/experiment5-${BUILD_NUM}.jar
echo "Deployed $JAR to deploys/experiment5-${BUILD_NUM}.jar"