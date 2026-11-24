kind: pyproject

sources:
  - kind: git_repo
    url: qt-git:pyside/pyside-setup.git
    track: v6*

build-depends:
  - groups/python.bst
  - pkgs/cmake.bst

depends:
  - pkgs/python.bst
  - pkgs/kde/qt.bst
  - pkgs/libpng.bst
  - pkgs/glib.bst
  - pkgs/patchelf.bst
