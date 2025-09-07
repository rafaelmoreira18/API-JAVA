#!/bin/bash

# Script para baixar e configurar PostgreSQL portable
POSTGRES_VERSION="15.4"
POSTGRES_DIR="$HOME/postgres"

if [ ! -d "$POSTGRES_DIR" ]; then
    echo "Baixando PostgreSQL $POSTGRES_VERSION..."
    mkdir -p "$POSTGRES_DIR"
    cd "$POSTGRES_DIR"
    
    # Baixar PostgreSQL portable para Windows
    curl -L -o postgresql.zip "https://get.enterprisedb.com/postgresql/postgresql-$POSTGRES_VERSION-1-windows-x64-binaries.zip"
    unzip -q postgresql.zip
    mv pgsql/* .
    rmdir pgsql
    rm postgresql.zip
    
    # Inicializar banco
    echo "Inicializando banco de dados..."
    ./bin/initdb.exe -D ./data -U postgres --auth-local=trust --auth-host=md5
    
    echo "PostgreSQL instalado em: $POSTGRES_DIR"
    echo "Para iniciar: $POSTGRES_DIR/bin/pg_ctl.exe -D $POSTGRES_DIR/data start"
fi