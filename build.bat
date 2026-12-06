@echo off
chcp 65001 >nul
echo ==========================================
echo  CALCULADORA PORTATIL - BUILD WINDOWS
echo ==========================================
echo.

echo [1/4] Verificando Rust...
rustc --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Rust nao encontrado.
    echo Instale em: https://rustup.rs/
    echo Ou: winget install Rustlang.Rust
    pause
    exit /b 1
)
echo OK: Rust encontrado

echo.
echo [2/4] Verificando Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Node.js nao encontrado.
    echo Instale em: https://nodejs.org/
    echo Ou: winget install OpenJS.NodeJS
    pause
    exit /b 1
)
echo OK: Node.js encontrado

echo.
echo [3/4] Instalando dependencias...
npm install
if errorlevel 1 (
    echo ERRO: Falha ao instalar dependencias npm
    pause
    exit /b 1
)
echo OK: Dependencias instaladas

echo.
echo [4/4] Compilando executavel nativo...
echo (pode demorar alguns minutos na primeira vez)
npm run build
if errorlevel 1 (
    echo ERRO: Falha na compilacao
    pause
    exit /b 1
)

echo.
echo ==========================================
echo  BUILD CONCLUIDO COM SUCESSO!
echo ==========================================
echo.
echo O executavel esta em:
echo   src-tauri\target\release\calculadora-portatil.exe
echo.
echo Copie esse .exe para o pendrive e use em qualquer Windows.
echo.
pause