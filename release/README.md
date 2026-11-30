# Unofficial startup handle fix for S.L.A.C.K. 1.5.2

This branch starts from upstream tag `v1.5.2` (`52d8824485a6a2a3399125a0b0580aae45033c70`). The only source-code change is in `mod/slack_mod/setup.d`: when SKSE loads a plugin, the patch finds its entry by the stable `internalHandle` instead of treating that handle as a position in SKSE's loaded-plugin vector. A rejected plugin can leave holes in the handle sequence while SKSE compacts the vector.

The published patch replaces only the `ae7_104` DLL. It requires the original S.L.A.C.K. 1.5.2 installation and its dependencies. The original INI and other files stay with the original mod. Release metadata and the banner used by the published ZIP are in `release/package/`.

## Build

Build requirements used for the release were LDC 1.43.0 and MSVC 14.51.36231 in a Visual Studio Developer PowerShell environment. From the repository root, run:

```powershell
./release/Build-1.7.104.ps1 -LdcPath 'C:/path/to/ldc2.exe'
python ./release/Pack-1.1.0.py
```

The build script selects `mod/game/target_ae7_104.d` and writes the DLL to `build/ae7_104/`. The package script combines that DLL with the committed FOMOD and Vortex metadata. ZIP timestamps and compression may differ from the published archive; compare the files inside the archive.

Published Nexus file: https://www.nexusmods.com/skyrimspecialedition/mods/201184?tab=files (file ID `847729`). For artifact identification, its ZIP SHA-256 is `1CD5C39B87BF652A0B7B61E4EC1A628EF05A030E05347A945BA966A5C987DDB5`; the release DLL SHA-256 is `2D73C4DA0D9D1D769D445638B9989F27AE35F23DB6EF904B38439D4B0157C83F`. These hashes identify the published files and are not compatibility checks.

The original project states that its code is available under the BSD Zero Clause License unless otherwise specified. Original S.L.A.C.K. by just-harry / UnjustHarry; this unofficial patch by EvilCreator. No endorsement by the original author is implied.
