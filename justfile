default:
    @just --list

build-server:
    bst build targets/server.bst

nspawn-server: build-server
    rm -rf targets/server
    bst artifact checkout targets/server.bst
    systemd-nspawn --boot --directory targets/server --network-veth -x

vm-server: build-server
    bst build targets/server-live.bst
    rm -rf targets/server-live
    bst artifact checkout targets/server-live.bst
    qemu-system-x86_64 -smp $(nproc) -m 2G -drive file=targets/server-live/server-live.iso -bios /usr/share/ovmf/x64/OVMF.4m.fd -M q35 -serial mon:stdio -cpu Nehalem
