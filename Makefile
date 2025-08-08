build:
	mdbook build --dest-dir "./public"

watch:
	mdbook serve --open --dest-dir "./public"

staticserve: build
	python3 -m http.server -d ./public

clean:
	rm -rf public

wrangler-local:
	npx wrangler dev

deploy: build
	npx wrangler deploy
