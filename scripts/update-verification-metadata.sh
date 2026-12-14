#!/usr/bin/env bash
# Regenerate gradle/verification-metadata.xml after an upstream update.
set -e
cd "$(dirname "$0")/.."
rm -f gradle/verification-metadata.xml
./gradlew --write-verification-metadata sha256 --refresh-dependencies resolvePublicationDependencies
