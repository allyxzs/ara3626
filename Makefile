CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3626-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3626 demo
grafico:
	./bin/ara3626 grafico assets/grafico.svg
serve:
	./bin/ara3626 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3626 demo
	./bin/ara3626 grafico /tmp/ara3626-grafico.svg
	diff assets/grafico.svg /tmp/ara3626-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3626-bin
clean:
	rm -f bin/ara3626-bin
