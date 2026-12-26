@echo off
rem Desliga o servidor do MORAA GO e o acesso pelo celular.
title MORAA GO - Parar
powershell -NoProfile -Command "$c = Get-NetTCPConnection -LocalPort 8787 -State Listen -ErrorAction SilentlyContinue; if ($c) { $c.OwningProcess | Select-Object -Unique | ForEach-Object { Stop-Process -Id $_ -Force }; 'Servidor desligado.' } else { 'O servidor ja estava desligado.' }; $t = Get-Process cloudflared -ErrorAction SilentlyContinue; if ($t) { $t | Stop-Process -Force; 'Acesso pelo celular encerrado.' }"
timeout /t 3 >nul
