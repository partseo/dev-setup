# 🖥️ PARTSEO DEV SYSTEM

> GitHub: [@partseo](https://github.com/partseo)  
> 어느 PC에서든 명령어 한 줄로 전체 개발환경 셋업

---

## ⚡ 빠른 시작 (Quick Start)

```bash
# 1. 이 레포 클론
git clone https://github.com/partseo/dev-setup
cd dev-setup

# 2. 위치에 맞게 셋업 실행
make MP-SYSTEM    # 🗺️ 마포
make GM-SYSTEM    # 🏙️ 광명
make HOME-SYSTEM  # 🏠 집
```

> ✅ 끝! 모든 프로젝트가 자동으로 클론되고 패키지가 설치됩니다.

---

## 📋 명령어 목록

| 명령어 | 설명 |
|--------|------|
| `make help` | 도움말 보기 |
| `make MP-SYSTEM` | 마포 PC 전체 셋업 |
| `make GM-SYSTEM` | 광명 PC 전체 셋업 |
| `make HOME-SYSTEM` | 집 PC 전체 셋업 |
| `make pull-all` | 모든 프로젝트 최신화 |
| `make push-all` | 모든 프로젝트 업로드 |
| `make status` | 전체 git 상태 확인 |
| `make clone-all` | 모든 프로젝트 클론 |
| `make install-deps` | npm 패키지 전체 설치 |
| `make check-tools` | 필수 도구 확인 |
| `make clean` | 캐시 정리 |

---

## 🗂️ 관리 중인 프로젝트

| 프로젝트 | 설명 | 위치 |
|----------|------|------|
| [mind-weather](https://github.com/partseo/mind-weather) | 글로벌 중고차 수출 플랫폼 | `Antigravity/mind-weather` |
| [nailart](https://github.com/partseo/nailart) | 네일아트 플랫폼 | `Antigravity/nailart` |

---

## 🔄 일상 워크플로우

```bash
# 작업 시작 (PC 켤 때)
make pull-all       # 최신 코드 받기

# 작업 완료 (퇴근 전)
make push-all       # 변경사항 업로드

# 다른 PC에서 이어서 작업
make pull-all       # 최신 코드 받기
```

---

## 🛠️ 시스템 요구사항

- Git 2.x 이상
- Node.js 20 LTS 이상
- npm 10 이상
- make (Windows: Git Bash 또는 WSL)

---

## 📌 셋업 상세

`make MP/GM/HOME-SYSTEM` 실행 시 자동으로:
1. ✅ 필수 도구(git, node, npm) 설치 확인
2. ✅ Git 전역 설정 (user.name, user.email)
3. ✅ 모든 프로젝트 클론 또는 업데이트
4. ✅ npm 패키지 설치
