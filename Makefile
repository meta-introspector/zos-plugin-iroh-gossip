SHELL := /bin/bash

NIX_SHELL := nix shell nixpkgs\#cargo nixpkgs\#pkg-config nixpkgs\#openssl -c

.PHONY: add-deps check build errors

add-deps:
	$(NIX_SHELL) cargo add hex

check:
	$(NIX_SHELL) cargo check 2>&1 | tail -20

build:
	$(NIX_SHELL) cargo build 2>&1 | tail -20

errors:
	$(NIX_SHELL) cargo check 2>&1 | grep '^error' | sort -u
