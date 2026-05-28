# =============================================================================
# new-project.ps1
# Cria um novo projeto já com toda a estrutura matriz
#
# USO:
#   .\new-project.ps1 -Name "meu-projeto"
#   .\new-project.ps1 -Name "meu-projeto" -Path "C:\Projetos"
#   .\new-project.ps1 -Name "meu-projeto" -GitHubUser "zeitlermestre"
# =============================================================================

param(
    [Parameter(Mandatory=$true)]
    [string]$Name,

    [string]$Path = (Get-Location).Path,

    [string]$GitHubUser = "zeitlermestre",

    [switch]$NoGit
)

$GREEN = "Green"
$CYAN  = "Cyan"
$WHITE = "White"
$GRAY  = "Gray"

# ─── Banner ────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        ESTRUTURA MATRIZ — Novo Projeto               ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Criando: $Name" -ForegroundColor White
Write-Host "  Em:      $Path" -ForegroundColor Gray
Write-Host ""

# ─── Criar pasta do projeto ────────────────────────────────────────────────
$projectPath = Join-Path $Path $Name

if (Test-Path $projectPath) {
    Write-Host "  ⚠ Pasta já existe: $projectPath" -ForegroundColor Yellow
    $confirm = Read-Host "  Continuar assim mesmo? (s/n)"
    if ($confirm -ne "s") { exit 0 }
} else {
    New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
    Write-Host "  ✓ Pasta criada: $projectPath" -ForegroundColor Green
}

Set-Location $projectPath

# ─── Inicializar git ───────────────────────────────────────────────────────
if (-not $NoGit) {
    git init | Out-Null
    Write-Host "  ✓ Git inicializado" -ForegroundColor Green
}

# ─── Aplicar estrutura matriz ──────────────────────────────────────────────
Write-Host ""
$scriptPath = "C:\Users\Bruno\ESTRUTURA-INICIAL-DE-PROJETO-\scripts\apply-to-project.ps1"

if (Test-Path $scriptPath) {
    & $scriptPath -ProjectPath $projectPath
} else {
    Write-Host "  ⚠ Script apply-to-project.ps1 não encontrado." -ForegroundColor Yellow
    Write-Host "    Clone o template primeiro:" -ForegroundColor Gray
    Write-Host "    git clone https://github.com/$GitHubUser/ESTRUTURA-INICIAL-DE-PROJETO-.git" -ForegroundColor Gray
}

# ─── Commit inicial ────────────────────────────────────────────────────────
if (-not $NoGit) {
    git add . | Out-Null
    git commit -m "feat: inicializa projeto com estrutura matriz

Projeto criado a partir do template zeitlermestre/ESTRUTURA-INICIAL-DE-PROJETO-
Estrutura de pastas, documentação base e configurações aplicadas." | Out-Null
    Write-Host "  ✓ Commit inicial criado" -ForegroundColor Green
}

# ─── Resumo final ──────────────────────────────────────────────────────────
Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║         ✓ PROJETO CRIADO COM SUCESSO!                ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "  Localização: $projectPath" -ForegroundColor White
Write-Host ""
Write-Host "  Próximos passos:" -ForegroundColor White
Write-Host "  1. cd $Name" -ForegroundColor Gray
Write-Host "  2. Edite CONTEXT.md com o objetivo do projeto" -ForegroundColor Gray
Write-Host "  3. Crie o repositório no GitHub:" -ForegroundColor Gray
Write-Host "     → github.com/new (use ESTRUTURA-INICIAL-DE-PROJETO- como template)" -ForegroundColor Gray
Write-Host "  4. git remote add origin https://github.com/$GitHubUser/$Name.git" -ForegroundColor Gray
Write-Host "  5. git push -u origin main" -ForegroundColor Gray
Write-Host ""
