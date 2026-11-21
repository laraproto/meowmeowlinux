kind: manual

sources:
  - kind: tar
    url: mozilla:security/nss/releases/NSS_3_131_RTM/src/nss-3.131.tar.gz

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/zlib.bst
  - pkgs/nspr.bst

runtime-depends:
  - pkgs/p11-kit.bst

variables:
  make-args: >-
    PREFIX=%{prefix}
    USE_SYSTEM_ZLIB=1
    ZLIB_LIBS=-lz
    USE_64=1
    NSS_DISABLE_GTESTS=1
    BUILD_OPT=1

config:
  build-commands:
    - |
      pushd nss
      make %{make-args}
      popd
  install-commands:
    - |
      mkdir -pv %{install-root}/usr/lib
      ln -sfv ./pkcs11/p11-kit-trust.so %{install-root}/usr/lib/libnssckbi.so
    - |
      install -v -m755 ./dist/Linux*/lib/*.so  %{install-root}/usr/lib
      install -v -m755 ./dist/Linux*/lib/*.chk  %{install-root}/usr/lib
    - |
      mkdir -pv %{install-root}/usr/include/nss
      cp -rL ./dist/public/nss/* %{install-root}/usr/include/nss
      cp -rL ./dist/private/nss/* %{install-root}/usr/include/nss
    - |
      mkdir -pv %{install-root}/usr/bin
      cp ./dist/Linux*/bin/* %{install-root}/usr/bin
    - |
      mkdir -pv %{install-root}/usr/lib/pkgconfig
      cat <<EOF > %{install-root}/usr/lib/pkgconfig/nss.pc
      prefix=%{prefix}
      exec_prefix=%{exec_prefix}
      libdir=%{libdir}
      includedir=%{includedir}/nss

      Name: NSS
      Description: Network Security Services
      Version: 3.131
      Requires: nspr >= 4.40
      Libs: -L%{libdir} -lssl3 -lsmime3 -lnss3 -lnssutil3
      Cflags: -I%{includedir}/nss
      EOF
  # - |
  #   install -vD ca-bundle.trust.p11-kit %{install-root}%{prefix}/share/ca-certificates/trust-source/mozilla.trust.p11-kit
