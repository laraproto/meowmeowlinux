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
  - pkgs/python/shiboken-generator.bst
  - pkgs/python/shiboken.bst
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/compat.bst
  - pkgs/libpng.bst
  - pkgs/glib.bst
  - pkgs/patchelf.bst
  - pkgs/gettext.bst

variables:
  build-args-local: >-
    --config-setting=--global-option=--build-type=pyside6
    --config-setting=--build-option=--shiboken-force-process-system-headers
    --config-setting=--build-option=--shiboken-target-path=/usr

config:
  install-commands:
    (>):
      # TODO: Cleanup. I hate this.
      - |
        cmake_dir="$(python -P -c 'import pathlib, sysconfig; print(pathlib.Path(sysconfig.get_paths()["purelib"]) / "PySide6" / "lib" / "cmake" / "PySide6")')"
        installed_cmake_dir="%{install-root}${cmake_dir}"
        mkdir -pv %{install-root}/usr/lib/cmake/PySide6
        printf 'include("%s/PySide6Config.cmake")\n' "$cmake_dir" > %{install-root}/usr/lib/cmake/PySide6/PySide6Config.cmake
        cp -v "$installed_cmake_dir"/PySide6ConfigVersion.cmake %{install-root}/usr/lib/cmake/PySide6/
