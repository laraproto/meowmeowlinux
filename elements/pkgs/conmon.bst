kind: meson

sources:
  - kind: git_repo
    url: github:containers/conmon
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/glib.bst
  - pkgs/libseccomp.bst

depends:
  - pkgs/crun.bst
