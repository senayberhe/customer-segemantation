# Shortcuts for the common tasks. Requires uv (https://docs.astral.sh/uv/).
.PHONY: help install run test figures notebooks clean

help:  ## Show this list
	@grep -E '^[a-z]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-10s %s\n", $$1, $$2}'

install:  ## Install the package, tests and chart dependencies into .venv
	uv sync

run:  ## Run all three pipelines and save models to models/ (~2 min)
	uv run python main.py

test:  ## Run the test suite
	uv run pytest

figures:  ## Regenerate the charts in docs/images/
	uv run python -m scripts.make_evaluation_figures

notebooks:  ## Open the analysis notebooks in JupyterLab
	uv run --group notebooks jupyter lab notebooks/

clean:  ## Delete caches and build leftovers
	find . -name __pycache__ -type d -prune -not -path './.venv/*' -exec rm -rf {} +
	rm -rf .pytest_cache .mypy_cache pytest-cache-files-* .ipynb_checkpoints
	find . -name .DS_Store -not -path './.venv/*' -delete
