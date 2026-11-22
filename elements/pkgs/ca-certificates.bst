kind: manual

sources:
  - kind: tar
    url: mozilla:security/nss/releases/NSS_3_134_RTM/src/nss-3.134.tar.gz
  - kind: remote
    url: archlinux-git:nss/-/raw/main/bundle.sh
  - kind: remote
    url: archlinux-git:nss/-/raw/main/certdata2pem.py

depends:
  - groups/minimum.bst

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/python.bst
  - pkgs/openssl3.bst
  - pkgs/p11-kit.bst

config:
  configure-commands:
    - |
      chmod +x bundle.sh
      chmod +x certdata2pem.py
    - |
      mkdir certs -pv
      cp -va nss/lib/ckfw/builtins/{certdata.txt,nssckbi.h} certs
  build-commands:
    - |
      cd certs
      ../certdata2pem.py

      cd ..
      ./bundle.sh
    - |
      python3 - <<'PY'
      from pathlib import Path

      SERVER_AUTH = '%2b%06%01%05%05%07%03%01'
      blocks = []

      for p in sorted(Path('certs').glob('*.tmp-p11-kit')):
          text = p.read_text(errors='replace')
          if 'trusted: true' not in text:
              continue
          if 'x-distrusted: true' in text:
              continue
          if SERVER_AUTH not in text:
              continue

          begin = text.find('-----BEGIN CERTIFICATE-----')
          end = text.find('-----END CERTIFICATE-----', begin)
          if begin >= 0 and end >= 0:
              blocks.append(text[begin:end + len('-----END CERTIFICATE-----')])

      Path('tls-ca-bundle.pem').write_text('\n'.join(blocks) + '\n')
      PY
  install-commands:
    - |
      install -vD ca-bundle.trust.p11-kit %{install-root}%{prefix}/share/ca-certificates/trust-source/mozilla.trust.p11-kit
      install -vD tls-ca-bundle.pem %{install-root}%{prefix}/share/ca-certificates/extracted/tls-ca-bundle.pem
    - |
      mkdir -pv %{install-root}%{sysconfdir}/ca-certificates/extracted
      ln -sv ../../../%{datadir}/ca-certificates/extracted/tls-ca-bundle.pem %{install-root}%{sysconfdir}/ca-certificates/extracted/tls-ca-bundle.pem

      mkdir -pv %{install-root}%{sysconfdir}/ssl/certs
      ln -sfn ../ca-certificates/extracted/tls-ca-bundle.pem %{install-root}%{sysconfdir}/ssl/cert.pem
      ln -sfn ../../ca-certificates/extracted/tls-ca-bundle.pem %{install-root}%{sysconfdir}/ssl/certs/ca-certificates.crt
