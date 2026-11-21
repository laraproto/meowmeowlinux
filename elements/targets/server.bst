kind: stack

depends:
  - targets/base.bst

  # Virtualization
  - pkgs/libvirt.bst
  - pkgs/qemu.bst

  # Containers
  - pkgs/podman.bst
  - pkgs/podman-config.bst
