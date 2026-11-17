# GONAIM Studio (BETA) - one-line online installer for Windows
#
#   Open PowerShell and paste:
#     irm https://github.com/PixlBit/gonaim-studio-install/releases/latest/download/install.ps1 | iex
#
# What it does: downloads the small setup bundle of the latest release (checked against its sha256), unpacks it into
# %LOCALAPPDATA%\GONAIM Studio Setup and opens GONAIM Studio Setup. Setup then downloads everything else from the
# official sources: the GONAIM library, ffmpeg, Node.js, Python, PyTorch, ComfyUI and the AI models.
# (This file is plain ASCII on purpose: it is read straight from the web.)
& {
  param([string]$Base = $env:GONAIM_RELEASE_BASE)
  $ErrorActionPreference = "Stop"
  $ProgressPreference = "SilentlyContinue"
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  if (-not $Base) { $Base = "https://github.com/PixlBit/gonaim-studio-install/releases/latest/download" }
  $Base = $Base.TrimEnd("/")
  Write-Host ""
  Write-Host "  GONAIM STUDIO  " -ForegroundColor Magenta -NoNewline; Write-Host " BETA " -BackgroundColor Magenta -ForegroundColor Black -NoNewline; Write-Host "  online installer" -ForegroundColor Gray
  Write-Host ""
  if (-not [Environment]::Is64BitOperatingSystem -or [Environment]::OSVersion.Version.Build -lt 19041) { throw "GONAIM Studio needs 64-bit Windows 10 (2004) or newer." }

  Write-Host "  - reading the latest release ..." -ForegroundColor Gray
  $wc = New-Object Net.WebClient; $wc.Headers.Add("User-Agent", "GONAIM-Studio-Installer"); $wc.Encoding = [Text.Encoding]::UTF8
  $rel = $wc.DownloadString("$Base/release.json") | ConvertFrom-Json
  if (-not $rel.setup) { throw "release.json has no setup bundle." }
  Write-Host ("  - GONAIM Studio " + $rel.version + "  (" + $rel.channel + ")") -ForegroundColor Gray

  # locked release: the password opens it (checked here, before anything big is downloaded)
  $key = $null
  if ($rel.lock) {
    $saltB = [byte[]]::new($rel.lock.salt.Length / 2); for ($i = 0; $i -lt $saltB.Length; $i++) { $saltB[$i] = [Convert]::ToByte($rel.lock.salt.Substring($i * 2, 2), 16) }
    for ($try = 1; -not $key; $try++) {
      if ($env:GONAIM_TEST_PASSWORD) { $pw = $env:GONAIM_TEST_PASSWORD } else {
        $sec = Read-Host "  GONAIM Studio password" -AsSecureString
        $pw = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec)) }
      $kdf = New-Object Security.Cryptography.Rfc2898DeriveBytes($pw, $saltB, [int]$rel.lock.iterations, [Security.Cryptography.HashAlgorithmName]::SHA256); $k = $kdf.GetBytes(64); $kdf.Dispose(); $pw = $null
      $h = New-Object Security.Cryptography.HMACSHA256(, [byte[]]$k[32..63]); $chk = -join ($h.ComputeHash([Text.Encoding]::ASCII.GetBytes("GONAIM-STUDIO-UNLOCK")) | ForEach-Object { $_.ToString("x2") }); $h.Dispose()
      if ($chk -eq [string]$rel.lock.check) { $key = $k; Write-Host "  - password OK" -ForegroundColor Green }
      else { Write-Host "  - wrong password" -ForegroundColor Red; if ($try -ge 3 -or $env:GONAIM_TEST_PASSWORD) { throw "Wrong password." } }
    }
  }
  $dir = Join-Path $env:LOCALAPPDATA ("GONAIM Studio Setup\" + $rel.version)
  New-Item -ItemType Directory -Force $dir | Out-Null
  $zip = Join-Path $dir $rel.setup.file
  $have = (Test-Path $zip) -and ((Get-Item $zip).Length -eq [int64]$rel.setup.size) -and ((Get-FileHash $zip -Algorithm SHA256).Hash.ToLower() -eq [string]$rel.setup.sha256)
  if (-not $have) {
    Write-Host ("  - downloading the setup bundle (" + [math]::Round($rel.setup.size / 1MB) + " MB) ...") -ForegroundColor Gray
    $wc.DownloadFile("$Base/" + $rel.setup.file, $zip)
    if ((Get-FileHash $zip -Algorithm SHA256).Hash.ToLower() -ne [string]$rel.setup.sha256) { Remove-Item $zip -Force; throw "The setup bundle does not match its published sha256 - run the command again." }
  }
  if ($key) {
    # unlock: HMAC first (wrong key / damaged file is refused), then AES-256-CBC
    Write-Host "  - unlocking ..." -ForegroundColor Gray
    $plain = $zip -replace "\.locked$", ""; $fi = [IO.File]::OpenRead($zip)
    try {
      $body = $fi.Length - 32; $mac = New-Object Security.Cryptography.HMACSHA256(, [byte[]]$key[32..63]); $buf = New-Object byte[] (4MB); $left = $body
      while ($left -gt 0) { $n = $fi.Read($buf, 0, [int][math]::Min($buf.Length, $left)); [void]$mac.TransformBlock($buf, 0, $n, $null, 0); $left -= $n }
      [void]$mac.TransformFinalBlock((New-Object byte[] 0), 0, 0); $tag = New-Object byte[] 32; [void]$fi.Read($tag, 0, 32)
      for ($i = 0; $i -lt 32; $i++) { if ($tag[$i] -ne $mac.Hash[$i]) { throw "The setup bundle could not be unlocked (damaged download?) - run the command again." } }
      $iv = New-Object byte[] 16; $fi.Position = 7; [void]$fi.Read($iv, 0, 16)
      $aes = [Security.Cryptography.Aes]::Create(); $aes.Key = [byte[]]$key[0..31]; $aes.IV = $iv
      $fo = [IO.File]::Open($plain, "Create", "Write", "None"); $cs = New-Object Security.Cryptography.CryptoStream($fo, $aes.CreateDecryptor(), "Write")
      $fi.Position = 23; $left = $body - 23
      while ($left -gt 0) { $n = $fi.Read($buf, 0, [int][math]::Min($buf.Length, $left)); $cs.Write($buf, 0, $n); $left -= $n }
      $cs.FlushFinalBlock(); $fo.Close(); $aes.Dispose()
    } finally { $fi.Close() }
    $zip = $plain
    Add-Type -AssemblyName System.Security
    [IO.File]::WriteAllBytes((Join-Path $dir "unlock.bin"), [Security.Cryptography.ProtectedData]::Protect($key, $null, "CurrentUser"))
  }
  Write-Host "  - unpacking ..." -ForegroundColor Gray
  $app = Join-Path $dir "app"
  if (Test-Path $app) { Remove-Item $app -Recurse -Force }
  New-Item -ItemType Directory -Force $app | Out-Null
  & (Join-Path $env:SystemRoot "System32\tar.exe") -xmf $zip -C $app
  if ($LASTEXITCODE -ne 0) { throw "Could not unpack the setup bundle." }
  if ($key) { Remove-Item $zip -Force -ErrorAction SilentlyContinue }
  $exe = Join-Path $app "GONAIM Studio Setup.exe"
  if (-not (Test-Path $exe)) { throw "GONAIM Studio Setup.exe is missing from the bundle." }
  if ($env:GONAIM_NO_LAUNCH) { Write-Host ("  - ready (test mode, not opened): " + $exe); return }
  Write-Host "  - opening GONAIM Studio Setup (Windows asks for Administrator once) ..." -ForegroundColor Green
  Start-Process $exe
  Write-Host ""
  Write-Host "  In Setup press  DOWNLOAD EVERYTHING  - or pick what you want." -ForegroundColor White
  Write-Host ""
}
