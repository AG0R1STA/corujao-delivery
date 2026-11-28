@echo off
title Corujao Delivery - Administracao
color 0B
cd /d "%~dp0"

echo ========================================
echo   CORUJAO DELIVERY - PAINEL ADMIN
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Node.js nao encontrado!
    echo Baixe e instale em: https://nodejs.org
    pause
    exit /b 1
)

echo Verificando dependencias...
if not exist "node_modules\leaflet" (
    echo Instalando pacotes - pode demorar na primeira vez...
    call npm install
    if errorlevel 1 (
        echo Falha no npm install.
        echo Tente abrir o terminal nesta pasta e digitar: npm install
        pause
        exit /b 1
    )
)

echo.
echo Iniciando servidor...
start "API Corujao" /min cmd /c "npm run server"
timeout /t 3 /nobreak >nul

echo Iniciando painel...
start "Site Admin" /min cmd /c "npm run dev"
timeout /t 6 /nobreak >nul

echo Abrindo o painel admin...
start "" "http://localhost:5173/admin"

echo.
echo ========================================
echo  Admin: http://localhost:5173/admin
echo  Senha: 1234
echo  NAO FECHE esta janela enquanto usar.
echo ========================================
pause
