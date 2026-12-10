set lazy
checkout := `mktemp --directory`

default:
    @just --list

build target:
    bst build targets/{{target}}.bst

checkout target: (build target)
    bst artifact checkout --directory {{checkout}} targets/{{target}}.bst
    # Create factory/etc
    cp -rva {{checkout}}/etc {{checkout}}/usr/share/factory/etc
    # Run depmod
    export KERNEL_VERSION="$(basename "$(find {{checkout}}/usr/lib/modules -mindepth 1 -maxdepth 1 -type d | sort -V | tail -n1)")" && depmod -b {{checkout}} "$KERNEL_VERSION" -a
    # Add setuid/setgid
    chmod 4755 {{checkout}}/usr/bin/sudo
    chmod 4755 {{checkout}}/usr/bin/su
    echo Checked out at {{checkout}}

nspawn target: (checkout target)
    systemd-nspawn --boot --directory {{checkout}} --network-veth -x

build-live target: (checkout target) (alus target)
    mkdir -pv live
    rm -f live/{{target}}* 
    unshare --user --map-root-user systemd-repart --definitions=files/iso-repart.d live/{{target}}.iso --el-torito=yes --empty=create --size=auto --split=true --offline=true --copy-source={{checkout}}

vm target: (build-live target)
    qemu-system-x86_64 -smp $(nproc) -m 2G -drive file=live/{{target}}.iso -bios /usr/share/ovmf/x64/OVMF.4m.fd -M q35 -serial mon:stdio -cpu Nehalem

alus target: (checkout target)
    unshare --user --map-root-user alus --repo .alus --usr {{checkout}}/usr commit
