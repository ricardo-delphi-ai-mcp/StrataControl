# StrataControl

Painel de controle em Delphi (VCL) para gerenciar dois servidores de IA local:

- **Strata oficial** — via CLI `strata.cmd` (`%LOCALAPPDATA%\Strata\terminal\current`)
- **PolyStrata** — via CLI Python `strata.py` (`%USERPROFILE%\PolyStrata\terminal`)

## Funcionalidades

- Iniciar/desligar cada servidor, com timeout e log em `%TEMP%\StrataControl`
- Seleção de modelo (presets do Strata / perfis do PolyStrata) e de contexto (32K a 256K tokens)
- Verificação de status a cada 2s nas APIs `/v1/models` (portas 8080/8081)
- Ajuste automático do `--max-context` no config do PolyStrata (com backup)
- Fluxo inteligente: desliga o outro servidor antes de iniciar o selecionado (sem faltar memória) e cria o perfil Poly quando ausente
- Preferências persistidas em `StrataControl.ini` (servidor, preset, perfil, contexto, posição da janela)

## Estrutura

| Unidade | Responsabilidade |
|---|---|
| `UnidadeStrataControl.pas` | Formulário principal (UI, orquestração, timer) |
| `UnidadeStrataTipos.pas` | Enums, constantes de operação e helpers de nome |
| `UnidadeStrataPaleta.pas` | Cores do tema escuro |
| `UnidadeStrataCaminhos.pas` | Caminhos da máquina e leitura de porta no JSON |
| `UnidadeStrataProcessos.pas` | Bloco de ambiente, `taskkill` de árvore, `TCliThread` |
| `UnidadeStrataHttp.pas` | Consulta HTTP (`/v1/models`) e `TCheckThread` |
| `UnidadeStrataDialogos.pas` | Diálogos `Avisar`/`Confirmar` |

## Build

```
dcc32 StrataControl.dpr
```

(requer Delphi; os artefatos `.dcu`, `.exe` e o `.ini` runtime não versionados)
