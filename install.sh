#!/usr/bin/env bash
set -euo pipefail

# =============================================================
# AI Berkshire 스킬 설치 스크립트
#
# skills/*.md 를 ~/.claude/commands/ 로 복사해서
# Claude Code에서 /investment-research 처럼 바로 쓸 수 있게 한다.
#
# 사용법:
#   ./install.sh              # 설치 (기존 파일은 자동 백업)
#   ./install.sh --uninstall  # 이 저장소가 설치한 스킬 제거
# =============================================================

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${REPO_DIR}/skills"
TARGET_DIR="${HOME}/.claude/commands"

if [[ ! -d "${SKILLS_DIR}" ]]; then
  echo "오류: ${SKILLS_DIR} 디렉터리를 찾을 수 없습니다." >&2
  exit 1
fi

# ---- 제거 모드 -------------------------------------------------
if [[ "${1:-}" == "--uninstall" ]]; then
  removed=0
  for src in "${SKILLS_DIR}"/*.md; do
    name="$(basename "${src}")"
    if [[ -f "${TARGET_DIR}/${name}" ]]; then
      rm "${TARGET_DIR}/${name}"
      echo "  제거: ${name}"
      removed=$((removed + 1))
    fi
  done
  echo ""
  echo "완료: 스킬 ${removed}개를 제거했습니다."
  exit 0
fi

# ---- 설치 모드 -------------------------------------------------
mkdir -p "${TARGET_DIR}"

backup_dir=""
installed=0
updated=0

for src in "${SKILLS_DIR}"/*.md; do
  name="$(basename "${src}")"
  dest="${TARGET_DIR}/${name}"

  if [[ -f "${dest}" ]]; then
    if cmp -s "${src}" "${dest}"; then
      continue  # 동일 파일이면 건너뜀
    fi
    # 내용이 다르면 백업 후 갱신
    if [[ -z "${backup_dir}" ]]; then
      backup_dir="${TARGET_DIR}/.backup-$(date +%Y%m%d-%H%M%S)"
      mkdir -p "${backup_dir}"
    fi
    cp "${dest}" "${backup_dir}/${name}"
    cp "${src}" "${dest}"
    echo "  갱신: /${name%.md}"
    updated=$((updated + 1))
  else
    cp "${src}" "${dest}"
    echo "  설치: /${name%.md}"
    installed=$((installed + 1))
  fi
done

echo ""
echo "완료: 신규 ${installed}개, 갱신 ${updated}개 (대상: ${TARGET_DIR})"
[[ -n "${backup_dir}" ]] && echo "기존 파일 백업: ${backup_dir}"

# ---- 도구 의존성 점검 -------------------------------------------
if command -v python3 >/dev/null 2>&1; then
  echo "python3 확인됨 — tools/financial_rigor.py 정밀 계산 사용 가능"
else
  echo "경고: python3가 없습니다. tools/ 아래 정밀 계산 도구를 쓰려면 python3를 설치하세요." >&2
fi

echo ""
echo "Claude Code에서 바로 사용해 보세요:"
echo "  /investment-research 삼성전자"
echo "  /investment-team 텐센트"
echo "  /investment-checklist 삼성전자, 네이버, 카카오"
echo "  /news-pulse 카카오"
