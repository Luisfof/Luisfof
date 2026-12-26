@echo off
rem Abre um endereco HTTPS temporario para acessar o MORAA GO pelo celular.
title MORAA GO - Acesso pelo celular (feche esta janela para encerrar)
cd /d "%~dp0"
call "%~dp0INICIAR.cmd"
echo.
echo  ------------------------------------------------------------------
echo   Procure abaixo a linha com https://....trycloudflare.com
echo   Abra esse endereco no navegador do celular.
echo   No Android: menu do navegador - "Instalar app".
echo.
echo   ATENCAO: o endereco e PUBLICO e muda cada vez que esta janela e
echo   aberta. Feche esta janela para tirar o site do ar na internet.
echo  ------------------------------------------------------------------
echo.
call npx --yes cloudflared tunnel --url http://localhost:8787
pause
