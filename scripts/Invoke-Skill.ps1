<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-weekly-mer-executive-report.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-weekly-mer-executive-report'
)

$ErrorActionPreference = 'Stop'
$SkillId = '150'
$SkillSlug = 'ads-weekly-mer-executive-report'
$RepoUrl = 'https://github.com/vbc-official/ads-weekly-mer-executive-report.git'

$RequiredInputs = @(
    @{ Field = 'Chi phí Ads từng kênh tuần báo cáo'; Detail = 'Tổng chi tiêu thực tế (kèm thuế/phí nếu có) trên Meta, Google, TikTok, Shopee/Lazada, Zalo trong tuần.' },
    @{ Field = 'Dữ liệu doanh thu & Đơn hàng từ CRM/Kế toán'; Detail = 'Tổng đơn hàng, Tổng doanh thu thuần (Net Revenue), Doanh thu từ Khách mới (New) vs Khách cũ (Returning), Tỷ lệ hủy/hoàn.' },
    @{ Field = 'Biên lợi nhuận gộp & Giá vốn'; Detail = '% Gross Margin trung bình (hoặc theo nhóm sản phẩm) để tính Contribution Margin.' },
    @{ Field = 'Mục tiêu tuần & Bối cảnh vận hành'; Detail = 'Ngân sách kế hoạch, Target MER/CAC của tháng và các sự kiện nổi bật trong tuần (hết hàng, đổi giá, chạy sale).' }
)
$Checklist = @(
    'Mẫu Báo cáo Điều hành Tuần (1-Page Executive Summary) dành riêng cho CEO.',
    'Bảng tính tự động bộ chỉ số tài chính: Spend, Net Revenue, New/Returning Split, MER, aMER, New CAC, Contribution Margin, Payback.',
    'Phần phân tích nguyên nhân biến động WoW và Top 3 Wins / Top 3 Blockers.',
    'Đề xuất kế hoạch hành động và phân bổ ngân sách tuần tiếp theo.'
)

$WorkflowSteps = @(
    @{ Step = 'Chuẩn hóa số liệu tài chính và đối soát doanh thu thuần'; Actions = @('Lấy tổng chi phí Ads đa kênh cộng với chi phí booking KOC/Creative trực tiếp (nếu tính vào Media Spend).', 'Lấy Doanh thu thuần từ CRM/Kế toán (đã trừ VAT/hủy/hoàn) tách riêng 2 cột: Doanh thu Khách mới và Doanh thu Khách quay lại.') },
    @{ Step = 'Tính toán bộ 5 chỉ số điều hành cốt lõi (North Star Metrics)'; Actions = @('Tính MER = Tổng Doanh thu thuần / Tổng Chi phí Ads; và aMER = Doanh thu Khách mới / Tổng Chi phí Ads.', 'Tính Blended CAC = Tổng Chi phí Ads / Tổng số khách mua (hoặc New Customer CAC = Tổng Chi phí Ads / Số khách mới) và Contribution Margin sau Ads.') },
    @{ Step = 'Ước tính CAC Payback Period (Thời gian hoàn vốn thu hút khách)'; Actions = @('Tính Lợi nhuận gộp trên mỗi khách hàng mới ở đơn đầu tiên = AOV Khách mới * % Biên lợi nhuận gộp.', 'So sánh với New Customer CAC: nếu Lợi nhuận gộp đơn đầu >= New CAC -> Hoàn vốn ngay ở đơn đầu (Payback = 0 tháng); nếu thấp hơn -> tính số ngày/tháng cần khách quay lại để hòa vốn.') },
    @{ Step = 'Phân tích biến động (WoW - Week over Week) và hiệu suất theo kênh'; Actions = @('So sánh kết quả tuần này với tuần trước (WoW %) và với Kế hoạch (vs Target %) bằng bảng tổng hợp ngắn gọn.', 'Chỉ ra tối đa 3 điểm thắng lớn (Wins) và 3 vấn đề nghẽn cổ chai (Blockers) giải thích lý do MER/CAC tăng hoặc giảm.') },
    @{ Step = 'Đề xuất 3 quyết định ngân sách và hành động cho tuần tiếp theo'; Actions = @('Đưa ra đề xuất cụ thể cần CEO phê duyệt: tăng/giảm ngân sách kênh nào, đẩy mạnh dòng sản phẩm nào, hoặc cần hỗ trợ gì từ đội Kho/Sale/Tech.', 'Đóng gói toàn bộ báo cáo gọn trong 1 trang Dashboard/Executive Summary kèm phụ lục chi tiết từng kênh bên dưới.') }
)
$Rules = @(
    'MER = Total Net Revenue / Total Ad Spend. (Chỉ số sức khỏe tổng thể, không phụ thuộc sai số attribution từng kênh).',
    'aMER (Acquisition MER) = New Customer Net Revenue / Total Ad Spend. (Đo lường khả năng mở rộng khách hàng mới thực sự).',
    'New Customer CAC = Total Ad Spend / New Customers Acquired.',
    'Contribution Profit (Lợi nhuận đóng góp sau Ads) = (Net Revenue * Gross Margin %) - Total Ad Spend.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập báo cáo hiệu quả Marketing tuần (MER, CAC, Payback) cho CEO'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
