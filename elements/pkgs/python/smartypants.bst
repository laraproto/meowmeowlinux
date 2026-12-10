kind: pyproject

sources:
  - kind: git_repo
    url: github:justinmayer/smartypants.py
    track: v2.*

build-depends:
  - groups/python.bst
  - pkgs/python/hatchling.bst
