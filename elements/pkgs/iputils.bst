kind: meson

sources:
  - kind: git_repo
    url: github:iputils/iputils
    track: 2*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/libxslt.bst
  - pkgs/gettext.bst

depends:
  - groups/minimum.bst
  - pkgs/libcap.bst
  - pkgs/libidn2.bst
