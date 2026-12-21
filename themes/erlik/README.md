# erlik

A lo-fi nocturnal Hugo zine theme inspired by hand-crafted personal web pages: zero JavaScript, zero external webfonts, a centered dithered cover threshold at `/`, a `590px`-aligned reading room inside, XSLT-styled RSS, and social preview cards.

## Image sizes

The inner reading column is `--content-w: 598px` (`590px` image + `4px` frame on each side) so `590px`-wide banners render at crisp `1:1` pixel alignment (`image-rendering: pixelated`):

- **Section banner**: `590×160` (`static/images/banner.png`)
- **Cover image**: `520×320` or up to `590px` wide (`static/images/cover.png`)

Generate a matching 1-bit Bayer 4×4 ordered-dithered PNG from any photo:

```sh
make banner IMG=photo.jpg
make cover IMG=photo.jpg
# or directly:
python3 themes/erlik/tools/dither.py photo.jpg static/images/banner.png 590x160
```

## Configuration

Add the theme and recommended markup settings to your site's `hugo.toml`:

```toml
theme = 'erlik'

[markup.goldmark.parser]
  wrapStandAloneImageWithinParagraph = false

[markup.highlight]
  noClasses = false
```

Optional `[params]` and `[menus.main]` in `hugo.toml`:

```toml
[params]
  description = 'Quiet notes on software, unix tools, and writing things small enough to hold in your head.'
  author = 'Your Name'
  colorScheme = 'dark'          # 'dark' (default), 'light', or 'auto'
  coverHome = true              # false renders the post list directly at /
  coverImage = '/images/cover.png'
  coverCaption = 'small tools, quiet notes, plain files....'
  bannerImage = '/images/banner.png'
  monochromeImages = true       # tones regular post photos to match the zine
  showDescriptions = true
  toc = false                   # renders collapsible contents; can also set per page
  footerNote = '0 bytes js'
  mainSections = ['posts']
  feedSections = ['posts', 'notes']

[menus]
  [[menus.main]]
    name = 'posts'
    pageRef = '/posts'
    url = '/posts/'
    weight = 10
  [[menus.main]]
    name = 'notes'
    pageRef = '/notes'
    url = '/notes/'
    weight = 20
  [[menus.main]]
    name = 'tags'
    pageRef = '/tags'
    url = '/tags/'
    weight = 30
  [[menus.main]]
    name = 'now'
    pageRef = '/now'
    url = '/now/'
    weight = 40
  [[menus.main]]
    name = 'links'
    pageRef = '/links'
    url = '/links/'
    weight = 50
  [[menus.main]]
    name = 'about'
    pageRef = '/about'
    url = '/about/'
    weight = 60
```

## Writing & Features

- **Posts & Notes**: `make post NAME=my-post` creates `content/posts/my-post.md`; `make note NAME=my-note` creates `content/notes/my-note.md` (rendered inline as a micro-log stream on `/notes/`).
- **Code blocks**: Supports optional filename titles, line numbers, and highlighted lines:
  ````markdown
  ```c {title="hello.c" linenos=true hl_lines=[3]}
  #include <stdio.h>
  int main(void) {
      printf("hello\n");
  }
  ```
  ````
- **Social cards**: Set `image = 'photo.jpg'` (or `banner = '/images/banner.png'`) in page front matter to override `coverImage` in `og:image` / `twitter:image`.
- **Styled RSS**: `/index.xml` is paired with `/rss.xsl` so browsers render the feed in the same moss-and-bone theme.
- **88×31 web buttons**: Wrap badges inside `<div class="button-wall">...</div>` on `/links/` or any page.
- **CSS overrides**: Edit `themes/erlik/assets/css/config.css` (`config.h` style) or add `assets/css/custom.css` in your site root.
