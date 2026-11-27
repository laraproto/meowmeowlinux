kind: pyproject

sources:
  - kind: git_repo
    url: qt:pyside/pyside-setup.git
    track: v6*

build-depends:
  - groups/python.bst
  - pkgs/cmake.bst

depends:
  - pkgs/python.bst
  - pkgs/qt/base.bst
  - pkgs/libpng.bst
  - pkgs/glib.bst
  - pkgs/patchelf.bst
  - pkgs/gettext.bst

variables:
  build-args-local: >-
    --config-setting=--global-option=--build-type=shiboken6-generator

config:
  install-commands:
    (>):
      # TODO: Cleanup. I hate this.
      - |
        cmake_dir="$(python -P -c 'import pathlib, sysconfig; print(pathlib.Path(sysconfig.get_paths()["purelib"]) / "shiboken6_generator" / "lib" / "cmake" / "Shiboken6Tools")')"
        installed_cmake_dir="%{install-root}${cmake_dir}"
        mkdir -pv %{install-root}/usr/lib/cmake/Shiboken6Tools
        printf 'include("%s/Shiboken6ToolsConfig.cmake")\n' "$cmake_dir" > %{install-root}/usr/lib/cmake/Shiboken6Tools/Shiboken6ToolsConfig.cmake
        cp -v "$installed_cmake_dir"/Shiboken6ToolsConfigVersion.cmake %{install-root}/usr/lib/cmake/Shiboken6Tools/

        shiboken_bin="$(python -P -c 'import pathlib, sysconfig; print(pathlib.Path(sysconfig.get_paths()["purelib"]) / "shiboken6_generator" / "shiboken6")')"
        cat > %{install-root}/usr/bin/shiboken6 <<EOF
        #!/bin/sh
        exec "${shiboken_bin}" --force-process-system-include-paths=/usr/include "\$@"
        EOF
        chmod +x %{install-root}/usr/bin/shiboken6
