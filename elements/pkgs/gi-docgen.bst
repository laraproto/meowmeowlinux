kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/gi-docgen
    track: "20*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/glib.bst
  - pkgs/pkgconf.bst
  - pkgs/meson.bst

depends:
  - groups/python.bst
  - pkgs/python/jinja2.bst
  - pkgs/python/markdown.bst
  - pkgs/python/markupsafe.bst
  - pkgs/python/typogrify.bst
  - pkgs/python/pygments.bst

variables:
  meson-local: -D development_tests=false
