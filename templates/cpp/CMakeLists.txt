# Project Info
cmake_minimum_required(VERSION 3.26)
project(myproject VERSION 0.1.0 LANGUAGES CXX)

# Utilities
include(cmake/ProjectOptions.cmake)

# Targets
add_subdirectory(src)

# Testing
if(PROJECT_IS_TOP_LEVEL)
    include(CTest)
    add_subdirectory(tests)
endif()
