cmake_minimum_required(VERSION 3.15)
project(runner LANGUAGES CXX)

include(${CMAKE_CURRENT_SOURCE_DIR}/flutter/ephemeral/webos_build.cmake)

# flutter-webos does not package Dart native assets, so the app brings its own
# libraries (tool/webos/build_native.sh). This has to follow the include above,
# whose install step clears the bundle first.
file(GLOB OPENPLAYX_NATIVE_LIBRARIES CONFIGURE_DEPENDS
  "${CMAKE_CURRENT_SOURCE_DIR}/../build/webos-native/lib/*.so")
install(FILES ${OPENPLAYX_NATIVE_LIBRARIES}
  DESTINATION "${INSTALL_BUNDLE_LIB_DIR}" COMPONENT Runtime)
