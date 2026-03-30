cmake_minimum_required(VERSION 3.17)
project(MyProject VERSION 1.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(glad src/glad.c)
target_include_directories(glad PUBLIC include/)

# Find the installed glfw3 package
find_package(glfw3 REQUIRED)
find_package(OpenGL REQUIRED)

add_executable(myapp main.cpp)

# Link against glfw3 (and its dependencies)
target_link_libraries(myapp PRIVATE glad glfw OpenGL::GL)
