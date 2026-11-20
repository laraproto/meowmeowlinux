kind: stack

depends:
  - targets/base.bst

  # Virtualization
  - pkgs/libvirt.bst
  - pkgs/qemu.bst

  # Containers
  # We ship both, both disabled by default. It's the users choice.
  - pkgs/docker.bst
  - pkgs/podman.bst
