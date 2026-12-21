cmake_minimum_required(VERSION 3.25)
project(myproject VERSION 0.1.0 LANGUAGES CXX)

include(cmake/ProjectOptions.cmake)

add_subdirectory(src)

if(PROJECT_IS_TOP_LEVEL)
    include(CTest)
    add_subdirectory(tests)
endif()
