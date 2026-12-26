@echo off
rem Instala o MORAA GO neste computador e cria os atalhos na Area de Trabalho.
title MORAA GO - Instalacao
cd /d "%~dp0"
where node >nul 2>&1
if errorlevel 1 (
  echo.
  echo  Node.js nao foi encontrado. Instale a versao LTS em https://nodejs.org e rode este arquivo de novo.
  pause
  exit /b 1
)
echo  [1/3] Instalando dependencias...
call npm install --no-audit --no-fund
if errorlevel 1 goto erro
echo  [2/3] Compilando o site...
call npm run build
if errorlevel 1 goto erro
echo  [3/3] Criando atalhos na Area de Trabalho...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\criar-atalhos.ps1"
if errorlevel 1 goto erro
echo.
echo  Pronto. Use o atalho "MORAA GO" na Area de Trabalho.
pause
exit /b 0
:erro
echo.
echo  A instalacao falhou. Veja a mensagem acima.
pause
exit /b 1
