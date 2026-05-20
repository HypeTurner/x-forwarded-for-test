#!/bin/bash

# =============================================
# Тестовый протокол для DevOps задания
# X-Forwarded-For — цепочка + защита от спуфинга
# =============================================

set -euo pipefail

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== Тестовый протокол X-Forwarded-For ===${NC}\n"

# Функция для выполнения запроса и показа результата
test_url() {
    local url=$1
    local description=$2
    local spoof=${3:-""}

    echo -e "${YELLOW}→ $description${NC}"
    echo "URL: $url"

    if [ -n "$spoof" ]; then
        echo "Спуф: $spoof"
        response=$(curl -s -H "X-Forwarded-For: $spoof" "$url")
    else
        response=$(curl -s "$url")
    fi

    echo "Ответ: $response"

    # Простая проверка
    if echo "$response" | grep -q "1.2.3.4"; then
        echo -e "${RED}✗ Спуфинг прошёл!${NC}"
    else
        echo -e "${GREEN}✓ Защита от спуфинга работает${NC}"
    fi
    echo "----------------------------------------"
}

echo -e "${YELLOW}Запуск тестов...${NC}\n"

# 1. Тесты без спуфинга
test_url "http://localhost:8081/" "Прямой запрос на nginx1"
test_url "http://localhost:8082/" "Прямой запрос на nginx2"
test_url "http://localhost:8083/" "Прямой запрос на nginx3"

# 2. Тесты со спуфингом
echo -e "\n${YELLOW}=== Тесты на защиту от спуфинга ===${NC}\n"

test_url "http://localhost:8081/" "nginx1 + спуф" "1.2.3.4"
test_url "http://localhost:8082/" "nginx2 + спуф" "1.2.3.4"
test_url "http://localhost:8083/" "nginx3 + спуф" "1.2.3.4"

# 3. Дополнительный тест со сложным спуфом
echo -e "\n${YELLOW}=== Дополнительный тест (сложный спуф) ===${NC}\n"
curl -s -H "X-Forwarded-For: 1.2.3.4, 5.6.7.8, 9.9.9.9" http://localhost:8083/ | cat
