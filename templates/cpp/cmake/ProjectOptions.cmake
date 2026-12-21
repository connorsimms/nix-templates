add_library(myproject_warnings INTERFACE)
add_library(myproject::warnings ALIAS myproject_warnings)

if(CMAKE_CXX_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
    target_compile_options(myproject_warnings INTERFACE /W4 /permissive-)
else()
    target_compile_options(
        myproject_warnings
        INTERFACE
            -Wall -Wextra -Wshadow -Wpedantic
            -Wnon-virtual-dtor -Woverloaded-virtual
            -Wold-style-cast -Wconversion -Wsign-conversion
    )
endif()
