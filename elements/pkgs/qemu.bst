kind: autotools

sources:
  - kind: git_repo
    url: gitlab:qemu-project/qemu
    track: v*
    exclude:
      - v*-rc*
  - kind: git
    url: gitlab:qemu-project/keycodemapdb
    track: master
    directory: subprojects/keycodemapdb
  - kind: git_repo
    url: gitlab:qemu-project/berkeley-softfloat-3
    directory: subprojects/berkeley-softfloat-3
    track: master
  - kind: git_repo
    url: gitlab:qemu-project/berkeley-testfloat-3
    directory: subprojects/berkeley-testfloat-3
    track: master

build-depends:
  - groups/autotools.bst
  - pkgs/zlib.bst
  - pkgs/elfutils.bst
  - pkgs/python/sphinx.bst
  - pkgs/python/sphinx-rtd-theme.bst
  - pkgs/ninja.bst
  - pkgs/pkgconf.bst
  - pkgs/glib.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/python/docutils.bst
  - pkgs/python/babel.bst
  - pkgs/python/jinja2.bst
  - pkgs/python/pygments.bst
  - groups/python.bst
  - pkgs/python/imagesize.bst
  - pkgs/python/roman-numerals.bst
  - pkgs/python/requests.bst
  - pkgs/python/urllib3.bst
  - pkgs/python/idna.bst
  - pkgs/python/certifi.bst
  - pkgs/python/alabaster.bst
  - pkgs/python/sphinxcontrib-applehelp.bst
  - pkgs/python/sphinxcontrib-devhelp.bst
  - pkgs/python/sphinxcontrib-htmlhelp.bst
  - pkgs/python/sphinxcontrib-serializinghtml.bst
  - pkgs/python/sphinxcontrib-qthelp.bst
  - pkgs/python/sphinxcontrib-jquery.bst
  - pkgs/diffutils.bst

depends:
  - pkgs/python.bst
  - pkgs/python/qemu-qmp.bst
  - pkgs/libpng.bst
  - pkgs/dtc.bst

config:
  configure-commands:
    - |
      cp -v subprojects/packagefiles/berkeley-softfloat-3/* subprojects/berkeley-softfloat-3/
      cp -v subprojects/packagefiles/berkeley-testfloat-3/* subprojects/berkeley-testfloat-3/
      ./configure
  install-commands:
    (>):
      - |
        mv %{install-root}/usr/local/* %{install-root}/usr/.
