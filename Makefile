.PHONY: prod dev install setup clean

prod:
	ddev exec npm run build

dev:
	ddev exec npm run dev

start:
	ddev start
	ddev exec npm run dev

configure:
	@if [ ! -f .env ]; then \
		if [ -f .env.example.dev ]; then \
			cp .env.example.dev .env; \
			echo ".env file created from .env.example.dev"; \
		else \
			echo "Error: .env.example.dev file not found"; \
			exit 1; \
		fi \
	fi
	@bash -c 'set -a; . ./.env; set +a; \
	if [ -z "$$DDEV_PROJECT_NAME" ]; then \
		read -p "DDEV Project Name: " project_name; \
		sed -i '' "s/^DDEV_PROJECT_NAME=.*/DDEV_PROJECT_NAME=\"$$project_name\"/" .env || echo "DDEV_PROJECT_NAME=\"$$project_name\"" >> .env; \
		DDEV_PROJECT_NAME="$$project_name"; \
	fi; \
	if [ -z "$$DDEV_PROJECT_NAME" ]; then \
		echo "Error: DDEV_PROJECT_NAME is missing in .env"; \
		exit 1; \
	fi; \
	if [ -z "$$VITE_PORT" ]; then \
		VITE_PORT=5173; \
	fi; \
	sed -i '' -E "s/^name:.*/name: $$DDEV_PROJECT_NAME/" .ddev/config.yaml; \
	sed -i '' -E "s/^\s*container_port:.*/    container_port: $$VITE_PORT/" .ddev/config.yaml; \
	sed -i '' -E "s/^\s*http_port:.*/    http_port: $$VITE_PORT/" .ddev/config.yaml; \
	sed -i '' -E "s/^\s*https_port:.*/    https_port: $$VITE_PORT/" .ddev/config.yaml; \
	echo "DDEV config synced (name=$$DDEV_PROJECT_NAME, VITE_PORT=$$VITE_PORT)";'

install:
	$(MAKE) configure
	ddev start
	ddev exec npm install
	ddev composer install
	@if [ ! -f .env ]; then \
		if [ -f .env.example.dev ]; then \
			cp .env.example.dev .env; \
			echo ".env file created from .env.example.dev"; \
		else \
			echo "Error: .env.example.dev file not found"; \
			exit 1; \
		fi \
	fi
	ddev exec php craft install
	@if [ -z "$(CRAFT_SITE_NAME)" ]; then \
		read -p "Site Name: " site_name; \
		sed -i '' "s/^CRAFT_SITE_NAME=.*/CRAFT_SITE_NAME=\"$$site_name\"/" .env || echo "CRAFT_SITE_NAME=\"$$site_name\"" >> .env; \
	fi; \
	if [ -z "$(CRAFT_SYSTEM_EMAIL)" ]; then \
		read -p "System Email: " system_email; \
		sed -i '' "s/^CRAFT_SYSTEM_EMAIL=.*/CRAFT_SYSTEM_EMAIL=\"$$system_email\"/" .env || echo "CRAFT_SYSTEM_EMAIL=\"$$system_email\"" >> .env; \
		sed -i '' "s/^CRAFT_TEST_TO_EMAIL_ADDRESS=.*/CRAFT_TEST_TO_EMAIL_ADDRESS=\"$$system_email\"/" .env || echo "CRAFT_TEST_TO_EMAIL_ADDRESS=\"$$system_email\"" >> .env; \
	fi; \
	ddev exec php craft plugin/install vite
	ddev exec php craft plugin/install formie
	ddev exec php craft plugin/install minify
	ddev exec php craft plugin/install ckeditor
	ddev exec php craft plugin/install diffbase
	ddev exec php craft up --interactive=0
	ddev exec php craft update all --backup --migrate
	ddev launch; \
	echo "Install complete 🎉"

setup:
	$(MAKE) configure
	ddev start
	git pull
	ddev exec npm install
	ddev composer install
	ddev exec php craft setup/keys
	ddev exec php craft up --interactive=0
	ddev exec npm run dev

clean:
	rm -rf vendor/
	rm -rf node_modules/
	ddev composer clear-cache
	ddev exec npm cache clean --force
	ddev composer install
	ddev exec npm install

update:
	ddev exec php craft update all

up:
	ddev exec php craft up --interactive=0

tp:
	ddev tableplus

l:
	ddev launch
