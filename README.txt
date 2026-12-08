SERENE - Native KSL starter project

Requirements:
- KSL SDK at: C:\Users\James\Downloads\ksl_sdk\ksl_sdk-master
- Game at: D:\SteamLibrary\steamapps\common\CarX Drift Racing Online
- Generated key at: D:\SteamLibrary\steamapps\common\CarX Drift Racing Online\kino\dev\serene_maykr.kmc
- Visual Studio Build Tools / MSBuild

Build:
1. Extract this folder to your Desktop, replacing the currently empty Serene_KSL_Project folder if desired.
2. Open PowerShell in the extracted Serene_KSL_Project folder.
3. Run:
   Set-ExecutionPolicy -Scope Process Bypass
   .\Build-Serene.ps1

The script builds Serene.dll, packages it with Maykr, and writes the packaged output to kino\mods.
It does not copy the old BepInEx compatibility DLL.
