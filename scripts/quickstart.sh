#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="150"
SKILL_SLUG="ads-weekly-mer-executive-report"
REPO_URL="https://github.com/vbc-official/ads-weekly-mer-executive-report.git"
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
  printf '  - %s: %s\n' "Chi phí Ads từng kênh tuần báo cáo" "Tổng chi tiêu thực tế (kèm thuế/phí nếu có) trên Meta, Google, TikTok, Shopee/Lazada, Zalo trong tuần."
  printf '  - %s: %s\n' "Dữ liệu doanh thu & Đơn hàng từ CRM/Kế toán" "Tổng đơn hàng, Tổng doanh thu thuần (Net Revenue), Doanh thu từ Khách mới (New) vs Khách cũ (Returning), Tỷ lệ hủy/hoàn."
  printf '  - %s: %s\n' "Biên lợi nhuận gộp & Giá vốn" "% Gross Margin trung bình (hoặc theo nhóm sản phẩm) để tính Contribution Margin."
  printf '  - %s: %s\n' "Mục tiêu tuần & Bối cảnh vận hành" "Ngân sách kế hoạch, Target MER/CAC của tháng và các sự kiện nổi bật trong tuần (hết hàng, đổi giá, chạy sale)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Mẫu Báo cáo Điều hành Tuần (1-Page Executive Summary) dành riêng cho CEO."
  printf '%s\n' "2. [ ] Bảng tính tự động bộ chỉ số tài chính: Spend, Net Revenue, New/Returning Split, MER, aMER, New CAC, Contribution Margin, Payback."
  printf '%s\n' "3. [ ] Phần phân tích nguyên nhân biến động WoW và Top 3 Wins / Top 3 Blockers."
  printf '%s\n' "4. [ ] Đề xuất kế hoạch hành động và phân bổ ngân sách tuần tiếp theo."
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
