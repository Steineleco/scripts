#!/bin/bash
# ============================================================
# ipsweep.sh — Varredor de IPs (IP Sweeper)
# Baseado nas capturas de tela que o Ricardo guardou (curso de Bash/Kali).
#
# O que faz:
#   Testa (ping) todos os endereços de uma faixa de rede /24
#   (ex.: 192.168.1.1 até 192.168.1.254) e lista apenas os
#   IPs que responderam, ou seja, as máquinas ligadas na rede.
#
# Como usar:
#   chmod +x ipsweep.sh
#   ./ipsweep.sh 192.168.1
#   (passe só os três primeiros blocos do IP, sem o último número)
#
# ⚠️ CUIDADO: use somente na sua rede ou em rede com autorização.
# Em rede corporativa/faculdade, uma varredura pode acionar
# alertas de segurança da equipe de TI.
# ============================================================

# Sem argumento, mostra como usar e sai
if [ -z "$1" ]; then
  echo "Uso: $0 <tres-primeiros-blocos-do-IP>"
  echo "Exemplo: $0 192.168.1"
  exit 1
fi

# for ip in `seq 1 254`  -> gera os números de 1 a 254 (último bloco do IP)
# ping -c 1 $1.$ip       -> envia 1 pacote ping para o IP montado (ex.: 192.168.1.1)
# grep "64 bytes"        -> filtra só as respostas de quem está ativo
#                            (IP ativo responde "64 bytes from <IP>: ...")
# cut -d " " -f 4        -> corta a linha nos espaços e pega o 4º campo (o IP:)
# tr -d ":"              -> remove os dois-pontos do final do IP
# &                      -> roda em segundo plano, todos ao mesmo tempo (rápido)
for ip in `seq 1 254` ; do
  ping -c 1 $1.$ip | grep "64 bytes" | cut -d " " -f 4 | tr -d ":" &
done

# Espera todos os pings em segundo plano terminarem antes de encerrar
wait
echo "Varredura concluída."
