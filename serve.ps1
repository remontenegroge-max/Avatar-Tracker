<#
.SYNOPSIS
    Inicia un servidor local para Avatar Tracker

.DESCRIPTION
    Usa Python, Node (npx serve), o PHP para servir la carpeta actual.
    Abre automáticamente el navegador en la URL correcta.

.PARAMETER Port
    Puerto a usar (default: 8080)

.PARAMETER Open
    Abrir navegador automáticamente (default: $true)

.EXAMPLE
    .\serve.ps1
    .\serve.ps1 -Port 3000
    .\serve.ps1 -Open:$false
#>

param(
    [int]$Port = 8080,
    [switch]$NoOpen
)

$Path = $PSScriptRoot
$OpenBrowser = -not $NoOpen

Write-Host "🎭 Avatar Tracker - Servidor Local" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Directorio: $Path" -ForegroundColor Gray

# Verificar index.html
if (-not (Test-Path "$Path\index.html")) {
    Write-Error "❌ No se encuentra index.html en $Path"
    exit 1
}

# Función para probar si puerto está libre
function Test-Port {
    param([int]$Port)
    try {
        $listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::IPv6Any, $Port)
        $listener.Start()
        $listener.Stop()
        return $true
    } catch {
        return $false
    }
}

# Buscar puerto disponible
$originalPort = $Port
while (-not (Test-Port $Port)) {
    Write-Warning "Puerto $Port ocupado, probando $($Port + 1)..."
    $Port++
    if ($Port -gt $originalPort + 100) {
        Write-Error "No se encontró puerto libre"
        exit 1
    }
}

$Url = "http://localhost:$Port"
Write-Host "✅ Puerto $Port disponible" -ForegroundColor Green
Write-Host "🌐 URL: $Url" -ForegroundColor Cyan

# Intentar servir con diferentes opciones
$served = $false

# Opción 1: Python 3 (http.server)
if (-not $served) {
    $python = Get-Command python -ErrorAction SilentlyContinue
    if (-not $python) { $python = Get-Command python3 -ErrorAction SilentlyContinue }
    if (-not $python) { $python = Get-Command py -ErrorAction SilentlyContinue }
    
    if ($python) {
        Write-Host "🐍 Usando Python ($($python.Source))" -ForegroundColor Yellow
        if ($OpenBrowser) {
            Start-Process "cmd" -ArgumentList "/c start $Url" -WindowStyle Hidden
        }
        Set-Location $Path
        & $python.Source -m http.server $Port
        $served = $true
    }
}

# Opción 2: Node.js (npx serve)
if (-not $served) {
    $npx = Get-Command npx -ErrorAction SilentlyContinue
    if ($npx) {
        Write-Host "📦 Usando npx serve" -ForegroundColor Yellow
        if ($OpenBrowser) {
            Start-Process "cmd" -ArgumentList "/c start $Url" -WindowStyle Hidden
        }
        Set-Location $Path
        & $npx.Source serve -p $Port -s .
        $served = $true
    }
}

# Opción 3: PHP (built-in server)
if (-not $served) {
    $php = Get-Command php -ErrorAction SilentlyContinue
    if ($php) {
        Write-Host "🐘 Usando PHP" -ForegroundColor Yellow
        if ($OpenBrowser) {
            Start-Process "cmd" -ArgumentList "/c start $Url" -WindowStyle Hidden
        }
        Set-Location $Path
        & $php.Source -S "localhost:$Port"
        $served = $true
    }
}

# Opción 4: .NET (dotnet serve - si está instalado como tool)
if (-not $served) {
    $dotnet = Get-Command dotnet -ErrorAction SilentlyContinue
    if ($dotnet) {
        # Verificar si dotnet-serve está instalado
        $tools = dotnet tool list -g 2>$null
        if ($tools -match "dotnet-serve") {
            Write-Host "🔷 Usando dotnet serve" -ForegroundColor Yellow
            if ($OpenBrowser) {
                Start-Process "cmd" -ArgumentList "/c start $Url" -WindowStyle Hidden
            }
            Set-Location $Path
            dotnet serve -p $Port -d .
            $served = $true
        }
    }
}

if (-not $served) {
    Write-Error "
❌ No se encontró ningún servidor HTTP disponible.

Instala uno de estos:
  • Python:   https://python.org/downloads
  • Node.js:  https://nodejs.org (incluye npx)
  • PHP:      https://php.net/downloads
  • .NET:     dotnet tool install -g dotnet-serve

O abre index.html directamente en tu navegador (algunas funciones CORS no funcionarán).
"
    exit 1
}