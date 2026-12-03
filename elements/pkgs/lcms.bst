kind: meson

sources:
  - kind: git_repo
    url: github:mm2/Little-CMS
    track: lcms2.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst

depends:
  - pkgs/libjpeg.bst
