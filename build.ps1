# Calculadora Portátil - Build Script (PowerShell)
# Execute: clique com botão direito -> "Executar com PowerShell"
# Ou no terminal: .\build.ps1

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  CALCULADORA PORTÁTIL - BUILD WINDOWS" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

function Check-Command($cmd, $name, $installUrl, $wingetId) {
    Write-Host "[verificando] $name..." -NoNewline
    try {
        & $cmd --version 2>$null | Out-Null
        Write-Host " OK" -ForegroundColor Green
        return $true
    } catch {
        Write-Host " NÃO ENCONTRADO" -ForegroundColor Red
        Write-Host "  Instale: $installUrl" -ForegroundColor Yellow
        if ($wingetId) { Write-Host "  Ou: winget install $wingetId" -ForegroundColor Yellow }
        return $false
    }
}

$ok = $true
$ok = Check-Command "rustc" "Rust" "https://rustup.rs/" "Rustlang.Rust" -and $ok
$ok = Check-Command "node" "Node.js" "https://nodejs.org/" "OpenJS.NodeJS" -and $ok
$ok = Check-Command "cargo" "Cargo (vem com Rust)" "" "" -and $ok

if (-not $ok) {
    Write-Host ""
    Write-Host "Instale os itens acima, REINICIE O PC, e rode este script novamente." -ForegroundColor Red
    Read-Host "Pressione Enter para sair"
    exit 1
}

Write-Host ""
Write-Host "[3/4] Instalando dependências npm..." -ForegroundColor Cyan
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO: Falha no npm install" -ForegroundColor Red
    Read-Host "Pressione Enter para sair"
    exit 1
}
Write-Host "OK: Dependências instaladas" -ForegroundColor Green

Write-Host ""
Write-Host "[4/4] Compilando executável nativo..." -ForegroundColor Cyan
Write-Host "(pode demorar alguns minutos na primeira vez)" -ForegroundColor Gray
npm run build
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO: Falha na compilação" -ForegroundColor Red
    Read-Host "Pressione Enter para sair"
    exit 1
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  BUILD CONCLUÍDO COM SUCESSO!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "O executável está em:" -ForegroundColor Yellow
Write-Host "  src-tauri\target\release\calculadora-portatil.exe" -ForegroundColor White
Write-Host ""
Write-Host "Copie esse .exe para o pendrive e use em qualquer Windows." -ForegroundColor Gray
Write-Host ""
Read-Host "Pressione Enter para sair"