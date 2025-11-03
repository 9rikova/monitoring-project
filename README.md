# README

**Просто учебный проект для изучения метрик**

Есть заказы (Orders), платежи (Payments) и юзеры

Заказ можно создать, отменить, подтвердить и вернуть

Юзеры создаются фоново в крон джобе, для заказов надо дёргать ручки

После создания заказ переходит в следующий статус через джобу
Платежи тоже меняют статусы через джобы

В папке grafana_dashboards лежит дашборд для проекта 

Запуск проекта
```bash
docker compose up
```

Установка k6
```bash
brew install k6
```

Запуск нагрузочных тестов
```bash
k6 run load_tests/cancel_orders_scenario.js
k6 run load_tests/complete_orders_scenario.js
k6 run load_tests/refund_orders_scenario.js
```
