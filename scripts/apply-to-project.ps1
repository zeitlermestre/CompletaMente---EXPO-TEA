# =============================================================================
# apply-to-project.ps1
# Aplica a estrutura matriz em um projeto (sem sobrescrever nada existente)
#
# USO:
#   .\apply-to-project.ps1 -ProjectPath "C:\MeuProjeto"
#   .\apply-to-project.ps1                     (usa o diretorio atual)
# =============================================================================

param(
    [string]$ProjectPath = (Get-Location).Path
)

function Write-Step($msg)  { Write-Host "  -> $msg" -ForegroundColor Cyan }
function Write-Ok($msg)    { Write-Host "  OK $msg" -ForegroundColor Green }
function Write-Skip($msg)  { Write-Host "  -- $msg (ja existe, mantido)" -ForegroundColor Yellow }
function Write-Err($msg)   { Write-Host "  !! $msg" -ForegroundColor Red }

# --- Banner ------------------------------------------------------------------
Write-Host ""
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "   ESTRUTURA MATRIZ -- Aplicando no projeto...   " -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Projeto: $ProjectPath" -ForegroundColor White
Write-Host ""

# --- Verificar caminho -------------------------------------------------------
if (-not (Test-Path $ProjectPath)) {
    Write-Err "Caminho nao encontrado: $ProjectPath"
    exit 1
}

Set-Location $ProjectPath

# --- 1. Criar pastas ---------------------------------------------------------
Write-Host "[ Pastas ]" -ForegroundColor White

$folders = @(".agents-skills", ".claude", "INPUTS", "archive", "tmp", "workflows", "scripts")

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder -Force | Out-Null
        $gitkeep = Join-Path $folder ".gitkeep"
        if (-not (Test-Path $gitkeep)) {
            New-Item -ItemType File -Path $gitkeep -Force | Out-Null
        }
        Write-Ok "Criada: $folder/"
    } else {
        Write-Skip $folder
    }
}

Write-Host ""

# --- 2. Arquivos de configuracao ---------------------------------------------
Write-Host "[ Configuracao ]" -ForegroundColor White

# .gitignore
$gitignoreBloco = "`n# -- Estrutura Matriz (zeitlermestre/ESTRUTURA-INICIAL-DE-PROJETO-) --`ntmp/*`n!tmp/.gitkeep`n*.log`n*.cache`n.DS_Store`nThumbs.db`n.env`n.env.local`nnode_modules/`ndist/`nbuild/`n__pycache__/`n.venv/`nvenv/"

if (Test-Path ".gitignore") {
    $content = Get-Content ".gitignore" -Raw -ErrorAction SilentlyContinue
    if ($content -notmatch "Estrutura Matriz") {
        Add-Content ".gitignore" $gitignoreBloco
        Write-Ok ".gitignore atualizado"
    } else {
        Write-Skip ".gitignore"
    }
} else {
    Set-Content ".gitignore" $gitignoreBloco.TrimStart()
    Write-Ok ".gitignore criado"
}

# .mcp.json
if (-not (Test-Path ".mcp.json")) {
    $mcp = '{"mcpServers":{"filesystem":{"command":"npx","args":["-y","@modelcontextprotocol/server-filesystem","."]}}}'
    Set-Content ".mcp.json" $mcp
    Write-Ok ".mcp.json criado"
} else {
    Write-Skip ".mcp.json"
}

# .gitmodules
if (-not (Test-Path ".gitmodules")) {
    Set-Content ".gitmodules" "# Submodulos do projeto"
    Write-Ok ".gitmodules criado"
} else {
    Write-Skip ".gitmodules"
}

Write-Host ""

# --- 3. Arquivos de documentacao ---------------------------------------------
Write-Host "[ Documentacao ]" -ForegroundColor White

$projectName = Split-Path $ProjectPath -Leaf
$today = Get-Date -Format "dd/MM/yyyy"

# CLAUDE.md
if (-not (Test-Path "CLAUDE.md")) {
    $content = @"
# CLAUDE.md -- Instrucoes para o Claude

## Projeto
Nome: $projectName
Contexto: ver CONTEXT.md

## Regras
1. Leia CONTEXT.md antes de qualquer tarefa
2. Outputs temporarios vao em tmp/
3. Arquivos finalizados vao em archive/
4. Atualize NEXT_UP.md ao concluir tarefas importantes

## Fluxo
INPUTS/ -> tmp/ -> revisao -> archive/
"@
    Set-Content "CLAUDE.md" $content
    Write-Ok "CLAUDE.md"
} else { Write-Skip "CLAUDE.md" }

# CONTEXT.md
if (-not (Test-Path "CONTEXT.md")) {
    $content = @"
# CONTEXT -- Contexto do Projeto

LEIA ESTE ARQUIVO ANTES DE QUALQUER COISA.

## Visao Geral
Projeto: $projectName
Data: $today
Status: Em configuracao

## Objetivo
[Descreva o objetivo do projeto]

## Stack
[Liste as tecnologias]

## Links
- Repositorio: [URL]
- Board: [URL]
"@
    Set-Content "CONTEXT.md" $content
    Write-Ok "CONTEXT.md"
} else { Write-Skip "CONTEXT.md" }

# AGENTS.md
if (-not (Test-Path "AGENTS.md")) {
    $content = @"
# AGENTS -- Agentes do Projeto: $projectName

## Agente Principal
Modelo: claude-sonnet-4-6
Papel: [Descrever]

## Skills (.agents-skills/)
| Skill | Arquivo | Descricao |
|-------|---------|-----------|
| [nome] | .agents-skills/nome.md | [O que faz] |

## Regras
- Consulte CONTEXT.md antes de iniciar
- Outputs em tmp/, finais em archive/
"@
    Set-Content "AGENTS.md" $content
    Write-Ok "AGENTS.md"
} else { Write-Skip "AGENTS.md" }

# CREDENTIALS.md
if (-not (Test-Path "CREDENTIALS.md")) {
    $content = @"
# CREDENTIALS -- Referencia de Credenciais

ATENCAO: Este arquivo nao deve ser commitado com dados reais.

## APIs e Servicos
| Servico | Variavel | Onde Obter |
|---------|----------|------------|
| Anthropic | ANTHROPIC_API_KEY | console.anthropic.com |

## Modelo .env
ANTHROPIC_API_KEY=sk-ant-...
"@
    Set-Content "CREDENTIALS.md" $content
    Write-Ok "CREDENTIALS.md"
} else { Write-Skip "CREDENTIALS.md" }

# IMPLEMENTATION_PLAN.md
if (-not (Test-Path "IMPLEMENTATION_PLAN.md")) {
    $content = @"
# IMPLEMENTATION PLAN -- $projectName

## Fase 1 -- Fundacao
Status: Em andamento

- [ ] Configurar estrutura inicial
- [ ] Preencher CONTEXT.md
- [ ] Definir stack e arquitetura

## Fase 2 -- MVP
Status: Nao iniciado

- [ ] [Feature 1]
- [ ] [Feature 2]
"@
    Set-Content "IMPLEMENTATION_PLAN.md" $content
    Write-Ok "IMPLEMENTATION_PLAN.md"
} else { Write-Skip "IMPLEMENTATION_PLAN.md" }

# INTERNAL_NOTES.md
if (-not (Test-Path "INTERNAL_NOTES.md")) {
    $content = @"
# INTERNAL NOTES -- $projectName

## $today -- Inicializacao

- Estrutura matriz aplicada via apply-to-project.ps1
- Proximo: preencher CONTEXT.md
"@
    Set-Content "INTERNAL_NOTES.md" $content
    Write-Ok "INTERNAL_NOTES.md"
} else { Write-Skip "INTERNAL_NOTES.md" }

# NEXT_UP.md
if (-not (Test-Path "NEXT_UP.md")) {
    $content = @"
# NEXT UP -- $projectName

## ALTA PRIORIDADE
- [ ] Preencher CONTEXT.md
- [ ] Configurar .mcp.json
- [ ] Definir agentes em AGENTS.md

## MEDIA PRIORIDADE
- [ ] Criar primeiros workflows

## CONCLUIDO
- [x] Estrutura matriz aplicada ($today)
"@
    Set-Content "NEXT_UP.md" $content
    Write-Ok "NEXT_UP.md"
} else { Write-Skip "NEXT_UP.md" }

# README.md -- so cria se nao existir
if (-not (Test-Path "README.md")) {
    $content = @"
# $projectName

[Descricao do projeto]

## Como usar
[Instrucoes]

## Estrutura
- INPUTS/   -- arquivos de entrada
- tmp/      -- trabalho em progresso
- archive/  -- outputs finalizados
"@
    Set-Content "README.md" $content
    Write-Ok "README.md"
} else { Write-Skip "README.md (mantendo o existente)" }

Write-Host ""

# --- 4. Registrar em PROJECTS.md do template --------------------------------
$projectsFile = "C:\Users\Bruno\ESTRUTURA-INICIAL-DE-PROJETO-\PROJECTS.md"
if (Test-Path $projectsFile) {
    $existing = Get-Content $projectsFile -Raw
    if ($existing -notmatch [regex]::Escape($projectName)) {
        $line = "| $projectName | $ProjectPath | $today | Ativo | - |"
        Add-Content $projectsFile $line
        Write-Ok "Registrado em PROJECTS.md"
    }
}

# --- Resumo ------------------------------------------------------------------
Write-Host ""
Write-Host "=================================================" -ForegroundColor Green
Write-Host "         ESTRUTURA APLICADA COM SUCESSO!          " -ForegroundColor Green
Write-Host "=================================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Proximos passos:" -ForegroundColor White
Write-Host "  1. Preencha CONTEXT.md com o objetivo do projeto" -ForegroundColor Gray
Write-Host "  2. Ajuste CLAUDE.md com as regras especificas" -ForegroundColor Gray
Write-Host "  3. Configure .mcp.json com as integracoes" -ForegroundColor Gray
Write-Host ""
