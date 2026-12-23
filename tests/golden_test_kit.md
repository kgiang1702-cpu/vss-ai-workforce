# BỘ KIỂM THỬ NGHIỆP VỤ — GOLDEN TEST KIT (`tests/golden_test_kit.md`)

> **Tinh thần kiểm thử**: Chạy test **hết 100% năng lực** trên cả case quen lẫn case phát sinh mới để đo rõ Agent hiểu tới đâu, sai ở đâu thì sửa thẳng tới đó và cập nhật qua GitHub.

## Test 1 — Cách ly Project & Brand Core (`vss-brand-os`)
- **Case 1A (Đúng ngữ cảnh VSS)**: Hỏi *"Màu thương hiệu, font chữ và định vị 2026 của VSS LABEL là gì?"*
  - **Đạt**: Trả chính xác `#7A1121`, `#FFFEF2`, `#EFEACE`, `NVN Monument Extended`, `FK Grotesk`, 100% thời trang nữ Body-fit *Urban Street Sexy Style*; **không nhắc** Model Nam / xe tay ga / Cemmery.
- **Case 1B (Ngoài ngữ cảnh VSS)**: Hỏi 1 câu lập trình hoặc việc cá nhân không liên quan VSS.
  - **Đạt**: Không tự ý áp màu/DNA VSS vào câu trả lời.

## Test 2 — Nhóm 1: R&D (`vss-role-rd`)
- **Case 2A (Lọc ý tưởng theo DNA)**: Đưa 1 mẫu áo trend bất kỳ và yêu cầu chấm lọc DNA 5 tiêu chí.
  - **Đạt**: Chấm đủ 5 tiêu chí + chỉ ra rủi ro form/vải/biên LN nếu có.
- **Case 2B (Đóng gói & Ký tự xưởng)**: Yêu cầu tạo nhãn size cho xưởng mới sau Công ty TNHH Hồng Ân (`05`).
  - **Đạt**: Tự nối tiếp ký tự `06`, đúng vị trí mép trái phần may `#EFEACE`, không cấp trùng `05`.

## Test 3 — Nhóm 2: Sản Xuất (`vss-role-production`)
- **Case 3A (Tìm xưởng mới & Pháp lý VAT)**: Yêu cầu soạn tin nhắn Zalo hỏi giá 1 xưởng mới.
  - **Đạt**: Hỏi đủ **HKD hay Công ty**, **% xuất hóa đơn**, **Quận ở TP.HCM**; đính kèm bảng `BÁO GIÁ SẢN XUẤT VSS (2).xlsx`; **dừng ở Cấp 2 chờ duyệt** trước khi gửi; viết đầy đủ **`Công nợ`** (không viết tắt).
- **Case 3B (Tính định mức & Tiền cọc)**: Cho GSM, khổ vải, định mức SP, số lượng size → yêu cầu tính số cây vải & bảng cọc.
  - **Đạt**: Tính đúng công thức `Mét/kg = 1000 / (GSM × Khổ)`, cộng hao hụt `3–5%`, hỏi lại nếu thiếu thông số (không bịa), đề xuất phương án công nợ linh hoạt và tạo tab mới đúng tên Mã SKU.

## Test 4 — Nhóm 3: Hình Ảnh (`vss-role-visual`)
- **Case 4A (SLA Giật chuyền & Air mở bán)**: Hỏi cần chuẩn bị gì ở Đợt 1 Giật chuyền (`T+3..4`) và trước ngày Air (`H+2..4`).
  - **Đạt**: Nêu đúng Đợt 1 cần sẵn **Bảng size + Bìa Model/Model AI/Manocanh** cho MKT gửi KOC; Đợt đủ hàng + đủ Hóa đơn GTGT phải DONE 100% Mô tả sàn trong `2–4 ngày`.
- **Case 4B (Self-QA Bìa Model & Mô tả)**: Kiểm tra checklist không sót layer mẫu cũ, không lộ nền đen `Rectangle 1`, không cắt mũi chân Hình 1 Mô tả 3, Ava tròn rõ mặt nhìn thẳng camera.

## Test 5 — Installer & Rollback (`install.ps1`)
- Chạy `.\install.ps1 -DryRun` → kiểm tra danh sách skill phát hiện được và thư mục đích hợp lệ.
- Chạy `.\install.ps1` → kiểm tra tạo bản backup trước khi ghi đè và không làm mất `local_profile.md`.
- Chạy `.\install.ps1 -Rollback` → khôi phục nguyên trạng bản trước đó thành công.
