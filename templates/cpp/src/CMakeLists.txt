add_library(myproject_core)
add_library(myproject::core ALIAS myproject_core)

target_sources(myproject_core
    PRIVATE
        version.cpp
    PUBLIC
        FILE_SET HEADERS
        BASE_DIRS
            ${PROJECT_SOURCE_DIR}/include
        FILES
            ${PROJECT_SOURCE_DIR}/include/myproject/version.hpp
)

target_compile_features(myproject_core
    PUBLIC
        cxx_std_23
)

target_compile_definitions(myproject_core
    PRIVATE
        MYPROJECT_VERSION="${PROJECT_VERSION}"
)

target_link_libraries(myproject_core
    PRIVATE
        $<BUILD_LOCAL_INTERFACE:myproject::warnings>
)

set_target_properties(myproject_core
    PROPERTIES
        CXX_EXTENSIONS OFF
        EXPORT_NAME core
)
