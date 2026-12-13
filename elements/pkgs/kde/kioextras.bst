kind: cmake

sources:
  - kind: git_repo
    url: kde:network/kio-extras
    track: v*.*.*
    exclude:
      - "*90"
      - "*80"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/kde/kio.bst
  - pkgs/kde/syntax-highlighting.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/plasma-activities-stats.bst
  - pkgs/libssh.bst
  - pkgs/gperf.bst
  - pkgs/samba.bst
  - pkgs/libmtp.bst
  - pkgs/libimobiledevice.bst
  - pkgs/openexr.bst
  - pkgs/libappimage.bst
  - pkgs/taglib.bst
  - pkgs/kde/libkexiv2.bst

variables:
  cmake-local: -D BUILD_DOC=OFF
