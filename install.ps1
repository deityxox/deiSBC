# deity's SBC Solver — kur / güncelle
#   irm https://github.com/<sürüm-deposu>/releases/latest/download/install.ps1 | iex
# GitHub'daki son sürümün zip'ini indirir ve %LOCALAPPDATA%\deiSBC klasörüne açar.
# Klasör hep aynı kalır: Chrome eklentiyi aynı kimlikle tanır, ayarlar ve geçmiş korunur.

$ErrorActionPreference = 'Stop'
$Repo  = 'deityxox/deiSBC'            # release.ps1 bunu yayın sırasında doldurur
$Asset = 'dei-sbcsolver.zip'      # release.ps1 doldurur (update.json "asset")
$Dest  = Join-Path $env:LOCALAPPDATA 'deiSBC'

if ($Repo -like '*__REPO__*' -or $Asset -like '*__ASSET__*') { throw 'Bu betik doğrudan değil, Release'' içindeki kopyasıyla çalıştırılmalı.' }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host "deity's SBC Solver: son sürüm aranıyor ($Repo)..." -ForegroundColor Cyan
$rel = Invoke-RestMethod "https://api.github.com/repos/$Repo/releases/latest" -Headers @{ 'User-Agent' = 'sbc-solver-installer' }
$zip = $rel.assets | Where-Object { $_.name -eq $Asset } | Select-Object -First 1
if (-not $zip) { throw "Sürüm $($rel.tag_name) içinde $Asset bulunamadı." }

$old = $null
$manifest = Join-Path $Dest 'manifest.json'
if (Test-Path $manifest) { $old = (Get-Content $manifest -Raw | ConvertFrom-Json).version }

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("sbcx-" + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
  $file = Join-Path $tmp $Asset
  Write-Host "İndiriliyor: $($rel.tag_name)" -ForegroundColor Cyan
  Invoke-WebRequest $zip.browser_download_url -OutFile $file -UseBasicParsing
  $out = Join-Path $tmp 'x'
  Expand-Archive $file -DestinationPath $out -Force
  # zip bir üst klasör içeriyorsa onun içine gir
  $src = $out
  if (-not (Test-Path (Join-Path $src 'manifest.json'))) {
    $inner = Get-ChildItem $out -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'manifest.json') } | Select-Object -First 1
    if (-not $inner) { throw 'Zip içinde manifest.json yok.' }
    $src = $inner.FullName
  }
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  # klasörü yeni sürümle birebir eşitle (eski sürümde kalan dosyalar silinir)
  robocopy $src $Dest /MIR /NFL /NDL /NJH /NJS /NP | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "Dosyalar kopyalanamadı (robocopy $LASTEXITCODE)." }
} finally {
  Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}

# tek tıkla güncelleme için güncelleyiciyi Chrome'a tanıt (yalnızca HKCU, yönetici izni gerekmez)
& (Join-Path $Dest 'native\register.ps1')

$new = (Get-Content $manifest -Raw | ConvertFrom-Json).version
if ($old) {
  Write-Host "Güncellendi: $old -> $new" -ForegroundColor Green
  Write-Host 'Eklenti birkaç saniye içinde kendini yeniler. Bundan sonraki güncellemeler panelden tek tıkla yapılır.'
} else {
  Write-Host "Kuruldu: $new  ->  $Dest" -ForegroundColor Green
  Write-Host 'Son adım (bir kez):'
  Write-Host '  1. Chrome''da chrome://extensions sayfasını açın, sağ üstten "Geliştirici modu"nu açın'
  Write-Host '  2. "Paketlenmemiş öğe yükle" -> aşağıdaki klasörü seçin:'
  Write-Host "     $Dest" -ForegroundColor Yellow
  try { Set-Clipboard -Value $Dest; Write-Host '     (klasör yolu panoya kopyalandı: klasör seçme penceresinin adres çubuğuna Ctrl+V)' } catch { }
  # Chrome ilk eklemeyi güvenlik gereği kullanıcıya bırakıyor; en azından doğru sayfayı açalım
  $chrome = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
  if ($chrome) { Start-Process $chrome 'chrome://extensions'; Write-Host '  (chrome://extensions sayfası açıldı)' }
}
