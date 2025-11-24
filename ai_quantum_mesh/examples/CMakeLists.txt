cmake_minimum_required(VERSION 3.15)
project(quantum_mesh_chat_example)

# Set C++ standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find required packages
find_package(Threads REQUIRED)

# Add the quantum_mesh library
add_subdirectory(.. core)

# Set include directories
include_directories(
    ${CMAKE_CURRENT_SOURCE_DIR}/../core/include
    ${CMAKE_CURRENT_SOURCE_DIR}
)

# Add the mesh chat library
add_library(mesh_chat
    mesh_chat.cpp
)

target_link_libraries(mesh_chat
    PRIVATE 
    quantum_mesh
    ${CMAKE_THREAD_LIBS_INIT}
)

# Add the chat application
executable(mesh_chat_app
    mesh_chat_app.cpp
)

target_link_libraries(mesh_chat_app
    PRIVATE
    mesh_chat
    quantum_mesh
    ${CMAKE_THREAD_LIBS_INIT}
)

# Installation
install(TARGETS mesh_chat mesh_chat_app
    RUNTIME DESTINATION bin
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
)

# Copy the example to the build directory
file(COPY ${CMAKE_CURRENT_SOURCE_DIR}/mesh_chat.hpp
     DESTINATION ${CMAKE_CURRENT_BINARY_DIR})
