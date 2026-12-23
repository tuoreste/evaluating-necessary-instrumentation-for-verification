cmake_minimum_required(VERSION 3.28)

project(RemoveCallbacks LANGUAGES CXX)

find_package(LLVM REQUIRED CONFIG)
message(STATUS "using LLVM ${LLVM_PACKAGE_VERSION}")

# Load LLVM's CMake helpers, including add_llvm_pass_plugin.
include(AddLLVM)
include_directories(${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(COVERLANG_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../external/CoVerLang"
    CACHE PATH "Pinned CoVerLang checkout")
set(COVER_PREFIX "/opt/cover" CACHE PATH "Installed CoVer prefix")

if(NOT EXISTS "${COVERLANG_SOURCE_DIR}/CMakeLists.txt")
    message(FATAL_ERROR
        "CoVerLang is missing. Clone it into external/CoVerLang and check out 57ed46f.")
endif()

list(PREPEND CMAKE_PREFIX_PATH "${COVER_PREFIX}")
find_package(antlr4-runtime 4.13.2 EXACT CONFIG REQUIRED)
find_package(antlr4-generator 4.13.2 EXACT CONFIG REQUIRED)

set(ANTLR4_JAR_LOCATION
    "${COVERLANG_SOURCE_DIR}/Externals/antlr-4.13.2-complete.jar")
set(ANTLR4_LIBRARY antlr4_static)
add_subdirectory("${COVERLANG_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/coverlang")

# Match CoVerLang's compiler settings when importing its C++ module.
set(LLVM_REQUIRES_EH ON)
set(LLVM_REQUIRES_RTTI ON)

# Build RemoveCallbacks.so, which opt can load as an LLVM pass plugin.
add_llvm_pass_plugin(
    RemoveCallbacks
    src/RemoveCallbacks.cpp
)

target_link_libraries(RemoveCallbacks PRIVATE CoVerLang)