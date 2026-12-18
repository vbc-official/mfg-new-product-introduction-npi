<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-new-product-introduction-npi.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-new-product-introduction-npi'
)

$ErrorActionPreference = 'Stop'
$SkillId = '295'
$SkillSlug = 'mfg-new-product-introduction-npi'
$RepoUrl = 'https://github.com/vbc-official/mfg-new-product-introduction-npi.git'

$RequiredInputs = @(
    @{ Field = 'Hồ sơ thiết kế sản phẩm (Design Package)'; Detail = 'Bản vẽ 2D/3D, thông số kỹ thuật, yêu cầu chất lượng khách hàng, mẫu vật lý chuẩn (Golden Sample).' },
    @{ Field = 'Thông tin đơn hàng dự kiến'; Detail = 'Sản lượng dự báo (Volume), ngày cam kết giao lô đầu tiên (Launch Date) và giá mục tiêu.' },
    @{ Field = 'Năng lực xưởng và nhà cung cấp'; Detail = 'Danh mục máy móc hiện có, khuôn mẫu/đồ gá cần chế tạo mới và Lead Time của các nguyên vật liệu mới.' },
    @{ Field = 'Tiêu chuẩn thử nghiệm và phê duyệt'; Detail = 'Các bài test độ bền, an toàn, tiêu chuẩn pháp lý và điều kiện nghiệm thu Pilot Run từ khách hàng.' }
)
$Checklist = @(
    'Quy trình NPI chuẩn kèm các cổng phê duyệt (Stage-Gate Checklist) từ thiết kế đến sản xuất đại trà.',
    'Bảng đánh giá khả thi sản xuất (DFM Review) và Kế hoạch tiến độ NPI (Master Schedule).',
    'Hồ sơ kỹ thuật chuyển giao: MBOM, Process Flow, PFMEA, Control Plan và Visual SOP.',
    'Báo cáo kết quả chạy thử Pilot Run (Open Issue List, FTY %, Cycle Time) và Biên bản nghiệm thu bàn giao sản xuất hàng loạt (MP Sign-off).'
)

$WorkflowSteps = @(
    @{ Step = 'Giai đoạn 1: Đánh giá tính khả thi sản xuất (DFM & Feasibility Review)'; Actions = @('Tổ chức họp liên phòng ban (R&D, Kỹ thuật, Sản xuất, QC, Mua hàng) rà soát bản vẽ để góp ý tối ưu cho sản xuất (DFM - Design for Manufacturability) trước khi chốt thiết kế.', 'Lập Kế hoạch tiến độ tổng thể NPI (NPI Master Timeline) lùi từ ngày giao hàng dự kiến, xác định các hạng mục cần đầu tư khuôn/đồ gá/máy mới.') },
    @{ Step = 'Giai đoạn 2: Chuẩn bị kỹ thuật, PFMEA và Kế hoạch kiểm soát (Control Plan)'; Actions = @('Xây dựng BOM sản xuất (MBOM), Sơ đồ quy trình công nghệ (Process Flow) và Phân tích sai lỗi tiềm ẩn (PFMEA) để phòng ngừa rủi ro công đoạn trước khi chạy.', 'Thiết lập Kế hoạch kiểm soát (Control Plan), bộ Visual SOP nháp, mẫu chuẩn (Golden Sample) và chuẩn bị dụng cụ kiểm tra.') },
    @{ Step = 'Giai đoạn 3: Chạy thử nghiệm kỹ thuật (EVT/DVT - Engineering Trial)'; Actions = @('Chạy lô nhỏ (ví dụ 20-50 sản phẩm) để kiểm tra tính khớp nối của linh kiện, độ ổn định của khuôn mẫu/đồ gá và hiệu chỉnh thông số máy.', 'Ghi nhận toàn bộ vấn đề kỹ thuật (Open Issue List), xử lý xong mới được chuyển sang bước tiếp theo.') },
    @{ Step = 'Giai đoạn 4: Chạy thử sản xuất (Pilot Run / PVT) trên chuyền thật'; Actions = @('Chạy thử với cỡ lô đại diện (ví dụ 300-1.000 sản phẩm hoặc 1 ca liên tục) trên chính chuyền sản xuất thật, bằng công nhân thật và tốc độ mục tiêu.', 'Đo lường năng lực quá trình (Cp/Cpk sơ bộ), tỷ lệ đạt FTY, thời gian chu kỳ thực tế (Cycle Time) so với định mức tính giá thành.') },
    @{ Step = 'Giai đoạn 5: Nghiệm thu bàn giao sang Sản xuất hàng loạt (Mass Production Sign-off)'; Actions = @('Tổ chức họp đánh giá kết quả Pilot Run (Gate Review): chỉ ký phê duyệt cho chạy đại trà khi đạt đủ tiêu chí FTY, năng suất và 100% lỗi nghiêm trọng đã được đóng.', 'Bàn giao chính thức bộ hồ sơ hoàn chỉnh (Final BOM, Final SOP, Control Plan, Golden Sample) cho bộ phận Sản xuất và QC.') }
)
$Rules = @(
    'Nguyên tắc Gate Review: Không được phép bỏ qua Pilot Run để nhảy thẳng từ mẫu R&D sang sản xuất hàng loạt (trừ hàng lặp lại y hệt thiết kế cũ).',
    'Tiêu chí vượt qua Pilot Run điển hình: Năng suất đạt >= 85-90% định mức mục tiêu, tỷ lệ đạt lần đầu FTY >= 95% (hoặc theo thỏa thuận), không có lỗi Critical.',
    'Mọi vật tư mẫu dùng cho Pilot Run phải được kiểm tra chất lượng đầu vào (IQC) tương tự hàng sản xuất thật.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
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
