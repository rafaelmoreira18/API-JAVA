#!/bin/bash
# Script para rodar em modo desenvolvimento (H2)
export PATH=~/maven/apache-maven-3.9.4/bin:$PATH
mvn spring-boot:run -Dspring-boot.run.profiles=dev