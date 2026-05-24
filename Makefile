VERSION=10.5.5
SHA256=c4b675bad8668cb86a99e96b6e343a8bce3c6382f54c266875333aaca209b1f9
NAME=ghcr.io/uenob/wstunnel:$(VERSION)
DOCKER=docker

wstunnel-$(VERSION).tar: Dockerfile v$(VERSION).tar.gz
	$(DOCKER) buildx build --build-arg VERSION=$(VERSION) --platform linux/amd64 -t $(NAME) .
	$(DOCKER) save -o $@ $(NAME)

v$(VERSION).tar.gz:
	curl -L -O https://github.com/erebe/wstunnel/archive/refs/tags/v$(VERSION).tar.gz
	test "$$(shasum -a256 $@)" = '$(SHA256)  $@'
