kind: pyproject

sources:
  - kind: git_repo
    url: github:lxml/lxml
    track: lxml-6.*.*

build-depends:
  - groups/python.bst
  - groups/autotools.bst
  - pkgs/findutils.bst
  - pkgs/grep.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/python.bst
  - pkgs/cython.bst
  - pkgs/libxslt.bst
  - pkgs/libxml2.bst
