#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="295"
SKILL_SLUG="mfg-new-product-introduction-npi"
REPO_URL="https://github.com/vbc-official/mfg-new-product-introduction-npi.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Hồ sơ thiết kế sản phẩm (Design Package)" "Bản vẽ 2D/3D, thông số kỹ thuật, yêu cầu chất lượng khách hàng, mẫu vật lý chuẩn (Golden Sample)."
  printf '  - %s: %s\n' "Thông tin đơn hàng dự kiến" "Sản lượng dự báo (Volume), ngày cam kết giao lô đầu tiên (Launch Date) và giá mục tiêu."
  printf '  - %s: %s\n' "Năng lực xưởng và nhà cung cấp" "Danh mục máy móc hiện có, khuôn mẫu/đồ gá cần chế tạo mới và Lead Time của các nguyên vật liệu mới."
  printf '  - %s: %s\n' "Tiêu chuẩn thử nghiệm và phê duyệt" "Các bài test độ bền, an toàn, tiêu chuẩn pháp lý và điều kiện nghiệm thu Pilot Run từ khách hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Quy trình NPI chuẩn kèm các cổng phê duyệt (Stage-Gate Checklist) từ thiết kế đến sản xuất đại trà."
  printf '%s\n' "2. [ ] Bảng đánh giá khả thi sản xuất (DFM Review) và Kế hoạch tiến độ NPI (Master Schedule)."
  printf '%s\n' "3. [ ] Hồ sơ kỹ thuật chuyển giao: MBOM, Process Flow, PFMEA, Control Plan và Visual SOP."
  printf '%s\n' "4. [ ] Báo cáo kết quả chạy thử Pilot Run (Open Issue List, FTY %, Cycle Time) và Biên bản nghiệm thu bàn giao sản xuất hàng loạt (MP Sign-off)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
