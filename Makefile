CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4534-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4534 demo
grafico:
	./bin/ara4534 grafico assets/grafico.svg
serve:
	./bin/ara4534 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4534 demo
	./bin/ara4534 grafico /tmp/ara4534-grafico.svg
	diff assets/grafico.svg /tmp/ara4534-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4534-bin
clean:
	rm -f bin/ara4534-bin
