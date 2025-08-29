# comment
#[[ block
comment ]]
cmake_minimum_required(VERSION 3.20 FATAL_ERROR)
project(Example VERSION 1.2.3 LANGUAGES C CXX DESCRIPTION "Example project")

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(MAX_COUNT 10 CACHE STRING "Maximum count")
option(BUILD_TESTS "Build tests" ON)
set(SOURCES src/main.cpp src/util.cpp)

list(APPEND SOURCES src/extra.cpp)
file(GLOB_RECURSE HEADERS CONFIGURE_DEPENDS "include/*.h")
string(TOUPPER "${PROJECT_NAME}" NAME_UPPER)
message(STATUS "Building ${PROJECT_NAME} version ${PROJECT_VERSION} in $ENV{HOME}")

find_package(Threads REQUIRED)
find_package(Boost 1.70 COMPONENTS system filesystem)

add_library(core STATIC ${SOURCES} ${HEADERS})
add_executable(app src/main.cpp)

target_include_directories(core PUBLIC $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>)
target_compile_definitions(core PRIVATE MAX_COUNT=${MAX_COUNT} $<$<CONFIG:Debug>:DEBUG>)
target_compile_options(core PRIVATE -Wall -Wextra "-O2")
target_link_libraries(app PRIVATE core Threads::Threads)

function(add_example name)
    cmake_parse_arguments(ARG "QUIET" "OUTPUT" "SOURCES" ${ARGN})
    add_executable(${name} ${ARG_SOURCES})
    if(ARG_QUIET AND NOT WIN32)
        set_target_properties(${name} PROPERTIES OUTPUT_NAME "${ARG_OUTPUT}")
    elseif(APPLE OR (UNIX AND CMAKE_BUILD_TYPE STREQUAL "Release"))
        message(WARNING "Special case")
    else()
        message(FATAL_ERROR "Unsupported")
    endif()
endfunction()

macro(log_value value)
    message("${value} = ${${value}}")
endmacro()

foreach(item IN LISTS SOURCES)
    get_filename_component(file_name "${item}" NAME_WE)
endforeach()

while(MAX_COUNT GREATER 0)
    math(EXPR MAX_COUNT "${MAX_COUNT} - 5")
endwhile()

if(BUILD_TESTS)
    enable_testing()
    add_test(NAME unit COMMAND app --test)
endif()

install(TARGETS app RUNTIME DESTINATION bin)
