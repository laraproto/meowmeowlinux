kind: autotools

sources:
  - kind: tar
    url: mozilla:nspr/releases/v4.40/src/nspr-4.40.tar.gz
    base-dir: "*/*"

build-depends:
  - groups/autotools.bst

variables:
  conf-local: --with-mozilla --with-pthreads --enable-64bit
