# Makefile: clean up node_modules and lib directories recursively

.PHONY: clean
clean:
	@echo "Searching for node_modules and lib directories..."
	@find . -type d \( -name "node_modules" -o -name "lib" \) -prune -print -exec rm -rf {} +
	@echo "Done."
