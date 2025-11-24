cmake_minimum_required(VERSION 3.20)
project(bugbounty_hunter)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Flutter embedding
add_subdirectory(flutter)

# Application
add_executable(${BINARY_NAME} "main.cpp")

target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_app)

# Generated plugin registrants
target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")

# Flutter library
add_dependencies(${BINARY_NAME} flutter_assemble)

# GTK dependencies
find_package(PkgConfig REQUIRED)
pkg_check_modules(GTK REQUIRED gtk+-3.0)

target_link_libraries(${BINARY_NAME} PRIVATE ${GTK_LIBRARIES})
target_include_directories(${BINARY_NAME} PRIVATE ${GTK_INCLUDE_DIRS})
