VERSION=11.1.0
SHA256=3471bfb3c6605deb5f9e1cbdab88cca638c2e31f849c03340b02156ca3ae39e2
NAME=ghcr.io/uenob/wstunnel:$(VERSION)
DOCKER=docker

wstunnel-$(VERSION).tar: Dockerfile v$(VERSION).tar.gz
	$(DOCKER) buildx build --build-arg VERSION=$(VERSION) --platform linux/amd64 -t $(NAME) .
	$(DOCKER) save -o $@ $(NAME)

v$(VERSION).tar.gz:
	curl -L -O https://github.com/erebe/wstunnel/archive/refs/tags/v$(VERSION).tar.gz
	test "$$(shasum -a256 $@)" = '$(SHA256)  $@'
