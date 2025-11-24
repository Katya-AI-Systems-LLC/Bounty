cmake_minimum_required(VERSION 3.20)
project(QuantumMeshWindows)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Windows-specific settings
if(WIN32)
    add_definitions(-DUNICODE -D_UNICODE)
    set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS ON)
endif()

# Source files
file(GLOB_RECURSE SOURCES
    "src/*.cpp"
    "src/*.h"
    "src/*.hpp"
)

# Include directories
include_directories(
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${CMAKE_CURRENT_SOURCE_DIR}/../../ai_quantum_mesh/core/include
)

# Create executable
add_executable(QuantumMesh ${SOURCES})

# Link libraries
target_link_libraries(QuantumMesh
    PRIVATE
    windowsapp
    QuantumMeshCore
)

# Install
install(TARGETS QuantumMesh
    RUNTIME DESTINATION bin
)

