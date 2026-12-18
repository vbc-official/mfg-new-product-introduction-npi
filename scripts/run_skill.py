#!/usr/bin/env python3
"""Python runner and input validator for mfg-new-product-introduction-npi."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "295",
  "slug": "mfg-new-product-introduction-npi",
  "title": "Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)",
  "description": "Quản lý có hệ thống quá trình chuyển giao sản phẩm mới từ phòng R&D sang sản xuất hàng loạt (NPI) qua các cổng kiểm soát (Stage-Gate): từ làm mẫu kỹ thuật, phân tích PFMEA, chạy thử Pilot Run đến nghiệm thu sản xuất đại trà (Mass Production).",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hồ sơ thiết kế sản phẩm (Design Package)",
      "detail": "Bản vẽ 2D/3D, thông số kỹ thuật, yêu cầu chất lượng khách hàng, mẫu vật lý chuẩn (Golden Sample)."
    },
    {
      "field": "Thông tin đơn hàng dự kiến",
      "detail": "Sản lượng dự báo (Volume), ngày cam kết giao lô đầu tiên (Launch Date) và giá mục tiêu."
    },
    {
      "field": "Năng lực xưởng và nhà cung cấp",
      "detail": "Danh mục máy móc hiện có, khuôn mẫu/đồ gá cần chế tạo mới và Lead Time của các nguyên vật liệu mới."
    },
    {
      "field": "Tiêu chuẩn thử nghiệm và phê duyệt",
      "detail": "Các bài test độ bền, an toàn, tiêu chuẩn pháp lý và điều kiện nghiệm thu Pilot Run từ khách hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Giai đoạn 1: Đánh giá tính khả thi sản xuất (DFM & Feasibility Review)",
      "actions": [
        "Tổ chức họp liên phòng ban (R&D, Kỹ thuật, Sản xuất, QC, Mua hàng) rà soát bản vẽ để góp ý tối ưu cho sản xuất (DFM - Design for Manufacturability) trước khi chốt thiết kế.",
        "Lập Kế hoạch tiến độ tổng thể NPI (NPI Master Timeline) lùi từ ngày giao hàng dự kiến, xác định các hạng mục cần đầu tư khuôn/đồ gá/máy mới."
      ]
    },
    {
      "stepTitle": "Giai đoạn 2: Chuẩn bị kỹ thuật, PFMEA và Kế hoạch kiểm soát (Control Plan)",
      "actions": [
        "Xây dựng BOM sản xuất (MBOM), Sơ đồ quy trình công nghệ (Process Flow) và Phân tích sai lỗi tiềm ẩn (PFMEA) để phòng ngừa rủi ro công đoạn trước khi chạy.",
        "Thiết lập Kế hoạch kiểm soát (Control Plan), bộ Visual SOP nháp, mẫu chuẩn (Golden Sample) và chuẩn bị dụng cụ kiểm tra."
      ]
    },
    {
      "stepTitle": "Giai đoạn 3: Chạy thử nghiệm kỹ thuật (EVT/DVT - Engineering Trial)",
      "actions": [
        "Chạy lô nhỏ (ví dụ 20-50 sản phẩm) để kiểm tra tính khớp nối của linh kiện, độ ổn định của khuôn mẫu/đồ gá và hiệu chỉnh thông số máy.",
        "Ghi nhận toàn bộ vấn đề kỹ thuật (Open Issue List), xử lý xong mới được chuyển sang bước tiếp theo."
      ]
    },
    {
      "stepTitle": "Giai đoạn 4: Chạy thử sản xuất (Pilot Run / PVT) trên chuyền thật",
      "actions": [
        "Chạy thử với cỡ lô đại diện (ví dụ 300-1.000 sản phẩm hoặc 1 ca liên tục) trên chính chuyền sản xuất thật, bằng công nhân thật và tốc độ mục tiêu.",
        "Đo lường năng lực quá trình (Cp/Cpk sơ bộ), tỷ lệ đạt FTY, thời gian chu kỳ thực tế (Cycle Time) so với định mức tính giá thành."
      ]
    },
    {
      "stepTitle": "Giai đoạn 5: Nghiệm thu bàn giao sang Sản xuất hàng loạt (Mass Production Sign-off)",
      "actions": [
        "Tổ chức họp đánh giá kết quả Pilot Run (Gate Review): chỉ ký phê duyệt cho chạy đại trà khi đạt đủ tiêu chí FTY, năng suất và 100% lỗi nghiêm trọng đã được đóng.",
        "Bàn giao chính thức bộ hồ sơ hoàn chỉnh (Final BOM, Final SOP, Control Plan, Golden Sample) cho bộ phận Sản xuất và QC."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc Gate Review: Không được phép bỏ qua Pilot Run để nhảy thẳng từ mẫu R&D sang sản xuất hàng loạt (trừ hàng lặp lại y hệt thiết kế cũ).",
    "Tiêu chí vượt qua Pilot Run điển hình: Năng suất đạt >= 85-90% định mức mục tiêu, tỷ lệ đạt lần đầu FTY >= 95% (hoặc theo thỏa thuận), không có lỗi Critical.",
    "Mọi vật tư mẫu dùng cho Pilot Run phải được kiểm tra chất lượng đầu vào (IQC) tương tự hàng sản xuất thật."
  ],
  "pitfalls": [
    "Phòng R&D tự làm mẫu bằng tay rất khéo nhưng không tính đến việc công nhân trên chuyền không thể thao tác nhanh và đồng đều như vậy.",
    "Bỏ qua bước phân tích PFMEA và Pilot Run vì khách hàng giục giao gấp, dẫn đến hỏng hàng loạt ngay trên đơn hàng đầu tiên.",
    "Không cập nhật lại định mức BOM và Cycle Time thực tế sau Pilot Run, khiến giá thành tính toán bị lỗ so với thực tế chạy chuyền."
  ],
  "checklist": [
    "Quy trình NPI chuẩn kèm các cổng phê duyệt (Stage-Gate Checklist) từ thiết kế đến sản xuất đại trà.",
    "Bảng đánh giá khả thi sản xuất (DFM Review) và Kế hoạch tiến độ NPI (Master Schedule).",
    "Hồ sơ kỹ thuật chuyển giao: MBOM, Process Flow, PFMEA, Control Plan và Visual SOP.",
    "Báo cáo kết quả chạy thử Pilot Run (Open Issue List, FTY %, Cycle Time) và Biên bản nghiệm thu bàn giao sản xuất hàng loạt (MP Sign-off)."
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
