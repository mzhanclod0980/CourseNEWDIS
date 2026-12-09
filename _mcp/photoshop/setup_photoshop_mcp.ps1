# Установка Photoshop MCP (photoshop-mcp-server 0.1.14, MIT, github.com/loonghao/photoshop-python-api-mcp-server)
# Запуск из корня репозитория:
#   powershell -ExecutionPolicy Bypass -File _mcp\photoshop\setup_photoshop_mcp.ps1
# Что делает:
#   1) находит Python 3.10-3.14;
#   2) создаёт .venv-ps в корне репозитория и ставит пакет ОФЛАЙН из _mcp\photoshop\wheels (если не вышло - из PyPI);
#   3) пишет .mcp.json в корень и в Цветочный_магазин\ (абсолютный путь к серверу на этом ПК);
#   4) проверяет, что Photoshop открывается из Python (COM).
# После этого: начать НОВУЮ сессию Claude в папке репозитория (или в Цветочный_магазин) - появится MCP "photoshop".

$ErrorActionPreference = 'Stop'
$Here   = Split-Path -Parent $MyInvocation.MyCommand.Path
$Repo   = (Resolve-Path (Join-Path $Here '..\..')).Path
$Wheels = Join-Path $Here 'wheels'
$Venv   = Join-Path $Repo '.venv-ps'
$VenvPy = Join-Path $Venv 'Scripts\python.exe'
$Server = Join-Path $Venv 'Scripts\photoshop-mcp-server.exe'

function Test-Py($exe, $pyArgs) {
    try {
        $out = & $exe @pyArgs -c "import sys; v=sys.version_info[:2]; print('OK' if (3,10)<=v<(3,15) else 'BAD', sys.executable)" 2>$null
        if ($LASTEXITCODE -eq 0 -and $out -match '^OK (.+)$') { return $Matches[1].Trim() }
    } catch {}
    return $null
}

Write-Host "== 1. Поиск Python 3.10-3.14"
$PyExe = $null
foreach ($c in @(@('py', @('-3.13')), @('py', @('-3.12')), @('py', @('-3.11')), @('py', @('-3.10')), @('py', @('-3.14')), @('python', @()), @('python3', @()))) {
    $PyExe = Test-Py $c[0] $c[1]
    if ($PyExe) { break }
}
if (-not $PyExe) {
    Write-Host "Python 3.10-3.14 не найден. Поставить:  winget install -e --id Python.Python.3.12  и запустить скрипт снова." -ForegroundColor Red
    exit 1
}
Write-Host "   $PyExe"

Write-Host "== 2. Виртуальное окружение $Venv"
if (-not (Test-Path $VenvPy)) { & $PyExe -m venv $Venv; if ($LASTEXITCODE -ne 0) { throw "venv не создан" } }
& $VenvPy -m pip install --no-index --find-links $Wheels "photoshop-mcp-server==0.1.14" pywin32
if ($LASTEXITCODE -ne 0) {
    Write-Host "   офлайн-установка не прошла, ставлю из PyPI..." -ForegroundColor Yellow
    & $VenvPy -m pip install "photoshop-mcp-server==0.1.14" pywin32
    if ($LASTEXITCODE -ne 0) { throw "pip install не прошёл" }
}
if (-not (Test-Path $Server)) { throw "не найден $Server" }

Write-Host "== 3. Конфиги .mcp.json"
$cfg = [ordered]@{ mcpServers = [ordered]@{ photoshop = [ordered]@{ command = $Server; args = @(); env = [ordered]@{ PS_MCP_LOG_LEVEL = 'WARNING' } } } }
$json = $cfg | ConvertTo-Json -Depth 6
$utf8 = New-Object System.Text.UTF8Encoding $false
foreach ($dir in @($Repo, (Join-Path $Repo 'Цветочный_магазин'))) {
    if (Test-Path $dir) {
        $p = Join-Path $dir '.mcp.json'
        [System.IO.File]::WriteAllText($p, $json, $utf8)
        Write-Host "   $p"
    }
}

Write-Host "== 4. Проверка Photoshop через COM (Photoshop запустится, если закрыт)"
& $VenvPy -c "import win32com.client as w; a=w.Dispatch('Photoshop.Application'); print('   Photoshop', a.Version, '- OK')"
if ($LASTEXITCODE -ne 0) {
    Write-Host "   Photoshop не отвечает по COM. Проверить, что Photoshop установлен и хоть раз запускался вручную (вход в Adobe ID)." -ForegroundColor Red
    exit 2
}

Write-Host ""
Write-Host "Готово. Начните НОВУЮ сессию Claude в этой папке - инструменты MCP 'photoshop' (photoshop_execute_jsx и др.) появятся." -ForegroundColor Green
