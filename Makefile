# ==============================================================================
# PARTSEO DEV SYSTEM — Makefile
# GitHub: https://github.com/partseo/dev-setup
#
# 사용법:
#   make MP-SYSTEM    # 마포 PC 셋업
#   make GM-SYSTEM    # 광명 PC 셋업
#   make HOME-SYSTEM  # 집 PC 셋업
#   make pull-all     # 모든 프로젝트 최신화
#   make status       # 전체 git 상태 확인
#   make help         # 도움말
# ==============================================================================

GITHUB_USER  := partseo
# 토큰은 환경변수 GITHUB_TOKEN 으로 설정하세요
# Windows: $env:GITHUB_TOKEN = "your_token"
# Mac/Linux: export GITHUB_TOKEN=your_token
PROJECTS_DIR := $(USERPROFILE)/Antigravity
GITHUB_URL   := https://$(GITHUB_TOKEN)@github.com/$(GITHUB_USER)

# 모든 프로젝트 목록 (GitHub repos)
REPOS := mind-weather nailart

.PHONY: help MP-SYSTEM GM-SYSTEM HOME-SYSTEM \
        clone-all pull-all status push-all \
        install-deps check-tools clean

# ==============================================================================
# 기본: 도움말
# ==============================================================================
help:
	@echo ""
	@echo "  ██████╗  █████╗ ██████╗ ████████╗███████╗███████╗ ██████╗ "
	@echo "  ██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝██╔════╝██╔═══██╗"
	@echo "  ██████╔╝███████║██████╔╝   ██║   ███████╗█████╗  ██║   ██║"
	@echo "  ██╔═══╝ ██╔══██║██╔══██╗   ██║   ╚════██║██╔══╝  ██║   ██║"
	@echo "  ██║     ██║  ██║██║  ██║   ██║   ███████║███████╗╚██████╔╝"
	@echo "  ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚══════╝╚══════╝ ╚═════╝ "
	@echo ""
	@echo "  DEV SYSTEM — by partseo"
	@echo ""
	@echo "  📦 위치별 셋업:"
	@echo "    make MP-SYSTEM    마포 PC 전체 셋업"
	@echo "    make GM-SYSTEM    광명 PC 전체 셋업"
	@echo "    make HOME-SYSTEM  집 PC 전체 셋업"
	@echo ""
	@echo "  🔄 Git 작업:"
	@echo "    make pull-all     모든 프로젝트 git pull (최신화)"
	@echo "    make push-all     모든 프로젝트 git push"
	@echo "    make status       모든 프로젝트 git status 확인"
	@echo "    make clone-all    GitHub에서 모든 프로젝트 클론"
	@echo ""
	@echo "  🛠️  환경:"
	@echo "    make install-deps Node.js 패키지 전체 설치"
	@echo "    make check-tools  필수 도구 설치 확인"
	@echo "    make clean        임시 파일 정리"
	@echo ""

# ==============================================================================
# 위치별 셋업 (공통 작업 + 위치 특화 설정)
# ==============================================================================
MP-SYSTEM:
	@echo "🗺️  마포(Mapo) 시스템 셋업 시작..."
	@$(MAKE) _setup LOCATION=MP
	@echo "✅ MP-SYSTEM 셋업 완료!"

GM-SYSTEM:
	@echo "🏙️  광명(Gwangmyeong) 시스템 셋업 시작..."
	@$(MAKE) _setup LOCATION=GM
	@echo "✅ GM-SYSTEM 셋업 완료!"

HOME-SYSTEM:
	@echo "🏠 집(Home) 시스템 셋업 시작..."
	@$(MAKE) _setup LOCATION=HOME
	@echo "✅ HOME-SYSTEM 셋업 완료!"

# 공통 셋업 (내부용)
_setup:
	@echo "──────────────────────────────────────"
	@echo "  Step 1/4: 필수 도구 확인..."
	@$(MAKE) check-tools
	@echo "  Step 2/4: Git 설정..."
	@$(MAKE) _git-config
	@echo "  Step 3/4: 프로젝트 클론/업데이트..."
	@$(MAKE) clone-all
	@echo "  Step 4/4: 패키지 설치..."
	@$(MAKE) install-deps
	@echo "──────────────────────────────────────"

# ==============================================================================
# Git 설정
# ==============================================================================
_git-config:
	git config --global user.name "partseo"
	git config --global user.email "partseo6@gmail.com"
	git config --global core.autocrlf false
	git config --global pull.rebase false
	@echo "  ✓ Git 전역 설정 완료"

# ==============================================================================
# 클론 / 업데이트
# ==============================================================================
clone-all:
	@echo "📥 프로젝트 클론/업데이트 중..."
	@for repo in $(REPOS); do \
		if [ -d "$(PROJECTS_DIR)/$$repo/.git" ]; then \
			echo "  🔄 $$repo: git pull"; \
			git -C "$(PROJECTS_DIR)/$$repo" pull; \
		else \
			echo "  📦 $$repo: git clone"; \
			git clone "$(GITHUB_URL)/$$repo.git" "$(PROJECTS_DIR)/$$repo"; \
		fi \
	done
	@echo "  ✓ 모든 프로젝트 준비 완료"

# ==============================================================================
# 동기화
# ==============================================================================
pull-all:
	@echo "🔄 모든 프로젝트 최신화 (git pull)..."
	@for repo in $(REPOS); do \
		if [ -d "$(PROJECTS_DIR)/$$repo/.git" ]; then \
			echo "  ↓ $$repo"; \
			git -C "$(PROJECTS_DIR)/$$repo" pull; \
		else \
			echo "  ⚠️  $$repo: 미클론 (make clone-all 실행 필요)"; \
		fi \
	done

push-all:
	@echo "🚀 모든 프로젝트 업로드 (git push)..."
	@for repo in $(REPOS); do \
		if [ -d "$(PROJECTS_DIR)/$$repo/.git" ]; then \
			echo "  ↑ $$repo"; \
			git -C "$(PROJECTS_DIR)/$$repo" add -A; \
			git -C "$(PROJECTS_DIR)/$$repo" commit -m "chore: auto-sync from $$(hostname)" 2>/dev/null || true; \
			git -C "$(PROJECTS_DIR)/$$repo" push; \
		fi \
	done

status:
	@echo "📊 전체 프로젝트 Git 상태:"
	@echo "──────────────────────────────────────"
	@for repo in $(REPOS); do \
		if [ -d "$(PROJECTS_DIR)/$$repo/.git" ]; then \
			echo ""; \
			echo "  📁 $$repo"; \
			git -C "$(PROJECTS_DIR)/$$repo" status --short; \
			git -C "$(PROJECTS_DIR)/$$repo" log --oneline -2; \
		fi \
	done
	@echo ""

# ==============================================================================
# 패키지 설치
# ==============================================================================
install-deps:
	@echo "📦 Node.js 패키지 설치..."
	@for repo in $(REPOS); do \
		if [ -f "$(PROJECTS_DIR)/$$repo/package.json" ]; then \
			echo "  → $$repo: npm install"; \
			npm --prefix "$(PROJECTS_DIR)/$$repo" install; \
		fi \
	done

# ==============================================================================
# 도구 확인
# ==============================================================================
check-tools:
	@echo "  🔍 필수 도구 확인 중..."
	@command -v git  >/dev/null 2>&1 && echo "  ✓ git" || echo "  ✗ git 미설치!"
	@command -v node >/dev/null 2>&1 && echo "  ✓ node $$(node -v)" || echo "  ✗ node 미설치!"
	@command -v npm  >/dev/null 2>&1 && echo "  ✓ npm $$(npm -v)" || echo "  ✗ npm 미설치!"

# ==============================================================================
# 정리
# ==============================================================================
clean:
	@echo "🧹 임시 파일 정리..."
	@for repo in $(REPOS); do \
		rm -rf "$(PROJECTS_DIR)/$$repo/node_modules/.cache" 2>/dev/null || true; \
		rm -rf "$(PROJECTS_DIR)/$$repo/.next/cache" 2>/dev/null || true; \
	done
	@echo "  ✓ 정리 완료"
