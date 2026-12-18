# Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Kho độc lập:** `vbc-official/mfg-new-product-introduction-npi` | **Giấy phép:** MIT

Quản lý có hệ thống quá trình chuyển giao sản phẩm mới từ phòng R&D sang sản xuất hàng loạt (NPI) qua các cổng kiểm soát (Stage-Gate): từ làm mẫu kỹ thuật, phân tích PFMEA, chạy thử Pilot Run đến nghiệm thu sản xuất đại trà (Mass Production).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Sản phẩm mới thiết kế xong ở phòng R&D chạy mẫu rất đẹp, nhưng khi đưa xuống xưởng sản xuất hàng loạt lại phát sinh hàng loạt lỗi, năng suất thấp và thiếu vật tư.
- Doanh nghiệp cần quy trình chuẩn hóa việc tiếp nhận đơn hàng OEM/ODM mới từ khách hàng quốc tế.
- Cần kiểm soát đầy đủ bộ hồ sơ kỹ thuật (BOM, SOP, Control Plan, PFMEA) trước khi bấm nút chạy đơn hàng lớn đầu tiên.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mfg-new-product-introduction-npi` để thực hiện: Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình đưa sản phẩm mới vào sản xuất hàng loạt (NPI / Pilot Run)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Quy trình NPI (New Product Introduction) và Mô hình cổng giai đoạn (Stage-Gate Process) trong quản trị phát triển sản phẩm.
- Khung tham chiếu APQP (Advanced Product Quality Planning - Hoạch định chất lượng sản phẩm nâng cao) và PPAP (Quy trình phê duyệt sản xuất).
- Tiêu chuẩn ISO 9001:2015 điều khoản 8.3 (Thiết kế và phát triển sản phẩm) và 8.5.6 (Kiểm soát thay đổi).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hồ sơ thiết kế sản phẩm (Design Package)** | Bản vẽ 2D/3D, thông số kỹ thuật, yêu cầu chất lượng khách hàng, mẫu vật lý chuẩn (Golden Sample). |
| **Thông tin đơn hàng dự kiến** | Sản lượng dự báo (Volume), ngày cam kết giao lô đầu tiên (Launch Date) và giá mục tiêu. |
| **Năng lực xưởng và nhà cung cấp** | Danh mục máy móc hiện có, khuôn mẫu/đồ gá cần chế tạo mới và Lead Time của các nguyên vật liệu mới. |
| **Tiêu chuẩn thử nghiệm và phê duyệt** | Các bài test độ bền, an toàn, tiêu chuẩn pháp lý và điều kiện nghiệm thu Pilot Run từ khách hàng. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Hồ sơ thiết kế sản phẩm (Design Package)": "<Bản vẽ 2D/3D, thông số kỹ thuật, yêu cầu chất lư>",
  "Thông tin đơn hàng dự kiến": "<Sản lượng dự báo (Volume), ngày cam kết giao lô >",
  "Năng lực xưởng và nhà cung cấp": "<Danh mục máy móc hiện có, khuôn mẫu/đồ gá cần ch>",
  "Tiêu chuẩn thử nghiệm và phê duyệt": "<Các bài test độ bền, an toàn, tiêu chuẩn pháp lý>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Giai đoạn 1: Đánh giá tính khả thi sản xuất (DFM & Feasibility Review)
  - Tổ chức họp liên phòng ban (R&D, Kỹ thuật, Sản xuất, QC, Mua hàng) rà soát bản vẽ để góp ý tối ưu cho sản xuất (DFM - Design for Manufacturability) trước khi chốt thiết kế.
  - Lập Kế hoạch tiến độ tổng thể NPI (NPI Master Timeline) lùi từ ngày giao hàng dự kiến, xác định các hạng mục cần đầu tư khuôn/đồ gá/máy mới.

### Bước 2: Giai đoạn 2: Chuẩn bị kỹ thuật, PFMEA và Kế hoạch kiểm soát (Control Plan)
  - Xây dựng BOM sản xuất (MBOM), Sơ đồ quy trình công nghệ (Process Flow) và Phân tích sai lỗi tiềm ẩn (PFMEA) để phòng ngừa rủi ro công đoạn trước khi chạy.
  - Thiết lập Kế hoạch kiểm soát (Control Plan), bộ Visual SOP nháp, mẫu chuẩn (Golden Sample) và chuẩn bị dụng cụ kiểm tra.

### Bước 3: Giai đoạn 3: Chạy thử nghiệm kỹ thuật (EVT/DVT - Engineering Trial)
  - Chạy lô nhỏ (ví dụ 20-50 sản phẩm) để kiểm tra tính khớp nối của linh kiện, độ ổn định của khuôn mẫu/đồ gá và hiệu chỉnh thông số máy.
  - Ghi nhận toàn bộ vấn đề kỹ thuật (Open Issue List), xử lý xong mới được chuyển sang bước tiếp theo.

### Bước 4: Giai đoạn 4: Chạy thử sản xuất (Pilot Run / PVT) trên chuyền thật
  - Chạy thử với cỡ lô đại diện (ví dụ 300-1.000 sản phẩm hoặc 1 ca liên tục) trên chính chuyền sản xuất thật, bằng công nhân thật và tốc độ mục tiêu.
  - Đo lường năng lực quá trình (Cp/Cpk sơ bộ), tỷ lệ đạt FTY, thời gian chu kỳ thực tế (Cycle Time) so với định mức tính giá thành.

### Bước 5: Giai đoạn 5: Nghiệm thu bàn giao sang Sản xuất hàng loạt (Mass Production Sign-off)
  - Tổ chức họp đánh giá kết quả Pilot Run (Gate Review): chỉ ký phê duyệt cho chạy đại trà khi đạt đủ tiêu chí FTY, năng suất và 100% lỗi nghiêm trọng đã được đóng.
  - Bàn giao chính thức bộ hồ sơ hoàn chỉnh (Final BOM, Final SOP, Control Plan, Golden Sample) cho bộ phận Sản xuất và QC.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc Gate Review: Không được phép bỏ qua Pilot Run để nhảy thẳng từ mẫu R&D sang sản xuất hàng loạt (trừ hàng lặp lại y hệt thiết kế cũ).
- Tiêu chí vượt qua Pilot Run điển hình: Năng suất đạt >= 85-90% định mức mục tiêu, tỷ lệ đạt lần đầu FTY >= 95% (hoặc theo thỏa thuận), không có lỗi Critical.
- Mọi vật tư mẫu dùng cho Pilot Run phải được kiểm tra chất lượng đầu vào (IQC) tương tự hàng sản xuất thật.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Phòng R&D tự làm mẫu bằng tay rất khéo nhưng không tính đến việc công nhân trên chuyền không thể thao tác nhanh và đồng đều như vậy.
- [!] Bỏ qua bước phân tích PFMEA và Pilot Run vì khách hàng giục giao gấp, dẫn đến hỏng hàng loạt ngay trên đơn hàng đầu tiên.
- [!] Không cập nhật lại định mức BOM và Cycle Time thực tế sau Pilot Run, khiến giá thành tính toán bị lỗ so với thực tế chạy chuyền.

### Checklist đầu ra bắt buộc
- [ ] Quy trình NPI chuẩn kèm các cổng phê duyệt (Stage-Gate Checklist) từ thiết kế đến sản xuất đại trà.
- [ ] Bảng đánh giá khả thi sản xuất (DFM Review) và Kế hoạch tiến độ NPI (Master Schedule).
- [ ] Hồ sơ kỹ thuật chuyển giao: MBOM, Process Flow, PFMEA, Control Plan và Visual SOP.
- [ ] Báo cáo kết quả chạy thử Pilot Run (Open Issue List, FTY %, Cycle Time) và Biên bản nghiệm thu bàn giao sản xuất hàng loạt (MP Sign-off).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mfg-new-product-introduction-npi.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mfg-new-product-introduction-npi` (Windows) hoặc `~/.gemini/config/plugins/mfg-new-product-introduction-npi` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mfg-new-product-introduction-npi/` vào `.agents/skills/mfg-new-product-introduction-npi` hoặc `.claude/skills/mfg-new-product-introduction-npi`.

### Cấu trúc tệp trong Repository
```text
mfg-new-product-introduction-npi/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mfg-new-product-introduction-npi/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
