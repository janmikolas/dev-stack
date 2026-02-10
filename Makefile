COMPOSE=docker compose --env-file .env -f docker-compose.yml
INFRA=traefik postgres redis rabbitmq elasticsearch clickhouse mailhog adminer pgadmin
APPS=ehh-nginx webdo-nginx takeres-nginx takeres-public takeres-client takeres-admin webgenerator-nginx csgoskins-nginx pdf2doc-nginx crypto-nginx
INFRA_CORE=traefik postgres
INFRA_TAKERES=redis rabbitmq elasticsearch clickhouse
TOOLS=adminer pgadmin mailhog
EHH=ehh-nginx
WEBDO=webdo-nginx
TAKERES=takeres-nginx takeres-public takeres-client takeres-admin
WEBGEN=webgenerator-nginx
CSGOSKINS=csgoskins-nginx
PDF2DOC=pdf2doc-nginx
CRYPTO=crypto-nginx

.PHONY: dev dev-down dev-restart dev-logs dev-status infra apps dev-ehh dev-webdo dev-takeres dev-takeres-stop-extras dev-webgenerator dev-csgoskins dev-pdf2doc dev-crypto dev-tools dev-up dev-stop rebuild-php shell-webdo shell-takeres shell-webgenerator certs

dev: infra apps

infra:
	$(COMPOSE) up -d $(INFRA)

apps:
	$(COMPOSE) up -d $(APPS)

dev-ehh:
	$(COMPOSE) up -d $(INFRA_CORE) $(EHH)

dev-webdo:
	$(COMPOSE) up -d $(INFRA_CORE) $(WEBDO)

dev-takeres:
	$(COMPOSE) up -d $(INFRA_CORE) $(INFRA_TAKERES) $(TAKERES)

dev-takeres-stop-extras:
	$(COMPOSE) stop elasticsearch redis clickhouse

dev-webgenerator:
	$(COMPOSE) up -d $(INFRA_CORE) $(WEBGEN)

dev-csgoskins:
	$(COMPOSE) up -d $(INFRA_CORE) $(CSGOSKINS)

dev-pdf2doc:
	$(COMPOSE) up -d $(INFRA_CORE) $(PDF2DOC)

dev-crypto:
	$(COMPOSE) up -d $(INFRA_CORE) $(CRYPTO)

dev-tools:
	$(COMPOSE) up -d traefik $(TOOLS)

dev-up:
	@if [ -z "$$S" ]; then echo "Pouzij: make dev-up S=<service>"; exit 1; fi
	$(COMPOSE) up -d $$S

dev-stop:
	@if [ -z "$$S" ]; then echo "Pouzij: make dev-stop S=<service>"; exit 1; fi
	$(COMPOSE) stop $$S

dev-down:
	$(COMPOSE) down

dev-restart:
	$(COMPOSE) restart $(INFRA) $(APPS)

dev-logs:
	@if [ -z "$$S" ]; then echo "Pouzij: make dev-logs S=<service>"; exit 1; fi
	$(COMPOSE) logs -f $$S

dev-status:
	$(COMPOSE) ps

certs:
	./scripts/gen-certs.sh

rebuild-php:
	$(COMPOSE) build ehh-php takeres-php webgenerator-php csgoskins-php pdf2doc-php crypto-php

shell-webdo:
	$(COMPOSE) exec ehh-php bash

shell-takeres:
	$(COMPOSE) exec takeres-php bash

shell-webgenerator:
	$(COMPOSE) exec webgenerator-php bash

shell-csgoskins:
	$(COMPOSE) exec csgoskins-php bash

shell-pdf2doc:
	$(COMPOSE) exec pdf2doc-php bash

shell-crypto:
	$(COMPOSE) exec crypto-php bash
