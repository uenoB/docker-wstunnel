VERSION=11.0.0
SHA256=d1a009091179863d4d6dbde10f7bcfdcf2ce7b245a3accf27e09fa82752ab3c0
NAME=ghcr.io/uenob/wstunnel:$(VERSION)
DOCKER=docker

wstunnel-$(VERSION).tar: Dockerfile v$(VERSION).tar.gz
	$(DOCKER) buildx build --build-arg VERSION=$(VERSION) --platform linux/amd64 -t $(NAME) .
	$(DOCKER) save -o $@ $(NAME)

v$(VERSION).tar.gz:
	curl -L -O https://github.com/erebe/wstunnel/archive/refs/tags/v$(VERSION).tar.gz
	test "$$(shasum -a256 $@)" = '$(SHA256)  $@'
