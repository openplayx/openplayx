using System;
using System.IO;
using System.Runtime.InteropServices;
using Tizen.Flutter.Embedding;

namespace Runner
{
    public class App : FlutterApplication
    {
        protected override void OnCreate()
        {
            base.OnCreate();

            GeneratedPluginRegistrant.RegisterPlugins(this);
        }

        [DllImport("libc.so.6", EntryPoint = "setenv")]
        private static extern int SetEnvironment(string name, string path, int overwrite);

        private static void SetLibraryPath(string directory, string variable, string filename)
        {
            string path = Path.Combine(directory, filename);
            if (File.Exists(path)) SetEnvironment(variable, path, 0);
        }

        static void Main(string[] args)
        {
            string libraryDirectory = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "lib"));
            SetLibraryPath(libraryDirectory, "OPX_FFMPEG_LIBRARY", "libopenplayx_ffmpeg.so");
            SetLibraryPath(libraryDirectory, "OPX_WHISPER_LIBRARY", "libopenplayx_whisper.so");
            SetLibraryPath(libraryDirectory, "OPX_REMOTE_LIBRARY", "libopenplayx_remote.so");
            var app = new App();
            app.Run(args);
        }
    }
}
