kind: autotools

sources:
  - kind: git_repo
    url: github:libfuse/libfuse
    track: fuse-2.*.*
    exclude:
      - "*rc*"
  - kind: patch
    path: patches/libfuse2/conditionally-define-closefrom.patch

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/passwd.bst
  - pkgs/libtool.bst
  - pkgs/gettext.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/findutils.bst

depends:
  - pkgs/systemd.bst

config:
  install-commands:
    (>):
      - |
        rm -rv %{install-root}/etc
      - |
        mv -v %{install-root}/sbin/* %{install-root}/%{bindir}/.
        rmdir -v %{install-root}/sbin
