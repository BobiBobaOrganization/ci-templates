#!/bin/bash

# Color Variables
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m' # No Color

# Функция для вывода зелёных сообщений (Info)
info_msg() {
    local message=$1
    echo -e "${GREEN}> $message ${NC}"
}

# Функция для вывода жёлтых сообщений (Warning)
warning_msg() {
    local message=$1
    echo -e "${YELLOW}> $message ${NC}"
}

# Функция для вывода красных сообщений (Error)
error_msg() {
    local message=$1
    echo -e "${RED}> $message ${NC}"
}
