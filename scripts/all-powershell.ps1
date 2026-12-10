# Para a execução caso ocorra algum erro
$ErrorActionPreference = "Stop"

Write-Host "A iniciar a execução no Windows 11..." -ForegroundColor Cyan

# Um script chamado com & que termina com 'exit 1' não interrompe este script;
# o código de saída fica em $LASTEXITCODE e tem de ser verificado.
Write-Host "-> A executar compilestub-powershell..."
& "$PSScriptRoot\compilestub-powershell.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERRO] O compilestub-powershell falhou (código $LASTEXITCODE)." -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "-> A executar jcompile-powershell..."
& "$PSScriptRoot\jcompile-powershell.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERRO] O jcompile-powershell falhou (código $LASTEXITCODE)." -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "-> A executar renew-ext-powershell..."
& "$PSScriptRoot\renew-ext-powershell.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERRO] O renew-ext-powershell falhou (código $LASTEXITCODE)." -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "Todas as scripts foram executadas com sucesso!" -ForegroundColor Green
