# The flutter-webos SDK reads these lists; it generates the rest of the build.
set(USER_APP_EXTRA_SRCS
  runner/main.cc
)

set(USER_APP_EXTRA_INCLUDE_DIRS
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${CMAKE_CURRENT_SOURCE_DIR}/runner
)
