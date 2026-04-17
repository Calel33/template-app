# VCS CLI Tools Verification Script
# Ensures GitHub CLI and Git are properly installed and authenticated

$ErrorActionPreference = "Stop"

Write-Host "=== VCS CLI Tools Verification ===" -ForegroundColor Cyan
Write-Host ""

# Check GitHub CLI
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Host "✗ GitHub CLI (gh) not found" -ForegroundColor Red
  exit 1
}
$ghVersion = gh --version | Select-Object -First 1
Write-Host "✓ GitHub CLI: $ghVersion" -ForegroundColor Green

# Check Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "✗ Git not found" -ForegroundColor Red
  exit 1
}
$gitVersion = git --version | Select-Object -First 1
Write-Host "✓ Git: $gitVersion" -ForegroundColor Green

# Check GitHub CLI authentication
Write-Host ""
Write-Host "Verifying GitHub CLI authentication..."
gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
  Write-Host "✗ GitHub CLI not authenticated" -ForegroundColor Red
  Write-Host "  Run: gh auth login" -ForegroundColor Yellow
  exit 1
}
Write-Host "✓ GitHub CLI authenticated" -ForegroundColor Green

# Verify API access
Write-Host ""
Write-Host "Verifying GitHub API access..."
$apiUser = gh api user -q '.login' 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "✗ GitHub API not accessible" -ForegroundColor Red
  exit 1
}
Write-Host "✓ GitHub API accessible (user: $apiUser)" -ForegroundColor Green

# Check Git configuration
Write-Host ""
Write-Host "Verifying Git configuration..."
$gitUser = git config --global user.name 2>$null
$gitEmail = git config --global user.email 2>$null

if ([string]::IsNullOrEmpty($gitUser) -or [string]::IsNullOrEmpty($gitEmail)) {
  Write-Host "✗ Git user configuration incomplete" -ForegroundColor Red
  Write-Host "  Run: git config --global user.name 'Your Name'" -ForegroundColor Yellow
  Write-Host "  Run: git config --global user.email 'your.email@example.com'" -ForegroundColor Yellow
  exit 1
}
Write-Host "✓ Git user: $gitUser ($gitEmail)" -ForegroundColor Green

# Verify repository accessibility
Write-Host ""
Write-Host "Verifying repository accessibility..."
$repo = gh repo view --json nameWithOwner -q '.nameWithOwner' 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "✗ Repository not accessible" -ForegroundColor Red
  exit 1
}
Write-Host "✓ Repository accessible: $repo" -ForegroundColor Green

Write-Host ""
Write-Host "=== All VCS CLI Tools Verified Successfully ===" -ForegroundColor Green
exit 0
