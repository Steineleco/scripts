# Scripts

Pasta de scripts úteis guardados pelo Ricardo, a partir das capturas de tela
de um curso de Bash/Kali (salvas em 14/12/2026).

## Arquivos

| Arquivo | O que é |
|---|---|
| `ipsweep.sh` | Varredor de IPs em Bash (Linux/Kali): pinga a faixa inteira e lista quem respondeu |
| `ipsweep.ps1` | O mesmo varredor em PowerShell, para o Windows |

### Como usar o varredor

```bash
# Linux
chmod +x ipsweep.sh
./ipsweep.sh 192.168.1
```

```powershell
# Windows (PowerShell)
.\ipsweep.ps1 192.168.1
```

Passe só os três primeiros blocos do IP da rede. O script testa de `.1` a
`.254` e lista os endereços ativos. Serve para descobrir quais máquinas estão
ligadas na rede, conferir inventário e diagnosticar problema de conexão.

## Comandos das capturas

### Linux

| Comando | Para que serve |
|---|---|
| `ifconfig` | Mostra IP, máscara, broadcast e MAC das interfaces de rede |
| `iwconfig` | Igual ao ifconfig, focado nas interfaces Wi-Fi |
| `ping` | Testa se um computador consegue se comunicar com outro na rede |
| `arp` | Mapeia IP ↔ MAC (Address Resolution Protocol) |
| `netstat` | Estatísticas de rede: portas, conexões TCP/UDP e o que está aberto |
| `route` | Mostra a tabela de rotas (para onde o tráfego é direcionado) |
| `grep` | Procura um padrão de texto dentro de um arquivo ou saída |
| `tr` | Traduz ou apaga caracteres (ex.: remover os `:` do IP) |
| `cat` | Cria, mostra e concatena arquivos; redireciona saída |
| `cut` | Extrai trechos de cada linha (ex.: o 4º campo da resposta do ping) |
| `echo` | Imprime texto no console |

### Equivalentes no Windows

| Linux | Windows | Observação |
|---|---|---|
| `ifconfig` / `iwconfig` | `ipconfig` (`ipconfig /all` p/ detalhes) | IP, gateway, DNS, MAC |
| `ping` | `ping` | Mesmo uso |
| `arp` | `arp -a` | Tabela IP ↔ MAC |
| `netstat` | `netstat -ano` | Portas/conexões com o PID do processo |
| `route` | `route print` | Tabela de rotas |

## Cuidados

- **Varredura só em rede própria ou autorizada.** Na rede da faculdade, um
  ping sweep pode acionar alerta de segurança da TI. Peça autorização antes.
- Para saber **quem está logado** em cada notebook e enxergar máquinas fora da
  rede local, o agente de heartbeat do **Obsidian Telemetry** continua sendo a
  ferramenta certa — ping só diz se a máquina responde, não quem está usando.
