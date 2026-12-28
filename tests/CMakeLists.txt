message(STATUS "Building test suite: ${CHEMICALFUN_BUILD_TESTS}")

#include(CTest)
enable_testing()
find_package(Threads)
set(INSTALL_GTEST OFF CACHE BOOL "" FORCE)          # gtest/gmock headers and libs are not installed
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)  # Windows only, harmless elsewhere
add_subdirectory(googletest EXCLUDE_FROM_ALL)

add_executable(test_main  main.cpp)
target_link_libraries(test_main
    PUBLIC ChemicalFun
    PUBLIC gtest)
#target_include_directories(test_main PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/../src)

enable_testing()
add_test(NAME test_main COMMAND test_main)


# https://google.github.io/googletest/quickstart-cmake.html
#
#include(GoogleTest)
#gtest_add_tests(TARGET test_main
#        TEST_SUFFIX .noArgs
#        TEST_LIST   noArgsTests
#    )
#set_tests_properties(${noArgsTests}   PROPERTIES TIMEOUT 10)
