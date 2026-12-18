# Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Kho độc lập:** `vbc-official/ads-weekly-mer-executive-report` | **Giấy phép:** MIT

Tổng hợp dữ liệu quảng cáo đa kênh thành báo cáo điều hành cấp CEO hàng tuần, tập trung vào các chỉ số cốt lõi: MER, Blended CAC, Contribution Margin, Payback Period và kế hoạch hành động tuần tới.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Trưởng phòng Marketing / Performance Lead cần gửi báo cáo tổng kết tuần/tháng lên CEO hoặc Ban Giám đốc một cách ngắn gọn, nói ngôn ngữ tài chính.
- Báo cáo hiện tại quá rối rắm với hàng chục chỉ số kỹ thuật (CPM, CTR, Reach, ThruPlay) khiến CEO không thấy được quảng cáo đang sinh lời hay đốt tiền.
- Cần liên kết chặt chẽ chi phí quảng cáo với dòng tiền thực tế, tỷ lệ khách mới vs khách cũ và thời gian hoàn vốn (CAC Payback).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ads-weekly-mer-executive-report` để thực hiện: Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chuẩn báo cáo Unit Economics trong Performance Marketing: MER (Marketing Efficiency Ratio), aMER (Acquisition MER - trên doanh thu khách mới), Blended CAC, New Customer CAC, Contribution Margin.
- Nguyên tắc báo cáo điều hành (Executive Summary Pyramid): Kết luận & Quyết định tài chính trước -> Số liệu tổng hợp -> Nguyên nhân gốc rễ -> Hành động tuần tới.
- Đối soát số liệu thực thu (Net Revenue sau chiết khấu, hủy hoàn) thay vì doanh thu ghi nhận ảo trên các trình quản lý quảng cáo.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Chi phí Ads từng kênh tuần báo cáo** | Tổng chi tiêu thực tế (kèm thuế/phí nếu có) trên Meta, Google, TikTok, Shopee/Lazada, Zalo trong tuần. |
| **Dữ liệu doanh thu & Đơn hàng từ CRM/Kế toán** | Tổng đơn hàng, Tổng doanh thu thuần (Net Revenue), Doanh thu từ Khách mới (New) vs Khách cũ (Returning), Tỷ lệ hủy/hoàn. |
| **Biên lợi nhuận gộp & Giá vốn** | % Gross Margin trung bình (hoặc theo nhóm sản phẩm) để tính Contribution Margin. |
| **Mục tiêu tuần & Bối cảnh vận hành** | Ngân sách kế hoạch, Target MER/CAC của tháng và các sự kiện nổi bật trong tuần (hết hàng, đổi giá, chạy sale). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Chi phí Ads từng kênh tuần báo cáo": "<Tổng chi tiêu thực tế (kèm thuế/phí nếu có) trên>",
  "Dữ liệu doanh thu & Đơn hàng từ CRM/Kế toán": "<Tổng đơn hàng, Tổng doanh thu thuần (Net Revenue>",
  "Biên lợi nhuận gộp & Giá vốn": "<% Gross Margin trung bình (hoặc theo nhóm sản ph>",
  "Mục tiêu tuần & Bối cảnh vận hành": "<Ngân sách kế hoạch, Target MER/CAC của tháng và >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chuẩn hóa số liệu tài chính và đối soát doanh thu thuần
  - Lấy tổng chi phí Ads đa kênh cộng với chi phí booking KOC/Creative trực tiếp (nếu tính vào Media Spend).
  - Lấy Doanh thu thuần từ CRM/Kế toán (đã trừ VAT/hủy/hoàn) tách riêng 2 cột: Doanh thu Khách mới và Doanh thu Khách quay lại.

### Bước 2: Tính toán bộ 5 chỉ số điều hành cốt lõi (North Star Metrics)
  - Tính MER = Tổng Doanh thu thuần / Tổng Chi phí Ads; và aMER = Doanh thu Khách mới / Tổng Chi phí Ads.
  - Tính Blended CAC = Tổng Chi phí Ads / Tổng số khách mua (hoặc New Customer CAC = Tổng Chi phí Ads / Số khách mới) và Contribution Margin sau Ads.

### Bước 3: Ước tính CAC Payback Period (Thời gian hoàn vốn thu hút khách)
  - Tính Lợi nhuận gộp trên mỗi khách hàng mới ở đơn đầu tiên = AOV Khách mới * % Biên lợi nhuận gộp.
  - So sánh với New Customer CAC: nếu Lợi nhuận gộp đơn đầu >= New CAC -> Hoàn vốn ngay ở đơn đầu (Payback = 0 tháng); nếu thấp hơn -> tính số ngày/tháng cần khách quay lại để hòa vốn.

### Bước 4: Phân tích biến động (WoW - Week over Week) và hiệu suất theo kênh
  - So sánh kết quả tuần này với tuần trước (WoW %) và với Kế hoạch (vs Target %) bằng bảng tổng hợp ngắn gọn.
  - Chỉ ra tối đa 3 điểm thắng lớn (Wins) và 3 vấn đề nghẽn cổ chai (Blockers) giải thích lý do MER/CAC tăng hoặc giảm.

### Bước 5: Đề xuất 3 quyết định ngân sách và hành động cho tuần tiếp theo
  - Đưa ra đề xuất cụ thể cần CEO phê duyệt: tăng/giảm ngân sách kênh nào, đẩy mạnh dòng sản phẩm nào, hoặc cần hỗ trợ gì từ đội Kho/Sale/Tech.
  - Đóng gói toàn bộ báo cáo gọn trong 1 trang Dashboard/Executive Summary kèm phụ lục chi tiết từng kênh bên dưới.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- MER = Total Net Revenue / Total Ad Spend. (Chỉ số sức khỏe tổng thể, không phụ thuộc sai số attribution từng kênh).
- aMER (Acquisition MER) = New Customer Net Revenue / Total Ad Spend. (Đo lường khả năng mở rộng khách hàng mới thực sự).
- New Customer CAC = Total Ad Spend / New Customers Acquired.
- Contribution Profit (Lợi nhuận đóng góp sau Ads) = (Net Revenue * Gross Margin %) - Total Ad Spend.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Gửi cho CEO bảng Excel toàn các chỉ số CPC, CPM, Reach, Engagement Rate mà không trả lời được câu hỏi 'Tuần này lãi hay lỗ bao nhiêu tiền?'.
- [!] Lấy số liệu doanh thu ghi nhận trên Meta/TikTok cộng lại rồi báo cáo cho CEO, dẫn đến lệch 50%-100% so với tiền thực tế về tài khoản công ty.
- [!] Không tách biệt Doanh thu Khách mới vs Khách cũ, khiến khi công ty chạy khuyến mãi cho khách cũ làm MER đẹp giả tạo trong khi tăng trưởng khách mới đang chết dần.

### Checklist đầu ra bắt buộc
- [ ] Mẫu Báo cáo Điều hành Tuần (1-Page Executive Summary) dành riêng cho CEO.
- [ ] Bảng tính tự động bộ chỉ số tài chính: Spend, Net Revenue, New/Returning Split, MER, aMER, New CAC, Contribution Margin, Payback.
- [ ] Phần phân tích nguyên nhân biến động WoW và Top 3 Wins / Top 3 Blockers.
- [ ] Đề xuất kế hoạch hành động và phân bổ ngân sách tuần tiếp theo.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ads-weekly-mer-executive-report.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ads-weekly-mer-executive-report` (Windows) hoặc `~/.gemini/config/plugins/ads-weekly-mer-executive-report` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ads-weekly-mer-executive-report/` vào `.agents/skills/ads-weekly-mer-executive-report` hoặc `.claude/skills/ads-weekly-mer-executive-report`.

### Cấu trúc tệp trong Repository
```text
ads-weekly-mer-executive-report/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ads-weekly-mer-executive-report/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
