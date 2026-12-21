add_executable(Exec)

target_sources(Exec PRIVATE main.cpp)

target_compile_features(Exec PRIVATE cxx_std_20)

target_link_libraries(Exec PRIVATE project_warnings)
