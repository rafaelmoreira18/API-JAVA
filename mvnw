#!/bin/bash

# Maven Wrapper Script
MAVEN_VERSION="3.9.4"
MAVEN_HOME="$HOME/.m2/wrapper/dists/apache-maven-$MAVEN_VERSION"

if [ ! -d "$MAVEN_HOME" ]; then
    echo "Downloading Apache Maven $MAVEN_VERSION..."
    mkdir -p "$MAVEN_HOME"
    cd "$MAVEN_HOME"
    curl -s -L -o apache-maven-$MAVEN_VERSION-bin.tar.gz https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/$MAVEN_VERSION/apache-maven-$MAVEN_VERSION-bin.tar.gz
    tar xzf apache-maven-$MAVEN_VERSION-bin.tar.gz --strip-components=1
    rm apache-maven-$MAVEN_VERSION-bin.tar.gz
    cd - > /dev/null
fi

exec "$MAVEN_HOME/bin/mvn" "$@"