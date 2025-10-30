build:
	mdbook build

watch:
	mdbook serve --open

staticserve: build
	python3 -m http.server -d ./public

clean:
	rm -rf public

preview-deploy: build
	vercel dev

deploy: build
	vercel --prod
