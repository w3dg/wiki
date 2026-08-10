help:
	@echo build: Build the book
	@echo watch: Serve the book locally
	@echo staticserve: Build the book locally and then serves it via a static file server
	@echo clean: Clean the build folder
	@echo push-and-deploy: Pushes to git remote and builds on gh workflows

build:
	mdbook build

watch:
	mdbook serve --open

staticserve: build
	python3 -m http.server -d ./public

clean:
	rm -rf public

push-and-deploy: clean
	git switch main # ensure on main branch
	git push origin main
	# wait for actions to complete and publish to gh-pages branch

lint: clean
	# vale sync
	fd --full-path './src' -e md  | xargs vale
