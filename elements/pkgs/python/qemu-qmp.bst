kind: pyproject

sources:
  - kind: git_repo
    url: gitlab:qemu-project/python-qemu-qmp
    track: v*

build-depends:
  - groups/python.bst

depends:
  - pkgs/python/setuptools-scm.bst
  - pkgs/python/setuptools.bst
  - pkgs/python/wheel.bst

environment:
  SETUPTOOLS_SCM_PRETEND_VERSION_FOR_QEMU_QMP: "2"
