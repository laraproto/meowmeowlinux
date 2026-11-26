set lazy
checkout := `mktemp --directory`

default:
    @just --list

build target:
    bst build targets/{{target}}.bst

checkout target: (build target)
    bst artifact checkout --directory {{checkout}} targets/{{target}}.bst
    echo Checked out at {{checkout}}

nspawn target: (checkout target)
    systemd-nspawn --boot --directory targets/{{target}} --network-veth -x

build-live target: (checkout target) (alus target)
    mkdir -pv live
    rm live/{{target}}*
    systemd-repart --definitions=files/iso-repart.d live/{{target}}.iso --el-torito=yes --empty=create --size=auto --split=true --offline=true --sector-size=512 --copy-source={{checkout}}

vm target: (build-live target)
    qemu-system-x86_64 -smp $(nproc) -m 2G -drive file=live/{{target}}.iso -m 2G -bios /usr/share/ovmf/x64/OVMF.4m.fd -M q35 -serial mon:stdio -cpu Nehalem

alus target: (checkout target)
    alus --repo .alus --usr {{checkout}}/usr commit

