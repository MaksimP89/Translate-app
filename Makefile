.PHONY: install translate_app build package-install

install:
	uv sync --no-dev
dev-install:
	uv sync

run-app:
	uv run translate

build:
	uv build

install-tr_app:
	uv tool install dist/*.whl
unnstall-tr_app:
	uv tool uninstall Translate_app

lint:
	uv run ruff check translate_app

fix:
	uv run ruff check --fix .