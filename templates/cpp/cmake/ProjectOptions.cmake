add_library(project_warnings INTERFACE)

if(NOT CMAKE_CXX_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
    target_compile_options(
        project_warnings
        INTERFACE
            -Wall -Wextra -Wshadow -Wpedantic 
            -Wnon-virtual-dtor -Woverloaded-virtual
            -Wold-style-cast -Wconversion -Wsign-conversion
    )
else()
    target_compile_options(project_warnings INTERFACE /W4 /permissive-)
endif()
