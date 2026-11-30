param([Parameter(Mandatory=$true)][string] $LdcPath)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$mod = Join-Path $root 'mod'
$out = Join-Path $root 'build/ae7_104'
New-Item -ItemType Directory -Force -Path $out | Out-Null
$ldc = (Resolve-Path -LiteralPath $LdcPath).Path
$name = '!!!!!!!##$Save&LoadAcceleratorForSKSECosaves'
$dFiles = @(Get-ChildItem -Path $mod -Recurse -Filter '*.d' -File | Where-Object { $_.Name -notlike 'target_*' } | ForEach-Object FullName)
$dFiles += Join-Path $mod 'game/target_ae7_104.d'
$dObj = Join-Path $out ($name + '.obj')
& $ldc '-c' '-shared' '-betterC' '-mtriple=x86_64-windows-pc-msvc' '-mcpu=x86-64-v2' '-fvisibility=hidden' '-dip1000' '-boundscheck=off' '-enable-contracts=false' '-checkaction=halt' '-release' '-O3' "-I=$mod" "-of=$dObj" $dFiles
if ($LASTEXITCODE) { throw "LDC failed: $LASTEXITCODE" }
$cppObj = Join-Path $out 'exception_wrapper.obj'
& cl.exe /nologo /c /EHsc /GR- /Zl /O1 /W3 "/Fo$cppObj" (Join-Path $mod 'slack_mod/exception_wrapper.cpp')
if ($LASTEXITCODE) { throw "CL failed: $LASTEXITCODE" }
$res = Join-Path $out ($name + '.res')
& rc.exe /nologo /8 "/fo$res" (Join-Path $mod 'slack_mod/Save&LoadAcceleratorForSKSECosaves.rc')
if ($LASTEXITCODE) { throw "RC failed: $LASTEXITCODE" }
$dll = Join-Path $out ($name + '.dll')
$pdb = Join-Path $out ($name + '.pdb')
& link.exe /nologo /dll /nodefaultlib /largeaddressaware /entry:dllEntrypoint /opt:ref "/def:$(Join-Path $mod 'slack_mod/Save&LoadAcceleratorForSKSECosaves-SKSEPreloader.def')" "/out:$dll" "/pdb:$pdb" /debug:full $res $cppObj $dObj ntdll.lib kernel32.lib User32.lib Ole32.lib shell32.lib vcruntime.lib
if ($LASTEXITCODE) { throw "LINK failed: $LASTEXITCODE" }
Get-Item -LiteralPath $dll, $pdb | Select-Object Name,Length
