# Windows PowerShell 실행 스크립트
# make 명령어를 Windows에서도 쓸 수 있게 도와주는 래퍼

param(
    [Parameter(Position=0)]
    [string]$Target = "help"
)

$GITHUB_USER  = "partseo"
# 토큰은 환경변수로 설정: $env:GITHUB_TOKEN = "your_token"
$GITHUB_TOKEN = if ($env:GITHUB_TOKEN) { $env:GITHUB_TOKEN } else { Read-Host "GitHub Token 입력" }
$PROJECTS_DIR = "$env:USERPROFILE\Antigravity"
$GITHUB_URL   = "https://${GITHUB_TOKEN}@github.com/${GITHUB_USER}"
$REPOS        = @("mind-weather", "nailart")

function Show-Help {
    Write-Host ""
    Write-Host "  PARTSEO DEV SYSTEM" -ForegroundColor Cyan
    Write-Host "  ===================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  위치별 셋업:" -ForegroundColor Yellow
    Write-Host "    .\setup.ps1 MP-SYSTEM    # 마포 PC 셋업"
    Write-Host "    .\setup.ps1 GM-SYSTEM    # 광명 PC 셋업"
    Write-Host "    .\setup.ps1 HOME-SYSTEM  # 집 PC 셋업"
    Write-Host ""
    Write-Host "  Git 작업:" -ForegroundColor Yellow
    Write-Host "    .\setup.ps1 pull-all     # 모든 프로젝트 최신화"
    Write-Host "    .\setup.ps1 push-all     # 모든 프로젝트 업로드"
    Write-Host "    .\setup.ps1 status       # 전체 git 상태"
    Write-Host "    .\setup.ps1 clone-all    # 모든 프로젝트 클론"
    Write-Host ""
    Write-Host "  환경:" -ForegroundColor Yellow
    Write-Host "    .\setup.ps1 install-deps # npm 패키지 설치"
    Write-Host "    .\setup.ps1 check-tools  # 필수 도구 확인"
    Write-Host "    .\setup.ps1 clean        # 캐시 정리"
    Write-Host ""
}

# PSUseApprovedVerbs: Check → Test
function Test-Tools {
    Write-Host "  🔍 필수 도구 확인..." -ForegroundColor Cyan
    $tools = @{
        "git"  = "git --version"
        "node" = "node --version"
        "npm"  = "npm --version"
    }
    foreach ($tool in $tools.Keys) {
        try {
            $ver = Invoke-Expression $tools[$tool] 2>$null
            Write-Host "  ✅ $tool $ver" -ForegroundColor Green
        } catch {
            Write-Host "  ❌ $tool 미설치!" -ForegroundColor Red
        }
    }
}

function Set-GitConfig {
    git config --global user.name "partseo"
    git config --global user.email "partseo6@gmail.com"
    git config --global core.autocrlf false
    git config --global pull.rebase false
    Write-Host "  ✅ Git 전역 설정 완료" -ForegroundColor Green
}

# PSUseApprovedVerbs: Clone → Invoke
function Invoke-CloneAll {
    Write-Host "  📥 프로젝트 클론/업데이트..." -ForegroundColor Cyan
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        if (Test-Path "$repoPath\.git") {
            Write-Host "  🔄 $repo`: git pull" -ForegroundColor Yellow
            git -C $repoPath pull
        } else {
            Write-Host "  📦 $repo`: git clone" -ForegroundColor Yellow
            New-Item -ItemType Directory -Path $PROJECTS_DIR -Force | Out-Null
            git clone "$GITHUB_URL/$repo.git" $repoPath
        }
    }
}

# PSUseApprovedVerbs: Pull → Sync
function Sync-Repos {
    Write-Host "🔄 모든 프로젝트 최신화..." -ForegroundColor Cyan
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        if (Test-Path "$repoPath\.git") {
            Write-Host "  ↓ $repo" -ForegroundColor Yellow
            git -C $repoPath pull
        } else {
            Write-Host "  ⚠️  $repo`: 미클론 (clone-all 실행 필요)" -ForegroundColor Red
        }
    }
}

# PSUseApprovedVerbs: Push → Send
function Send-Repos {
    Write-Host "🚀 모든 프로젝트 업로드..." -ForegroundColor Cyan
    $hostName = $env:COMPUTERNAME
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        if (Test-Path "$repoPath\.git") {
            Write-Host "  ↑ $repo" -ForegroundColor Yellow
            git -C $repoPath add -A
            git -C $repoPath commit -m "chore: auto-sync from $hostName" 2>$null
            git -C $repoPath push
        }
    }
}

function Show-Status {
    Write-Host "📊 전체 프로젝트 Git 상태:" -ForegroundColor Cyan
    Write-Host "──────────────────────────────" -ForegroundColor Gray
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        if (Test-Path "$repoPath\.git") {
            Write-Host ""
            Write-Host "  📁 $repo" -ForegroundColor Yellow
            git -C $repoPath status --short
            git -C $repoPath log --oneline -2
        }
    }
}

function Install-Package {
    Write-Host "  📦 npm 패키지 설치..." -ForegroundColor Cyan
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        if (Test-Path "$repoPath\package.json") {
            Write-Host "  → $repo`: npm install" -ForegroundColor Yellow
            npm --prefix $repoPath install
        }
    }
}

# PSUseApprovedVerbs: Clean → Clear
function Clear-DevCache {
    Write-Host "🧹 캐시 정리..." -ForegroundColor Cyan
    foreach ($repo in $REPOS) {
        $repoPath = "$PROJECTS_DIR\$repo"
        Remove-Item "$repoPath\node_modules\.cache" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$repoPath\.next\cache"          -Recurse -Force -ErrorAction SilentlyContinue
    }
    Write-Host "  ✅ 정리 완료" -ForegroundColor Green
}

# PSUseApprovedVerbs: Run → Invoke
function Invoke-Setup {
    param([string]$Location)
    Write-Host ""
    Write-Host "══════════════════════════════════" -ForegroundColor Cyan
    Write-Host "  $Location 시스템 셋업 시작" -ForegroundColor Cyan
    Write-Host "══════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Step 1/4: 필수 도구 확인..." -ForegroundColor White
    Test-Tools
    Write-Host ""
    Write-Host "  Step 2/4: Git 설정..." -ForegroundColor White
    Set-GitConfig
    Write-Host ""
    Write-Host "  Step 3/4: 프로젝트 클론/업데이트..." -ForegroundColor White
    Invoke-CloneAll
    Write-Host ""
    Write-Host "  Step 4/4: 패키지 설치..." -ForegroundColor White
    Install-Package
    Write-Host ""
    Write-Host "══════════════════════════════════" -ForegroundColor Green
    Write-Host "  ✅ $Location 시스템 셋업 완료!" -ForegroundColor Green
    Write-Host "══════════════════════════════════" -ForegroundColor Green
    Write-Host ""
}

# 메인 실행
switch ($Target) {
    "MP-SYSTEM"    { Invoke-Setup "MP (마포)" }
    "GM-SYSTEM"    { Invoke-Setup "GM (광명)" }
    "HOME-SYSTEM"  { Invoke-Setup "HOME (집)" }
    "pull-all"     { Sync-Repos }
    "push-all"     { Send-Repos }
    "status"       { Show-Status }
    "clone-all"    { Invoke-CloneAll }
    "install-deps" { Install-Package }
    "check-tools"  { Test-Tools }
    "clean"        { Clear-DevCache }
    default        { Show-Help }
}
