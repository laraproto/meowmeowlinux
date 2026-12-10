kind: manual

sources:
  - kind: git_repo
    url: github:nothings/stb
    track: master

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      install -Dm 644 *.{c,h} -t %{install-root}/%{prefix}/include/stb/
