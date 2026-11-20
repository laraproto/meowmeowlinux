kind: autotools

(@):
  - elements/bootstrap/use.yml

build-depends:
  - bootstrap/stage1/independent.bst
  - bootstrap/linker.bst
  - bootstrap/stage1/pkg-config.bst

sources:
  - kind: git_repo
    url: github:ThomasDickey/ncurses-snapshots.git
    track: "v*"
    exclude:
      - "v*_*_*"

variables:
  conf-local: >-
    --enable-widec
    --disable-root-access
    --disable-root-environ
    --disable-setuid-environ
    --with-cxx-binding
    --with-cxx-shared
    --with-shared
    --without-ada
    --without-normal
    --without-debug
    --enable-pc-files
    --with-pkg-config-libdir=/usr/lib/pkgconfig
