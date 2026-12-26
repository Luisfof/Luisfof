# Cria os atalhos do MORAA GO na Area de Trabalho (nao altera mais nada no computador).
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$area = [Environment]::GetFolderPath('Desktop')
$icone = Join-Path $raiz 'public\icons\moraa.ico'
$sh = New-Object -ComObject WScript.Shell
$atalhos = @(
  @{ Nome = 'MORAA GO'; Alvo = 'INICIAR.cmd'; Desc = 'Liga o MORAA GO e abre no navegador'; Janela = 7 },
  @{ Nome = 'MORAA GO - Abrir no celular'; Alvo = 'CELULAR.cmd'; Desc = 'Gera um endereco HTTPS temporario para o celular'; Janela = 1 },
  @{ Nome = 'MORAA GO - Desligar'; Alvo = 'PARAR.cmd'; Desc = 'Desliga o servidor e o acesso pelo celular'; Janela = 7 }
)
foreach ($a in $atalhos) {
  $lnk = $sh.CreateShortcut((Join-Path $area ($a.Nome + '.lnk')))
  $lnk.TargetPath = Join-Path $raiz $a.Alvo
  $lnk.WorkingDirectory = $raiz
  $lnk.IconLocation = "$icone,0"
  $lnk.Description = $a.Desc
  $lnk.WindowStyle = $a.Janela
  $lnk.Save()
  Write-Host "  Atalho criado: $($a.Nome)"
}
