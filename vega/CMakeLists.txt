cmake_minimum_required(VERSION 3.25)
project(OpenPlayXVega VERSION 1.0 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(Apmf REQUIRED)
find_package(Kepler REQUIRED)

kepler_add_idl_import_library(
  openplayx-idl
  PACKAGES
  com.amazon.kepler.application
  com.amazon.kepler.audio
  com.amazon.kepler.graphics
  com.amazon.kepler.input.events
  com.amazon.kepler.runtime
)

kepler_add_library(openplayx SHARED
  runner/main.cc
  runner/audio_output.cc
  runner/flutter_host.cc
  runner/standard_codec.cc
  runner/vega_window.cc
  runner/video_outputs.cc
)

# flutter_embedder.h and mpv's headers, put there by tool/vega/build_app.sh.
# Both libraries are loaded at runtime.
target_include_directories(openplayx PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/.engine/include)

# The system finds the app by this name: "<package id>.entry_point_factory".
set_target_properties(openplayx PROPERTIES
  PREFIX ""
  OUTPUT_NAME "com.openplayx.client.entry_point_factory"
)
target_link_libraries(openplayx PRIVATE openplayx-idl ${CMAKE_DL_LIBS})

kepler_install_components(openplayx IN_PROCESS
  "/com.openplayx.client.entry_point_factory")
