kind: meson

sources:
  - kind: git_repo
    url: github:p11-glue/p11-kit
    track: "0.*.*"
  - kind: git_module
    url: github:p11-glue/pkcs11-json
    path: subprojects/pkcs11-json

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/systemd-stage1.bst

depends:
  - pkgs/libtasn.bst
  - pkgs/libffi.bst

variables:
  meson-local: -D trust_paths=/etc/ca-certificates/trust-source:/usr/share/ca-certificates/trust-source
