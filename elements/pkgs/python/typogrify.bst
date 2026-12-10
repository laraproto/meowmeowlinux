kind: pyproject

sources:
  - kind: git_repo
    url: github:justinmayer/typogrify
    track: 2.*.*

build-depends:
  - groups/python.bst
  - pkgs/python/hatchling.bst

runtime-depends:
  - pkgs/python/smartypants.bst
