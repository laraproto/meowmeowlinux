set lazy
checkout := `mktemp --directory`

default:
    @just --list

build target:
    bst build targets/{{target}}.bst
    bst build targets/devel.bst

checkout target stage=checkout: (build target)
    bst artifact checkout --directory {{stage}} targets/{{target}}.bst
    # Create factory/etc
    cp -rva {{stage}}/etc/* {{stage}}/usr/share/factory/etc/.
    # Run depmod
    export KERNEL_VERSION="$(basename "$(find {{stage}}/usr/lib/modules -mindepth 1 -maxdepth 1 -type d | sort -V | tail -n1)")" && depmod -b {{stage}} "$KERNEL_VERSION" -a
    # Add setuid/setgid
    chmod 4755 {{stage}}/usr/bin/sudo
    chmod 4755 {{stage}}/usr/bin/su
    chmod 4755 {{stage}}/usr/bin/newuidmap
    chmod 4755 {{stage}}/usr/bin/newgidmap
    # Move kernel to /usr/lib/modules/*/vmlinuz
    cp -av {{stage}}/boot/vmlinuz "$(find {{stage}}/usr/lib/modules -mindepth 1 -maxdepth 1 -type d)/vmlinuz"
    echo Checked out at {{stage}}

nspawn target stage=checkout: (checkout target stage)
    systemd-nspawn --boot --directory {{stage}} --network-veth -x

build-live target stage=checkout: (checkout target stage) (alus target "live" stage)
    mkdir -pv live
    rm -f live/{{target}}*
    unshare --user --map-root-user systemd-repart --definitions=files/iso-repart.d live/{{target}}.iso --el-torito=yes --empty=create --size=auto --split=true --offline=true --copy-source={{stage}}

vm target stage=checkout: (build-live target stage)
    qemu-system-x86_64 -smp $(nproc) -m 2G -drive file=live/{{target}}.iso -bios /usr/share/ovmf/x64/OVMF.4m.fd -M q35 -serial mon:stdio -cpu Nehalem

alus target branch stage=checkout: (checkout target stage)
    # Components
    rm -rf build
    bst artifact checkout --directory build/devel targets/devel.bst --no-integrate

    unshare --user --map-root-user alus --repo .alus --usr {{stage}}/usr commit --branch {{branch}}
