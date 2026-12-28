cmake_minimum_required(VERSION 3.05)
project(jeton LANGUAGES CXX)

include_directories(include)
file(GLOB MY_SOURCES src/*.cpp include/*.h)
add_executable(jeton ${MY_SOURCES})
target_link_libraries(jeton pthread)

include(CTest)
if(BUILD_TESTING)
    add_executable(jeton_tests tests/unit.cpp src/fgi.cpp src/procx.cpp src/scmpx.cpp)
    add_test(NAME unit COMMAND jeton_tests)
endif()
