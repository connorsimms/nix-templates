if(BUILD_TESTING)

find_package(GTest CONFIG REQUIRED)

add_executable(myproject_tests
    test_version.cpp
)

set_target_properties(myproject_tests
    PROPERTIES
        CXX_EXTENSIONS OFF
)

target_link_libraries(myproject_tests
    PRIVATE
        myproject::core
        myproject::warnings
        GTest::gtest_main
)

include(GoogleTest)
gtest_discover_tests(myproject_tests)

endif()
