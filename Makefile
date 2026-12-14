PKG := white

build:
	lake build $(PKG)
	cp -v $(PWD)/.lake/build/bin/$(PKG) $(PKG)

check: build
	printf "    oh man\n" | ./$(PKG)

clean:
	rm -rf .lake


.PHONY: db
db: ; @cat -- README.md
