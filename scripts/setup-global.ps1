# =============================================================================
# setup-global.ps1
# Configura a máquina para herdar a estrutura matriz em todo git init
#
# Execute UMA VEZ na máquina. Requer permissão de administrador.
# USO: .\setup-global.ps1
# =============================================================================

$TEMPLATE_SOURCE = "C:\Users\Bruno\ESTRUTURA-INICIAL-DE-PROJETO-"
$GIT_TEMPLATE_DIR = "C:\Users\Bruno\.git-template-matriz"

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║    ESTRUTURA MATRIZ — Configuração Global            ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# ─── 1. Criar git templateDir ──────────────────────────────────────────────
Write-Host "[ 1/4 ] Configurando git templateDir..." -ForegroundColor White

New-Item -ItemType Directory -Path $GIT_TEMPLATE_DIR -Force | Out-Null
New-Item -ItemType Directory -Path "$GIT_TEMPLATE_DIR\hooks" -Force | Out-Null

# Copiar estrutura de pastas como template
$foldersToTemplate = @(".agents-skills", ".claude", "INPUTS", "archive", "tmp", "workflows")
foreach ($folder in $foldersToTemplate) {
    $src = Join-Path $TEMPLATE_SOURCE $folder
    $dst = Join-Path $GIT_TEMPLATE_DIR $folder
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dst -Recurse -Force
    }
}

# Configurar git global para usar o templateDir
git config --global init.templateDir $GIT_TEMPLATE_DIR
Write-Host "  ✓ git init.templateDir configurado: $GIT_TEMPLATE_DIR" -ForegroundColor Green

# ─── 2. Criar alias git global para novo projeto ───────────────────────────
Write-Host ""
Write-Host "[ 2/4 ] Configurando alias git 'novo-projeto'..." -ForegroundColor White

$aliasCmd = "!powershell -NoProfile -ExecutionPolicy Bypass -File `"$TEMPLATE_SOURCE\scripts\new-project.ps1`" -Name"
git config --global alias.novo-projeto $aliasCmd
Write-Host "  ✓ Alias configurado: git novo-projeto <nome>" -ForegroundColor Green

# ─── 3. Adicionar script ao PATH do usuário ────────────────────────────────
Write-Host ""
Write-Host "[ 3/4 ] Adicionando scripts ao PATH..." -ForegroundColor White

$scriptsPath = "$TEMPLATE_SOURCE\scripts"
$currentPath = [System.Environment]::GetEnvironmentVariable("PATH", "User")

if ($currentPath -notlike "*$scriptsPath*") {
    [System.Environment]::SetEnvironmentVariable(
        "PATH",
        "$currentPath;$scriptsPath",
        "User"
    )
    Write-Host "  ✓ Scripts adicionados ao PATH do usuário" -ForegroundColor Green
    Write-Host "  ! Reinicie o terminal para o PATH ter efeito" -ForegroundColor Yellow
} else {
    Write-Host "  ~ Scripts já estão no PATH" -ForegroundColor Yellow
}

# ─── 4. Criar atalho de contexto menu (opcional) ───────────────────────────
Write-Host ""
Write-Host "[ 4/4 ] Configurações git globais adicionais..." -ForegroundColor White

# Garantir que o nome do usuário está configurado
$gitUser = git config --global user.name 2>&1
if (-not $gitUser) {
    $userName = Read-Host "  Nome para commits git"
    git config --global user.name $userName
}

$gitEmail = git config --global user.email 2>&1
if (-not $gitEmail) {
    $userEmail = Read-Host "  Email para commits git"
    git config --global user.email $userEmail
}

# ─── Resumo ────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║          ✓ CONFIGURAÇÃO GLOBAL COMPLETA!             ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "  Agora você pode:" -ForegroundColor White
Write-Host ""
Write-Host "  ● Criar novo projeto:" -ForegroundColor Cyan
Write-Host "    new-project.ps1 -Name 'meu-projeto'" -ForegroundColor Gray
Write-Host ""
Write-Host "  ● Aplicar em projeto existente:" -ForegroundColor Cyan
Write-Host "    apply-to-project.ps1 -ProjectPath 'C:\caminho\projeto'" -ForegroundColor Gray
Write-Host ""
Write-Host "  ● Todo git init herdará a estrutura de pastas automaticamente" -ForegroundColor Cyan
Write-Host ""
