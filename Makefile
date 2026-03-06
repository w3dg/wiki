help:
	@echo build: Build the book
	@echo watch: Serve the book locally
	@echo staticserve: Build the book locally and then serves it via a static file server
	@echo clean: Clean the build folder
	@echo preview-deploy: Preview the deploy locally via Vercel dev
	@echo deploy: Deploy to prod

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
