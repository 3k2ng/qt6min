cmake_minimum_required(VERSION 3.26)
project(qt6min LANGUAGES CXX)

include(GNUInstallDirs)

find_package(Qt6 REQUIRED COMPONENTS Widgets)

add_executable(qt6min "./src/main.cpp")
target_compile_features(qt6min PRIVATE cxx_std_20)
set_target_properties(qt6min PROPERTIES CXX_EXTENSIONS OFF)
target_link_libraries(qt6min PRIVATE Qt6::Widgets)

install(TARGETS qt6min RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
