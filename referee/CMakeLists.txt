cmake_minimum_required(VERSION 3.25)

# Akhara referee: the rules of the 17-piece base (board, move generation, FEN, perft),
# copied from MaharajahCXX (headers/, sources/) and extended with nine pieces. No search,
# no evaluation: the referee checks the moves of the engines, it does not play.
project(AkharaReferee VERSION 0.1.0 LANGUAGES CXX)

# compile_commands.json in the build directory: clangd (see /.clangd) reads the flags and
# include paths from it
if(PROJECT_IS_TOP_LEVEL)
  set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
endif()

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

option(AKHARA_SANITIZE "Build with AddressSanitizer and UndefinedBehaviorSanitizer" OFF)
if(AKHARA_SANITIZE AND NOT MSVC)
  add_compile_options(-fsanitize=address,undefined -fno-omit-frame-pointer)
  add_link_options(-fsanitize=address,undefined)
endif()

# MSVC: the C runtime linked in, so akhara.exe runs without the Visual C++ redistributable
# (the app starts it from bin\, where the DLLs beside Akhara.exe are not searched)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

if(MSVC)
  add_compile_options(/W4)
else()
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

add_library(akhara_referee STATIC
  sources/Bitboard.cpp
  sources/Board.cpp
  sources/MagicNumbers.cpp
  sources/Perft.cpp
  sources/Zobrist.cpp
)
target_include_directories(akhara_referee PUBLIC headers)

# Tournament core (engine processes, games, tournaments, PGN) and the akhara CLI.
add_library(akhara_core STATIC
  sources/Cli.cpp
  sources/Engine.cpp
  sources/Game.cpp
  sources/Json.cpp
  sources/Tournament.cpp
  sources/Xboard.cpp
)
target_include_directories(akhara_core PUBLIC headers)
target_link_libraries(akhara_core PUBLIC akhara_referee)

# target akhara_cli, file akhara: the Linux app's own target is "akhara" when the UI
# builds this directory in (ui/linux/CMakeLists.txt)
add_executable(akhara_cli sources/main.cpp)
set_target_properties(akhara_cli PROPERTIES OUTPUT_NAME akhara)
target_link_libraries(akhara_cli PRIVATE akhara_core)

option(AKHARA_BUILD_TESTS "Build the referee and core tests" ON)
if(NOT AKHARA_BUILD_TESTS)
  return()
endif()

enable_testing()
include(FetchContent)
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest
  GIT_TAG v1.18.0
)
FetchContent_MakeAvailable(googletest)

file(GLOB TEST_SOURCES CONFIGURE_DEPENDS tests/*.cpp)
# scriptable UCI engine the core tests play against
add_executable(akhara_fake_engine tests/fake_engine/FakeEngine.cpp)
target_link_libraries(akhara_fake_engine PRIVATE akhara_core)

add_executable(akhara_referee_tests ${TEST_SOURCES})
target_link_libraries(akhara_referee_tests PRIVATE akhara_core GTest::gtest_main)
target_compile_definitions(akhara_referee_tests PRIVATE AKHARA_FAKE_ENGINE="$<TARGET_FILE:akhara_fake_engine>")
add_dependencies(akhara_referee_tests akhara_fake_engine)
include(GoogleTest)
gtest_discover_tests(akhara_referee_tests)
