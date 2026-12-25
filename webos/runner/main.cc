#include <dlfcn.h>
#include <flutter_window.h>
#include <stdlib.h>
#include <unistd.h>

#include <climits>
#include <iostream>
#include <string>

#include "flutter/generated_plugin_registrant.h"

namespace {

class App : public FlutterWindow {
 public:
  bool OnCreate() override {
    if (!FlutterWindow::OnCreate()) return false;
    RegisterPlugins(GetRegistrar());
    return true;
  }
};

std::string LibraryDirectory() {
  char path[PATH_MAX];
  const ssize_t length = readlink("/proc/self/exe", path, sizeof(path));
  if (length <= 0 || length == sizeof(path)) return "lib/";
  const std::string executable(path, length);
  return executable.substr(0, executable.rfind('/') + 1) + "lib/";
}

void SetLibraryPath(const std::string& directory, const char* variable,
                    const char* filename) {
  const std::string path = directory + filename;
  if (access(path.c_str(), R_OK) == 0) setenv(variable, path.c_str(), 0);
}

// package:sqlite3 binds to a Dart native asset, which flutter-webos leaves
// out. Dart then looks the symbols up in the process, so load them globally.
void LoadSqlite(const std::string& directory) {
  const std::string path = directory + "libsqlite3.so";
  void* sqlite = dlopen(path.c_str(), RTLD_NOW | RTLD_GLOBAL);
  if (sqlite == nullptr) {
    const char* error = dlerror();
    std::cerr << "Could not load SQLite: " << (error ? error : path)
              << std::endl;
  } else if (dlsym(sqlite, "sqlite3_open_v2") !=
             dlsym(RTLD_DEFAULT, "sqlite3_open_v2")) {
    // A system library that links SQLite would come first in the lookup.
    std::cerr << "The system's SQLite hides the bundled one" << std::endl;
  }
}

}  // namespace

int main(int argc, char** argv) {
  const std::string libraries = LibraryDirectory();
  LoadSqlite(libraries);
  SetLibraryPath(libraries, "OPX_FFMPEG_LIBRARY", "libopenplayx_ffmpeg.so");
  SetLibraryPath(libraries, "OPX_WHISPER_LIBRARY", "libopenplayx_whisper.so");
  SetLibraryPath(libraries, "OPX_REMOTE_LIBRARY", "libopenplayx_remote.so");
  App app;
  return app.Run(argc, argv);
}
