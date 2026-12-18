#!/usr/bin/env python3
"""Python runner and input validator for ads-weekly-mer-executive-report."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "150",
  "slug": "ads-weekly-mer-executive-report",
  "title": "Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO",
  "description": "Tổng hợp dữ liệu quảng cáo đa kênh thành báo cáo điều hành cấp CEO hàng tuần, tập trung vào các chỉ số cốt lõi: MER, Blended CAC, Contribution Margin, Payback Period và kế hoạch hành động tuần tới.",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Chi phí Ads từng kênh tuần báo cáo",
      "detail": "Tổng chi tiêu thực tế (kèm thuế/phí nếu có) trên Meta, Google, TikTok, Shopee/Lazada, Zalo trong tuần."
    },
    {
      "field": "Dữ liệu doanh thu & Đơn hàng từ CRM/Kế toán",
      "detail": "Tổng đơn hàng, Tổng doanh thu thuần (Net Revenue), Doanh thu từ Khách mới (New) vs Khách cũ (Returning), Tỷ lệ hủy/hoàn."
    },
    {
      "field": "Biên lợi nhuận gộp & Giá vốn",
      "detail": "% Gross Margin trung bình (hoặc theo nhóm sản phẩm) để tính Contribution Margin."
    },
    {
      "field": "Mục tiêu tuần & Bối cảnh vận hành",
      "detail": "Ngân sách kế hoạch, Target MER/CAC của tháng và các sự kiện nổi bật trong tuần (hết hàng, đổi giá, chạy sale)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn hóa số liệu tài chính và đối soát doanh thu thuần",
      "actions": [
        "Lấy tổng chi phí Ads đa kênh cộng với chi phí booking KOC/Creative trực tiếp (nếu tính vào Media Spend).",
        "Lấy Doanh thu thuần từ CRM/Kế toán (đã trừ VAT/hủy/hoàn) tách riêng 2 cột: Doanh thu Khách mới và Doanh thu Khách quay lại."
      ]
    },
    {
      "stepTitle": "Tính toán bộ 5 chỉ số điều hành cốt lõi (North Star Metrics)",
      "actions": [
        "Tính MER = Tổng Doanh thu thuần / Tổng Chi phí Ads; và aMER = Doanh thu Khách mới / Tổng Chi phí Ads.",
        "Tính Blended CAC = Tổng Chi phí Ads / Tổng số khách mua (hoặc New Customer CAC = Tổng Chi phí Ads / Số khách mới) và Contribution Margin sau Ads."
      ]
    },
    {
      "stepTitle": "Ước tính CAC Payback Period (Thời gian hoàn vốn thu hút khách)",
      "actions": [
        "Tính Lợi nhuận gộp trên mỗi khách hàng mới ở đơn đầu tiên = AOV Khách mới * % Biên lợi nhuận gộp.",
        "So sánh với New Customer CAC: nếu Lợi nhuận gộp đơn đầu >= New CAC -> Hoàn vốn ngay ở đơn đầu (Payback = 0 tháng); nếu thấp hơn -> tính số ngày/tháng cần khách quay lại để hòa vốn."
      ]
    },
    {
      "stepTitle": "Phân tích biến động (WoW - Week over Week) và hiệu suất theo kênh",
      "actions": [
        "So sánh kết quả tuần này với tuần trước (WoW %) và với Kế hoạch (vs Target %) bằng bảng tổng hợp ngắn gọn.",
        "Chỉ ra tối đa 3 điểm thắng lớn (Wins) và 3 vấn đề nghẽn cổ chai (Blockers) giải thích lý do MER/CAC tăng hoặc giảm."
      ]
    },
    {
      "stepTitle": "Đề xuất 3 quyết định ngân sách và hành động cho tuần tiếp theo",
      "actions": [
        "Đưa ra đề xuất cụ thể cần CEO phê duyệt: tăng/giảm ngân sách kênh nào, đẩy mạnh dòng sản phẩm nào, hoặc cần hỗ trợ gì từ đội Kho/Sale/Tech.",
        "Đóng gói toàn bộ báo cáo gọn trong 1 trang Dashboard/Executive Summary kèm phụ lục chi tiết từng kênh bên dưới."
      ]
    }
  ],
  "rules": [
    "MER = Total Net Revenue / Total Ad Spend. (Chỉ số sức khỏe tổng thể, không phụ thuộc sai số attribution từng kênh).",
    "aMER (Acquisition MER) = New Customer Net Revenue / Total Ad Spend. (Đo lường khả năng mở rộng khách hàng mới thực sự).",
    "New Customer CAC = Total Ad Spend / New Customers Acquired.",
    "Contribution Profit (Lợi nhuận đóng góp sau Ads) = (Net Revenue * Gross Margin %) - Total Ad Spend."
  ],
  "pitfalls": [
    "Gửi cho CEO bảng Excel toàn các chỉ số CPC, CPM, Reach, Engagement Rate mà không trả lời được câu hỏi 'Tuần này lãi hay lỗ bao nhiêu tiền?'.",
    "Lấy số liệu doanh thu ghi nhận trên Meta/TikTok cộng lại rồi báo cáo cho CEO, dẫn đến lệch 50%-100% so với tiền thực tế về tài khoản công ty.",
    "Không tách biệt Doanh thu Khách mới vs Khách cũ, khiến khi công ty chạy khuyến mãi cho khách cũ làm MER đẹp giả tạo trong khi tăng trưởng khách mới đang chết dần."
  ],
  "checklist": [
    "Mẫu Báo cáo Điều hành Tuần (1-Page Executive Summary) dành riêng cho CEO.",
    "Bảng tính tự động bộ chỉ số tài chính: Spend, Net Revenue, New/Returning Split, MER, aMER, New CAC, Contribution Margin, Payback.",
    "Phần phân tích nguyên nhân biến động WoW và Top 3 Wins / Top 3 Blockers.",
    "Đề xuất kế hoạch hành động và phân bổ ngân sách tuần tiếp theo."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
