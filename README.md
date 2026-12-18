# Batch Video Studio 2.0 (Native Windows)

Native Windows batch video replacement application built with C# / WPF on .NET 10. It preserves the upper portion of each source video and replaces the lower region with a user-provided clip.

See [README_FA.md](README_FA.md) for Persian usage instructions, Ctrl-per-video editing, performance notes, and GitHub Actions installer steps.

## Build

```powershell
dotnet restore BatchVideoStudio.sln
dotnet test tests/BatchVideoStudio.Core.Tests/BatchVideoStudio.Core.Tests.csproj -c Release
dotnet publish src/BatchVideoStudio.App/BatchVideoStudio.App.csproj -c Release -r win-x64 --self-contained true -o artifacts/publish
```

Place `ffmpeg.exe` and `ffprobe.exe` in `artifacts/publish/tools/` before running the published app. GitHub Actions downloads these tools, packages the app, and creates an Inno Setup installer.
