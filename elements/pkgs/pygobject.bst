kind: meson

sources:
  - kind: git_repo
    url: gnome-git:GNOME/pygobject
    track: "*.*"
  - kind: git_repo
    url: github:python/pythoncapi-compat
    track: main
    directory: pythoncapi-compat
  - kind: git_repo
    url: gnome-git:GNOME/gobject-introspection-tests
    track: main
    directory: gobject-introspection-tests

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst
  - pkgs/pycairo.bst
  - pkgs/gobject-introspection.bst

environment:
  MESON_PACKAGE_CACHE_DIR: "%{build-root}"
