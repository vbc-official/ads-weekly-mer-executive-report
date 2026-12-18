import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
