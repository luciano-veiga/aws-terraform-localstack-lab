# HomeLab — MikroTik RB760iGS (hEX S)

Documentação da configuração do roteador de homelab, usado como ambiente de testes antes de qualquer mudança em produção.

## Informações do equipamento

| Item | Valor |
|---|---|
| Modelo | RB760iGS (hEX S) |
| Identity | HomeLab |
| IP de gestão | 192.168.88.1 |
| RouterOS (atual) | 6.49.20 (stable) |
| RouterOS (original) | 6.48.6 (long-term) |

## Histórico de mudanças

### 2026-08-19 — Atualização do RouterOS
- Atualizado de **6.48.6 → 6.49.20** via Winbox (Check For Updates → Download&Install), channel `stable`.
- Changelog incluía correção de uma questão de segurança em serviço, além de melhorias de estabilidade em Ethernet e mac-server.
- Backup realizado antes da atualização.

### 2026-08-19 — SNMP (monitoramento via Zabbix)
Objetivo: permitir coleta de métricas (CPU, memória, tráfego) via Zabbix, com segurança adequada (SNMPv3).

```
/snmp
set enabled=yes contact="Luciano" location="HomeLab"

/snmp community
add name=v3only authentication-protocol=SHA1 authentication-password=<AUTH_PASSWORD> encryption-protocol=AES encryption-password=<PRIV_PASSWORD> security=private
```

- Community padrão `public` (SNMPv1/v2c, sem autenticação, `security=none`, aberta a `::/0`) foi **desabilitada**:
```
/snmp community disable 0
```
- Community ativa: `v3only`, security level `authPriv` (autenticação SHA1 + criptografia AES).
- Credenciais reais das senhas guardadas separadamente em gerenciador de senhas (não versionar em texto puro no git).

**Parâmetros para configurar no Zabbix:**
- Versão: SNMPv3
- Security level: authPriv
- Security name: v3only
- Authentication protocol: SHA1
- Privacy protocol: AES

### 2026-08-19 — NTP
Objetivo: sincronismo de horário confiável para consistência de timestamps em logs.

```
/system ntp client
set enabled=yes primary-ntp=200.160.7.186 secondary-ntp=200.192.232.8
```

- Servidores: `a.ntp.br` (200.160.7.186) e `b.ntp.br` (200.192.232.8) — NIC.br.
- Nessa versão (6.49.20), o campo `primary-ntp`/`secondary-ntp` aceita apenas IP, não hostname.
- Status confirmado: `active-server: 200.160.7.186`, sincronizado com sucesso.

## Configuração base (defconf)

O roteador partiu da configuração padrão de fábrica do RouterOS, com os seguintes ajustes de segurança já presentes desde o início:

```
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes
set ssh address=192.168.88.0/24
set winbox address=192.168.88.0/24
```

- Rede LAN: `192.168.88.0/24`, gateway `192.168.88.1`, DHCP pool `.10–.254`.
- Firewall: regras padrão defconf (accept established/related, drop invalid, accept ICMP, drop tudo que não vem da LAN na chain input; fasttrack + accept established/related + drop invalid + drop tráfego novo da WAN sem DSTNAT na chain forward).
- NAT: masquerade de saída pela interface WAN.
- Timezone: America/Bahia.

## Pendências / próximos passos planejados

- [ ] Renomear usuário `admin` padrão / criar usuário nomeado com senha forte
- [ ] Regras de firewall para proteção contra brute-force (SSH/Winbox) com address-list em estágios
- [ ] Logging (`log=yes`) nas regras de drop do firewall (input e forward)
- [ ] Backup automático via script + scheduler, com envio para local externo
- [ ] Bloqueio de bogons/IPs privados reservados vindos da interface WAN
- [ ] Avaliar migração futura para RouterOS 7.x (branch diferente, exige revisão de sintaxe em SNMP e NTP)

## Notas

- Este equipamento é usado exclusivamente como ambiente de testes (homelab). Mudanças validadas aqui **não são aplicadas automaticamente** nos equipamentos de produção da rede.
- Nunca versionar senhas reais neste repositório — usar placeholders (`<AUTH_PASSWORD>`, etc.) e manter as credenciais em um gerenciador de senhas.
