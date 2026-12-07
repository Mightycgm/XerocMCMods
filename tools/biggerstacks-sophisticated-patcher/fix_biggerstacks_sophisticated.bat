@echo off
setlocal
title BiggerStacks + Sophisticated Core/Storage Patcher (Forge 1.20.1)
cd /d "%~dp0"

echo ====================================================================
echo   BiggerStacks + Sophisticated Core/Storage Auto-Patcher
echo ====================================================================
echo Working directory: "%CD%"
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Add-Type -AssemblyName System.IO.Compression;" ^
  "Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
  "$dir = (Get-Location).Path;" ^
  "if (Test-Path (Join-Path $dir 'mods')) { $dir = Join-Path $dir 'mods' }" ^
  "Write-Host ('Scanning: ' + $dir);" ^
  "$jars = @(Get-ChildItem -Path $dir -Filter 'biggerstacks*.jar' -File);" ^
  "if ($jars.Count -eq 0) { Write-Warning 'No biggerstacks*.jar found in this folder or ./mods.'; exit 1 }" ^
  "foreach ($jar in $jars) {" ^
  "  Write-Host ('Found: ' + $jar.Name);" ^
  "  $bak = $jar.FullName + '.bak';" ^
  "  $tmp = $jar.FullName + '.tmp';" ^
  "  $zip = [System.IO.Compression.ZipFile]::Open($jar.FullName, [System.IO.Compression.ZipArchiveMode]::Read);" ^
  "  $entry = $zip.GetEntry('transformers/sophisticated_core.xml');" ^
  "  if ($null -eq $entry) { $zip.Dispose(); Write-Warning ('  [SKIP] transformers/sophisticated_core.xml not found in ' + $jar.Name); continue }" ^
  "  $sr = New-Object System.IO.StreamReader($entry.Open(), [System.Text.Encoding]::UTF8);" ^
  "  $xmlText = $sr.ReadToEnd(); $sr.Dispose(); $zip.Dispose();" ^
  "  [xml]$doc = $xmlText;" ^
  "  $changed = $false;" ^
  "  foreach ($cls in $doc.transformers.class) {" ^
  "    if ($cls.path -eq 'net.p3pp3rf1y.sophisticatedcore.client.gui.StorageScreenBase') {" ^
  "      $has = @($cls.method | Where-Object { $_.name -eq 'm_280092_' }).Count -gt 0;" ^
  "      if (-not $has) {" ^
  "        $m = $doc.CreateElement('method');" ^
  "        $m.SetAttribute('name', 'm_280092_');" ^
  "        $m.SetAttribute('transformer', 'replace64');" ^
  "        [void]$cls.PrependChild($m);" ^
  "        $changed = $true;" ^
  "      }" ^
  "    }" ^
  "    if ($cls.path -eq 'net.p3pp3rf1y.sophisticatedcore.upgrades.cooking.CookingLogic') {" ^
  "      foreach ($m in $cls.method) {" ^
  "        if ($m.name -eq 'canSmelt' -and -not $m.HasAttribute('desc')) {" ^
  "          $m.SetAttribute('desc', '(Lnet/minecraft/world/item/ItemStack;)Z');" ^
  "          $changed = $true;" ^
  "        }" ^
  "      }" ^
  "    }" ^
  "    if ($cls.path -eq 'net.p3pp3rf1y.sophisticatedcore.upgrades.stack.StackUpgradeItem') {" ^
  "      $has = @($cls.method | Where-Object { $_.name -eq 'getInventorySlotLimit' -and $_.desc -eq '(Lnet/p3pp3rf1y/sophisticatedcore/api/IStorageWrapper;D)I' }).Count -gt 0;" ^
  "      if (-not $has) {" ^
  "        $m = $doc.CreateElement('method');" ^
  "        $m.SetAttribute('name', 'getInventorySlotLimit');" ^
  "        $m.SetAttribute('transformer', 'replace64D');" ^
  "        $m.SetAttribute('desc', '(Lnet/p3pp3rf1y/sophisticatedcore/api/IStorageWrapper;D)I');" ^
  "        [void]$cls.AppendChild($m);" ^
  "        $changed = $true;" ^
  "      }" ^
  "    }" ^
  "  }" ^
  "  if (-not $changed) { Write-Host ('  [ALREADY PATCHED] ' + $jar.Name); continue }" ^
  "  if (-not (Test-Path $bak)) { Copy-Item -Path $jar.FullName -Destination $bak }" ^
  "  Copy-Item -Path $jar.FullName -Destination $tmp -Force;" ^
  "  $zout = [System.IO.Compression.ZipFile]::Open($tmp, [System.IO.Compression.ZipArchiveMode]::Update);" ^
  "  $old = $zout.GetEntry('transformers/sophisticated_core.xml');" ^
  "  if ($null -ne $old) { $old.Delete() }" ^
  "  $newEntry = $zout.CreateEntry('transformers/sophisticated_core.xml');" ^
  "  $sw = New-Object System.IO.StreamWriter($newEntry.Open(), (New-Object System.Text.UTF8Encoding($false)));" ^
  "  $xws = New-Object System.Xml.XmlWriterSettings; $xws.Indent = $true; $xws.OmitXmlDeclaration = $true;" ^
  "  $xw = [System.Xml.XmlWriter]::Create($sw, $xws);" ^
  "  $doc.Save($xw); $xw.Dispose(); $sw.Dispose(); $zout.Dispose();" ^
  "  Move-Item -Path $tmp -Destination $jar.FullName -Force;" ^
  "  Write-Host ('  [PATCHED] ' + $jar.Name + ' (backup: ' + [System.IO.Path]::GetFileName($bak) + ')');" ^
  "}"

echo.
pause
