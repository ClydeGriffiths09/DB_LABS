CONTAINER := pg-lab1
DB_USER := postgres
DB_NAME := postgres
DC_FILE := ../docker-compose.yml

.PHONY: up down psql run-all run-1.1 run-1.2 run-2.1 run-2.2 run-3.1 run-3.2 run-3.3 run-3.4 run-4.1 reset-lab2

# Поднять контейнеры
up:
	docker compose -f $(DC_FILE) up -d

# Остановить контейнеры
down:
	docker compose -f $(DC_FILE) down

# Интерактивная консоль psql
psql:
	docker exec -it $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME)

# запустить всё по порядку
run-all: up run-1.1 run-1.2 run-2.1 run-2.2 run-3.1 run-3.2 run-3.3 run-3.4 run-4.1

# Индивидуальные запуски для отладки
run-1.1:
	@echo "▶ 1.1 Подготовка данных..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 1.1_data_preparation.sql

run-1.2:
	@echo "▶ 1.2 DML операции..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 1.2_dml_operations.sql

run-2.1:
	@echo "▶ 2.1 Многотабличные запросы (JOIN)..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 2.1_multi_table_joins.sql

run-2.2:
	@echo "▶ 2.2 Агрегация и группировка..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 2.2_aggregation_grouping.sql

run-3.1:
	@echo "▶ 3.1 Подзапрос: сравнение со средним..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 3.1_subquery_compare_avg.sql

run-3.2:
	@echo "▶ 3.2 Подзапрос: EXISTS..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 3.2_subquery_exists.sql

run-3.3:
	@echo "▶ 3.3 Подзапрос: NOT EXISTS..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 3.3_subquery_not_exists.sql

run-3.4:
	@echo "▶ 3.4 Коррелированный подзапрос..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 3.4_correlated_subquery.sql

run-4.1:
	@echo "▶ 4.1 Комплексный CTE отчет..."
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < 4.1_complex_cte_report.sql

reset-lab2: down
	docker volume rm db_labs_pg_data || true
	docker compose -f $(DC_FILE) up -d
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < ../lab1/schema.sql
	docker exec -i $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME) < ../lab1/data.sql