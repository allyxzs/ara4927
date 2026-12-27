CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4927-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4927 demo
grafico:
	./bin/ara4927 grafico assets/grafico.svg
serve:
	./bin/ara4927 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4927 demo
	./bin/ara4927 grafico /tmp/ara4927-grafico.svg
	diff assets/grafico.svg /tmp/ara4927-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4927-bin
clean:
	rm -f bin/ara4927-bin
