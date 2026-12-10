kind: autotools

sources:
  - kind: tar
    url: ffmpeg:ffmpeg-9.0.2.tar.xz

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/diffutils.bst
  - pkgs/cmake.bst

depends:
  - pkgs/alsa-lib.bst
  - pkgs/harfbuzz.bst
  - pkgs/opus.bst
  - pkgs/libva.bst
  - pkgs/libdrm.bst
  - pkgs/openssl3.bst

config:
  configure-commands:
    - |
      ./configure %{conf-local} %{conf-global}

variables:
  conf-local: >-
    --enable-gpl
    --enable-version3
    --disable-debug
    --enable-libfreetype
    --enable-libdrm
    --enable-openssl
    --disable-x86asm
    --enable-shared
    --disable-static
    --prefix=%{prefix}

  build-dir: .
