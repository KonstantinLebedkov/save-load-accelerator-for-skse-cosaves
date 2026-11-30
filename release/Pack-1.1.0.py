"""Package the built Skyrim 1.7.104 DLL with the release metadata.

Run from any directory with Python 3. The ZIP's file contents match the
published v1.1.0 archive; ZIP timestamps and compression may differ.
"""

from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import sys


repo = Path(__file__).resolve().parents[1]
release = Path(__file__).resolve().parent
name = "!!!!!!!##$Save&LoadAcceleratorForSKSECosaves.dll"
dll = repo / "build" / "ae7_104" / name
if not dll.is_file():
    sys.exit(f"Build the DLL first: {dll}")

output = repo / "release" / "Fix - SLACK (Startup crash fix)-1.1.0.zip"
files = {
    f"SKSE/Plugins/{name}": dll,
    "fomod/info.xml": release / "package" / "fomod" / "info.xml",
    "fomod/ModuleConfig.xml": release / "package" / "fomod" / "ModuleConfig.xml",
    "vortex_override_instructions.json": release / "package" / "vortex_override_instructions.json",
    "fomod/header.png": release / "package" / "fomod" / "header.png",
}

with ZipFile(output, "w", compression=ZIP_DEFLATED, compresslevel=9) as archive:
    for destination, source in files.items():
        archive.write(source, destination)

print(output)
