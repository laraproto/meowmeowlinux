kind: autotools

sources:
  - kind: git_repo
    url: lttng:userspace-rcu.git
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst

depends:
  - groups/minimum.bst
  - pkgs/libtool.bst
