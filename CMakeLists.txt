cmake_minimum_required(VERSION 3.20)
project(HAWOpenCL LANGUAGES C)

enable_language(C)
include(CheckCSourceCompiles)
include(CheckIncludeFiles)
include(FindOpenCL)

set (HAWOPENCL_TARGET_OPENCL_VERSION ${OpenCL_VERSION_MAJOR}${OpenCL_VERSION_MINOR}0) # This appended zero is intentional

include(FindOpenGL)

# The version number.
set (${PROJECT_NAME}_VERSION_MAJOR 0)
set (${PROJECT_NAME}_VERSION_MINOR 1)

check_c_source_compiles(
    "
        static int f(char * ptr) __attribute__ ((nonnull(1)));
        static int f(char * ptr) {
            return (ptr[0] != 0) ? 1 : 0;
        }
        int main(int argc, char * argv[]) {return f(argv[0]);}
    "
    HAVE___ATTRIBUTE__NONNULL
    FAIL_REGEX
        "unknown attribute"             # CLang/LLVM
        "attribute directive ignored"   # GNU
        "unknown attribute"             # Intel
        "unknown attribute"             # PGI
)

check_c_source_compiles(
    "
        static int f(void) __attribute__ ((warn_unused_result));
        static int f(void) { return 0; }
        int main(void) { f(); return 0;}
    "
    HAVE___ATTRIBUTE__WARN_UNUSED_RESULT
    FAIL_REGEX
        "unknown attribute"             # CLang/LLVM
        "attribute directive ignored"   # GNU
        "unknown attribute"             # Intel
        "unknown attribute"             # PGI
)

check_c_source_compiles(
    "
        static int f(int arg __attribute__ ((unused)) );
        static int f(int ar) { return 0; }
        int main(void) { f(42); return 0;}
    "
    HAVE___ATTRIBUTE__UNUSED
    FAIL_REGEX
        "unknown attribute"             # CLang/LLVM
        "attribute directive ignored"   # GNU
        "unknown attribute"             # Intel
        "unknown attribute"             # PGI
)


include_directories(${PROJECT_BINARY_DIR}/include)

add_subdirectory(doc)
add_subdirectory(src)
add_subdirectory(test)

set(HAWOPENCL_SOURCE_DIR ${CMAKE_SOURCE_DIR})

# configure a header file to pass some of the CMake settings
# to the source code
configure_file (
  "${PROJECT_SOURCE_DIR}/include/HAWOpenCL_config.h.in"
  "${PROJECT_BINARY_DIR}/include/HAWOpenCL_config.h"
)

install(FILES ${CMAKE_SOURCE_DIR}/include/HAWOpenCL.h
              ${CMAKE_CURRENT_BINARY_DIR}/include/HAWOpenCL_config.h
        DESTINATION include
)

install(FILES ${CMAKE_SOURCE_DIR}/share/FindLibHAWOpenCL.cmake
        DESTINATION share/cmake/Modules
)
