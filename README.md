# ESTRUTURA-INICIAL-DE-PROJETO-

> **Template matriz — DNA comum de todos os projetos**  
> Um único ponto de origem para novos projetos e base padronizada para projetos existentes.

---

## O Conceito

```
ESTRUTURA-INICIAL-DE-PROJETO-  ← RAIZ / MATRIZ
        │
        ├── novo-projeto-A      (gerado via new-project.ps1)
        ├── novo-projeto-B      (gerado via template GitHub)
        ├── projeto-legado-X    (padronizado via apply-to-project.ps1)
        └── projeto-legado-Y    (padronizado via apply-to-project.ps1)
```

Todos os projetos compartilham a mesma estrutura, documentação e convenções.  
O `PROJECTS.md` funciona como registro central de todos eles.

---

## Início Rápido

### 1️⃣ Configurar a máquina (uma vez)

```powershell
# Clona o template
git clone https://github.com/zeitlermestre/ESTRUTURA-INICIAL-DE-PROJETO-.git

# Configura git global + PATH + alias
.\ESTRUTURA-INICIAL-DE-PROJETO-\scripts\setup-global.ps1
```

### 2️⃣ Criar um novo projeto

```powershell
# Cria pasta, git init, aplica estrutura e faz commit inicial
.\scripts\new-project.ps1 -Name "meu-novo-projeto"
```

### 3️⃣ Aplicar em projeto existente

```powershell
# Aplica a estrutura SEM sobrescrever nada que já existe
.\scripts\apply-to-project.ps1 -ProjectPath "C:\MeuProjetoExistente"

# Ou, estando dentro do projeto:
.\scripts\apply-to-project.ps1
```

---

## Estrutura de Pastas

```
projeto/
│
├── .agents-skills/          # Skills reutilizáveis dos agentes de IA
├── .claude/                 # Configurações locais do Claude Code
├── INPUTS/                  # Briefings, dados e referências de entrada
├── archive/                 # Outputs finalizados e aprovados
├── tmp/                     # Trabalho em progresso (conteúdo não commitado)
├── workflows/               # Automações e orquestrações de agentes
├── scripts/                 # Scripts do sistema matriz
│
├── .gitignore               # Padrão matriz + regras do projeto
├── .gitmodules              # Submódulos (se houver)
├── .mcp.json                # Configuração de servidores MCP
│
├── AGENTS.md                # Agentes de IA e suas responsabilidades
├── CLAUDE.md                # Instruções de comportamento do Claude
├── CONTEXT.md               # Contexto completo do projeto ← LER PRIMEIRO
├── CREDENTIALS.md           # Referência de credenciais (não commitado)
├── IMPLEMENTATION_PLAN.md   # Plano de implementação por fases
├── INTERNAL_NOTES.md        # Diário técnico e decisões
├── NEXT_UP.md               # Próximas ações priorizadas
├── PROJECTS.md              # Registro central de todos os projetos
└── README.md                # Este arquivo
```

---

## Scripts Disponíveis

| Script | O que faz |
|--------|-----------|
| `scripts/setup-global.ps1` | Configura a máquina (roda uma vez) |
| `scripts/new-project.ps1` | Cria novo projeto com estrutura completa |
| `scripts/apply-to-project.ps1` | Aplica estrutura em projeto existente |

---

## Fluxo de Trabalho com IA

```
INPUTS/          → coloque briefings, dados, referências
     ↓
Claude lê CONTEXT.md + CLAUDE.md
     ↓
tmp/             → rascunhos e trabalho em progresso
     ↓
revisão humana
     ↓
archive/         → outputs aprovados e finalizados
```

---

## Criar via GitHub (novos projetos)

1. Acesse [github.com/zeitlermestre/ESTRUTURA-INICIAL-DE-PROJETO-](https://github.com/zeitlermestre/ESTRUTURA-INICIAL-DE-PROJETO-)
2. Clique em **"Use this template"** → **"Create a new repository"**
3. Nome o repositório e crie
4. Clone localmente e comece a trabalhar

---

## Registro de Projetos

Todos os projetos são rastreados em [PROJECTS.md](PROJECTS.md).  
O script `apply-to-project.ps1` registra automaticamente ao ser executado.

---

## Criado por

**zeitlermestre** — Inspirado em [drptiago/CompletaMente](https://github.com/drptiago/CompletaMente)
