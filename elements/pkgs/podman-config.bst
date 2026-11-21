kind: manual

sources:
  - kind: git_repo
    url: github:podman-container-tools/container-libs
    track: common/v*
    directory: common
  - kind: git_repo
    url: github:containers/shortnames
    track: main

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      install -vd %{install-root}/usr/share/containers/containers.conf.d/
      install -vd %{install-root}/usr/share/containers/certs.d/
      install -vd %{install-root}/usr/share/containers/oci/hooks.d/
      install -vd %{install-root}/usr/share/containers/networks/
      install -vd %{install-root}/usr/share/containers/systemd/
      install -vd %{install-root}/usr/share/containers/registries.d/

    - install -vD shortnames.conf %{install-root}/usr/share/containers/registries.conf.d/00-shortnames.conf

    # Install upstream default configuration
    - |
      install -vD common/image/default-policy.json %{install-root}/usr/share/containers/policy.json
      install -vD common/image/registries.conf %{install-root}/usr/share/containers/
      install -vD common/image/default.yaml %{install-root}/usr/share/containers/registries.d/
      install -vD common/common/pkg/seccomp/seccomp.json %{install-root}/usr/share/containers/
      install -vD common/common/pkg/config/containers.conf %{install-root}/usr/share/containers/
