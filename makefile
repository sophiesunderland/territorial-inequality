# CMSE Project Commands
#
# Run:
#     make help
#
# after activating your environment.

PACKAGE = mypackage

help:
	@echo ""
	@echo "Available commands:"
	@echo ""
	@echo "  make init       Create/update environment"
	@echo "  make test       Run tests"
	@echo "  make type       Run MyPy"
	@echo "  make clean      Remove generated files"
	@echo ""

#   conda env create --prefix=./.envs -f environment.yml || \
#	conda env update --prefix=./.envs -f environment.yml --prune
init:
#	conda env create -f environment.yml || \
#	conda env update -n territorial-inequality -f environment.yml --prune

    conda env create --prefix=./.envs -f environment.yml || \
    conda env update --prefix=./.envs -f environment.yml --prune

test:
	pytest -v

type:
	mypy $(PACKAGE)

clean:
	rm -rf docs
	rm -rf .pytest_cache
	rm -rf .mypy_cache
	rm -rf .ruff_cache
	find . -type d -name __pycache__ -exec rm -rf {} +

.PHONY: help init lint format test type docs check check-full clean
