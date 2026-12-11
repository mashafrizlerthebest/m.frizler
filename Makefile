db:
	docker compose up -d
	until docker compose exec -T db pg_isready -U postgres; do sleep 1; done
	docker compose exec -T db psql -U postgres -v ON_ERROR_STOP=1 -f /db/schema.sql
	docker compose exec -T db psql -U postgres -v ON_ERROR_STOP=1 -f /db/seed.sql

dump:
	docker compose exec -T db pg_dump --no-owner --no-privileges --clean --if-exists --create -U postgres m.frizler > m.frizler.sql

check:
	psql -v ON_ERROR_STOP=1 -f m.frizler.sql postgres