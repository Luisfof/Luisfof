@echo off
rem Liga o MORAA GO (se ainda nao estiver ligado) e abre no navegador.
title MORAA GO
cd /d "%~dp0"
if not exist node_modules call npm install --no-audit --no-fund
if not exist dist\index.html call npm run build
powershell -NoProfile -Command "if (Get-NetTCPConnection -LocalPort 8787 -State Listen -ErrorAction SilentlyContinue) { exit 0 } else { exit 1 }"
if errorlevel 1 start "MORAA GO - servidor (nao feche)" /min cmd /c "npm start"
echo  Aguardando o MORAA GO ligar...
powershell -NoProfile -Command "for ($i=0; $i -lt 60; $i++) { try { Invoke-WebRequest -UseBasicParsing http://localhost:8787/api/health -TimeoutSec 2 | Out-Null; exit 0 } catch { Start-Sleep -Milliseconds 500 } }; exit 1"
if errorlevel 1 (
  echo  O servidor nao respondeu. Abra a janela "MORAA GO - servidor" para ver o erro.
  pause
  exit /b 1
)
start "" http://localhost:8787
exit /b 0
