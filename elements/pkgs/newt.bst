kind: autotools

sources:
  - kind: git_repo
    url: pagure:newt.git
    # This is the latest tag, and will *NEVER* change as pagure is R/O.
    track: r0-52-25

build-depends:
  - groups/autotools.bst
  - pkgs/gettext.bst

depends:
  - pkgs/popt.bst
  - pkgs/slang.bst

# TODO: --with-gpm-support for mouse support

variables:
  build-dir: "."
