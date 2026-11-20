kind: pyproject

sources:
  - kind: git_repo
    url: github:pypa/wheel.git
    track: "*.*.*"

build-depends:
  - groups/python.bst
