# X-Forwarded-For Test: Защита от спуфинга в nginx

Тестовый стенд для демонстрации защиты от подделки заголовка `X-Forwarded-For` в цепочке nginx.

## Архитектура

Пользователь → nginx3 (8083) → nginx2 (8082) → nginx1 (8081) → app (5000)

## Использованные технологии

- Docker + Docker Compose
- Nginx (alpine)
- Python + Flask
- geo + map модули Nginx

## Быстрый старт


# Клонировать репозиторий
```bash
git clone https://github.com/Hype_Turner/x-forwarded-for-test.git
cd x-forwarded-for-test
```

# Запуск
```bash
docker-compose up -d --build
```

# Тестирование
```bash
chmod +x test_protocol.sh
./test_protocol.sh
```

## Ручное тестирование

# Прямой запрос
```bash
curl http://localhost:8081/
```

# Со спуфингом
```bash
curl -H "X-Forwarded-For: 1.2.3.4" http://localhost:8083/
```

## Как работает решение

- В каждом nginx используется `geo` + `map` для определения доверенных прокси.
- Доверенные IP - контейнеры внутри Docker-сети.
- При запросе от пользователя (недоверенный IP) - заголовок сбрасывается.
- При запросе от другого nginx - IP добавляется в цепочку.

## Структура

```text
x-forwarded-for-test/
├── docker-compose.yml
├── app.py
├── test_protocol.sh
├── nginx1/nginx.conf
├── nginx2/nginx.conf
└── nginx3/nginx.conf
```
