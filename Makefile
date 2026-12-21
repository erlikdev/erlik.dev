.PHONY: help dev serve build post note cover banner clean

help:
	@echo "targets:"
	@echo "  make dev               run hugo server with drafts (-D)"
	@echo "  make serve             run hugo server (published only)"
	@echo "  make build             production build (--cleanDestinationDir --minify)"
	@echo "  make post NAME=slug    create content/posts/<slug>.md"
	@echo "  make note NAME=slug    create content/notes/<slug>.md"
	@echo "  make cover IMG=path    dither image -> static/images/cover.png (520x320)"
	@echo "  make banner IMG=path   dither image -> static/images/banner.png (590x160)"
	@echo "  make clean             remove public/ and resources/"

dev:
	hugo server -D

serve:
	hugo server

build:
	hugo --cleanDestinationDir --minify

post:
	@test -n "$(NAME)" || (echo "usage: make post NAME=my-post" && exit 1)
	hugo new posts/$(NAME).md

note:
	@test -n "$(NAME)" || (echo "usage: make note NAME=my-note" && exit 1)
	hugo new notes/$(NAME).md

cover:
	@test -n "$(IMG)" || (echo "usage: make cover IMG=photo.jpg" && exit 1)
	python3 themes/erlik/tools/dither.py "$(IMG)" static/images/cover.png 520x320

banner:
	@test -n "$(IMG)" || (echo "usage: make banner IMG=photo.jpg" && exit 1)
	python3 themes/erlik/tools/dither.py "$(IMG)" static/images/banner.png 590x160

clean:
	rm -rf public resources
