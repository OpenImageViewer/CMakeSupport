# CMakeSupport

Small reusable CMake modules for dependency resolution and Git metadata. CMakeSupport
defines functions only; it does not change global compiler settings or create build targets.

## Use from a source checkout

Add CMakeSupport as a submodule or point to an existing checkout, then include the modules:

```cmake
include("${CMAKE_CURRENT_LIST_DIR}/cmake/CMakeSupport/cmake/DependencyResolver.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/cmake/CMakeSupport/cmake/GitMetadata.cmake")
```

`cmakesupport_resolve_dependency()` checks existing targets, an optional source directory,
`find_package()`, then `FetchContent`. Supply the complete target set that the consumer needs.
It reports an error if a provider supplies only part of that set. `SOURCE_DIR_OPTION` names
a public CMake cache `PATH`; `SOURCE_DIR_DEFAULT` sets its initial value.

`cmakesupport_get_git_short_hash()` and `cmakesupport_get_git_revision_count()` accept an
optional `WORKING_DIRECTORY`. They set the output variable to an empty string when Git
metadata is unavailable so the consuming project can choose its own fallback or error.
Revision count reflects the history available in the local checkout, so shallow clones may
return a partial count.

## Install for `find_package()`

Configure and install CMakeSupport as a standalone project:

```sh
cmake -S . -B build -DCMAKESUPPORT_INSTALL=ON
cmake --install build --prefix <prefix>
```

Consumers can then use `find_package(CMakeSupport CONFIG REQUIRED)`; the package config
loads both modules.
