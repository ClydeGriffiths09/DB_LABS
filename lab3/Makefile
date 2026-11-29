CONTAINER := pg-lab1
DB_USER := postgres
DB_NAME := postgres
DC_FILE := ../docker-compose.yml

PSQL := docker exec -i $(CONTAINER) psql -X -v ON_ERROR_STOP=1 -U $(DB_USER) -d $(DB_NAME)

FILES := 1.1_ranking.sql 1.2_sequence.sql 1.3_contribution.sql 2.1_operational_view.sql 2.2_analytical_view.sql 2.3_check_option.sql 3_materialized_view.sql 4_refresh.sql control.sql

.PHONY: up run-all psql $(FILES)

up:
	docker compose -f $(DC_FILE) up -d --wait

run-all: up
	@set -e; for f in $(FILES); do echo "=== $$f ==="; $(PSQL) < $$f; done

$(FILES):
	$(PSQL) < $@

psql:
	docker exec -it $(CONTAINER) psql -U $(DB_USER) -d $(DB_NAME)