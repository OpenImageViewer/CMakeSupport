cmake_minimum_required(VERSION 3.24)
project(CMakeSupport VERSION 1.1.0 LANGUAGES NONE)

include(CMakePackageConfigHelpers)
if(NOT DEFINED CMAKE_INSTALL_LIBDIR)
    set(CMAKE_INSTALL_LIBDIR "lib" CACHE PATH "Install directory for libraries and CMake packages")
endif()
include(GNUInstallDirs)

include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/DependencyResolver.cmake")
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/GitMetadata.cmake")

option(CMAKESUPPORT_INSTALL "Install modules for find_package() consumers" ${PROJECT_IS_TOP_LEVEL})
if(CMAKESUPPORT_INSTALL)
    set(_cmakesupport_install_dir "${CMAKE_INSTALL_LIBDIR}/cmake/CMakeSupport")
    configure_package_config_file(
        "${CMAKE_CURRENT_SOURCE_DIR}/cmake/CMakeSupportConfig.cmake.in"
        "${CMAKE_CURRENT_BINARY_DIR}/CMakeSupportConfig.cmake"
        INSTALL_DESTINATION "${_cmakesupport_install_dir}")
    write_basic_package_version_file(
        "${CMAKE_CURRENT_BINARY_DIR}/CMakeSupportConfigVersion.cmake"
        VERSION "${PROJECT_VERSION}"
        COMPATIBILITY SameMajorVersion)

    install(FILES
        "${CMAKE_CURRENT_BINARY_DIR}/CMakeSupportConfig.cmake"
        "${CMAKE_CURRENT_BINARY_DIR}/CMakeSupportConfigVersion.cmake"
        cmake/DependencyResolver.cmake
        cmake/GitMetadata.cmake
        DESTINATION "${_cmakesupport_install_dir}")
endif()
