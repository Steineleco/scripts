# ============================================================
# ipsweep.ps1 — Varredor de IPs (equivalente PowerShell do ipsweep.sh)
#
# O que faz:
#   Testa (ping) todos os endereços de uma faixa de rede /24
#   (ex.: 192.168.1.1 até 192.168.1.254) e lista apenas os
#   IPs que responderam, ou seja, as máquinas ligadas na rede.
#
# Como usar (PowerShell):
#   .\ipsweep.ps1 192.168.1
#   (passe só os três primeiros blocos do IP, sem o último número)
#
# Se o PowerShell bloquear a execução de scripts, rode uma vez:
#   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
#
# ⚠️ CUIDADO: use somente na sua rede ou em rede com autorização.
# Em rede corporativa/faculdade, uma varredura pode acionar
# alertas de segurança da equipe de TI.
# ============================================================

param(
    [Parameter(Mandatory = $true, HelpMessage = "Três primeiros blocos do IP, ex.: 192.168.1")]
    [string]$Rede
)

Write-Host "Varrendo $Rede.1 até $Rede.254 ..."

# Testa os 254 endereços em paralelo (jobs) para ser rápido,
# igual ao "&" (segundo plano) da versão bash.
$jobs = 1..254 | ForEach-Object {
    $ip = "$Rede.$_"
    Start-Job -ScriptBlock {
        param($endereco)
        # Test-Connection = ping; -Count 1 = um pacote; -Quiet = só True/False
        if (Test-Connection -ComputerName $endereco -Count 1 -Quiet) {
            $endereco
        }
    } -ArgumentList $ip
}

# Espera todos terminarem e mostra só os IPs que responderam, em ordem
$ativos = $jobs | Receive-Job -Wait -AutoRemoveJob | Sort-Object { [version]$_ }

$ativos | ForEach-Object { Write-Host $_ }
Write-Host "Varredura concluída: $($ativos.Count) IP(s) ativo(s)."
