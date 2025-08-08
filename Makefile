build:
	mdbook build

watch:
	mdbook serve --open

staticserve: build
	python3 -m http.server -d ./public

clean:
	rm -rf public

wrangler-local: build
	npx wrangler dev

deploy: build
	npx wrangler deploy
