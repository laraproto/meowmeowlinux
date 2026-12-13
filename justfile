set lazy
checkout := `mktemp --directory`

default:
    @just --list

build target:
    bst build targets/{{target}}.bst
    bst build targets/devel.bst

checkout target: (build target)
    bst artifact checkout --directory {{checkout}} targets/{{target}}.bst
    # Create factory/etc
    cp -rva {{checkout}}/etc/* {{checkout}}/usr/share/factory/etc/.
    # Run depmod
    export KERNEL_VERSION="$(basename "$(find {{checkout}}/usr/lib/modules -mindepth 1 -maxdepth 1 -type d | sort -V | tail -n1)")" && depmod -b {{checkout}} "$KERNEL_VERSION" -a
    # Add setuid/setgid
    chmod 4755 {{checkout}}/usr/bin/sudo
    chmod 4755 {{checkout}}/usr/bin/su
    chmod 4755 {{checkout}}/usr/bin/newuidmap
    chmod 4755 {{checkout}}/usr/bin/newgidmap
    # Move kernel to /usr/lib/modules/*/vmlinuz
    cp -av {{checkout}}/boot/vmlinuz "$(find {{checkout}}/usr/lib/modules -mindepth 1 -maxdepth 1 -type d)/vmlinuz"
    echo Checked out at {{checkout}}

nspawn target: (checkout target)
    systemd-nspawn --boot --directory {{checkout}} --network-veth -x

build-live target: (checkout target) (alus target "live")
    mkdir -pv live
    rm -f live/{{target}}* 
    unshare --user --map-root-user systemd-repart --definitions=files/iso-repart.d live/{{target}}.iso --el-torito=yes --empty=create --size=auto --split=true --offline=true --copy-source={{checkout}}

vm target: (build-live target)
    qemu-system-x86_64 -smp $(nproc) -m 2G -drive file=live/{{target}}.iso -bios /usr/share/ovmf/x64/OVMF.4m.fd -M q35 -serial mon:stdio -cpu Nehalem

alus target branch: (checkout target)
    # Components
    rm -rf build
    bst artifact checkout --directory build/devel targets/devel.bst --no-integrate
    
    unshare --user --map-root-user alus --repo .alus --usr {{checkout}}/usr commit --branch {{branch}}
