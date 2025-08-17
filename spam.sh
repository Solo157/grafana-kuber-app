#!/bin/bash

# URL-адреса. 192.168.49.2 - IP миникуба, 30731 - порт сервиса.
URL_A="http://192.168.49.2:30731/user/api/a"
URL_B="http://192.168.49.2:30731/user/api/b"
URL_INGRES_A="http://arch.homework/user/api/a"
URL_INGRES_B="http://arch.homework/user/api/b"

# Бесконечный цикл
while true; do
    # Случайно выбрать 0 или 1
    rand=$((RANDOM % 2))
    if [ "$rand" -eq 0 ]; then
        curl -s -o /dev/null "$URL_A"
        curl -s -o /dev/null "$URL_INGRES_A"
        echo "Обратился к $URL_A и $URL_INGRES_A"
    else
        curl -s -o /dev/null "$URL_B"
        curl -s -o /dev/null "$URL_INGRES_B"
        echo "Обратился к $URL_B и $URL_INGRES_B"
    fi
    # Можно добавить небольшую задержку для снижения нагрузки
    sleep 0.1
done