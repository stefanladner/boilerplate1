# Craft CMS Boilerplate

## Requirements

- [Docker](https://www.docker.com)
- [DDEV](https://ddev.com)

## Plugins

- CKEditor
- Craft Matrix Extended
- Feed-Me
- Formie
- Navigation
- Minify
- Vite


## Installation

1. CLick [here](https://github.com/new?owner=digitaldiff&template_name=boilerplate&template_owner=digitaldiff) to create a new repository from this template.
2. Clone the repository to your local machine.
3. Firstly, edit `.ddev/config.yaml` and change the `<PROJECTNAME>` to your project name (must be unique).
4. Run `make install` to install all dependencies.
5. Follow the instructions in the terminal to set up your local environment.
6. Run `make start` to start the local environment.
7. Run `make dev` to start the Vite server.
8. Run `make prod` to build the Vite assets for production.

## deployment
tba

## CLI commands

We've create a few commands to make development easier. All these commands are ran in terminal:

| Command | Description |
| -------- | ------- |
| `make install` | Starts DDEV, Install Craft CMS and dependencies. |
| `make setup` | Use when starting to work on your project especially if your working in a team. |
| `make start` | Starts DDEV and Vite development process. |
| `make dev` | Starts Vite development process. |
| `make prod` | Run on production to start Vite build process - minify, compress etc. |
| `make clean` | Removes composer and node files ready for a clean install. |
| `make update` | Smaller command that runs `ddev exec php craft update all`. |
| `make up` | Runs project config apply and migrations apply. |
| `make pull` | Pulls a database dump from a remote Servd environment into the local database. |
| `make tp` | Launches tableplus |
| `make l` | Launches the site |