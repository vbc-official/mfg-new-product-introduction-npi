#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
