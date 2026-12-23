# DANH MỤC TÍCH HỢP TASK SKILLS (`task-skills/`)

> **Kiến trúc Monorepo chuẩn**: Toàn bộ các Skill chi tiết sau khi train xong đều có thể đặt trực tiếp vào đúng thư mục con trong `task-skills/` của repo này (hoặc liên kết qua GitHub Private). **Tuyệt đối không hardcode đường dẫn ổ `D:\` cục bộ** để mọi máy (Windows / macOS — GIANG, LINH, XUÂN) dùng chung 100%.

| Nhóm sở hữu | Thư mục tích hợp trong Repo | Tên Task Skill | Repo GitHub (nếu tách riêng) | Trạng thái | Công dụng chính |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **Nhóm 1 — R&D** | `task-skills/rd/vss-hssp/` | `vss-hssp` | `kgiang1702-cpu/vss-hssp` | Đang hoàn thiện | Tạo HSSP + chỉnh ảnh fitting + bảng size XS–XL |
| **Nhóm 1 — R&D** | `task-skills/rd/update-hssp/` | `update-hssp` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | `DONE HSSP <SKU>`: xuất PDF Canva, dán link Sheet, gửi Lark `VSS LABEL 2026` |
| **Nhóm 1 — R&D** | `task-skills/rd/techpack/` | `techpack` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | Callout thông số đo Techpack (áo sáng → đỏ, áo tối → vàng) |
| **Nhóm 1 — R&D** | `task-skills/rd/packaging-labeling/` | `vss-packaging-labeling-ai` | *(Đang train)* | Chờ train | Quy cách đóng gói, gắn nhãn & tự cấp ký tự xưởng (`05` → `06`, `07`...) |
| **Nhóm 2 — Sản Xuất** | `task-skills/production/qlsx-task-sync/` | `qlsx-task-sync` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | Đọc `QLSX CHUNG - ĐƠN ĐẶT`, phân biệt Mẫu Mới vs Restock, tick `LÊN CHUYỀN` |
| **Nhóm 2 — Sản Xuất** | `task-skills/production/pdf-ke-hoach-uu-tien-sx/` | `pdf-ke-hoach-uu-tien-sx` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | Xuất PDF 1 trang A4 Kế hoạch ưu tiên chuyền gửi xưởng |
| **Nhóm 2 — Sản Xuất** | `task-skills/production/fabric-order-deposit/` | `vss-fabric-order-deposit` | *(Đang train)* | Chờ train | Tính tiền đặt cọc vải & đơn hàng, tự tạo tab SKU trong `BẢNG TÍNH TIỀN CỌC ĐƠN+ VẢI` |
| **Nhóm 3 — Hình Ảnh** | `task-skills/visual/vss-thong-tin-mo-ta-san/` | `vss-thong-tin-mo-ta-san` | `kgiang1702-cpu/vss-thong-tin-mo-ta-san` | Hoàn thiện (v1.6) | Trọn bộ 7 module Thông tin mô tả sàn (PNG, Biến thể, Combo, Bảng size, Mô tả 1/3/4, Bìa AI + Model) |
| **Quản trị chung** | `task-skills/shared/update-ai-training-tracker/` | `update-ai-training-tracker` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | Cập nhật Master HTML `AI Training Tracker` trên Google Drive (F5 xem ngay) |
| **Quản trị chung** | `task-skills/shared/review/` · `lite/` | `review`, `lite` | *(Sẽ gộp vào Monorepo)* | Hoàn thiện | Menu duyệt `/review` & chế độ tiết kiệm quota `<5%` `/lite` |

> **Lưu ý Skill phụ cục bộ (không đưa vào Repo chung)**: `task-ca-nhan-auto-tick` (`TASK CÁ NHÂN`) là add-on riêng trên máy GIANG để theo dõi tiến độ Agent Intern giai đoạn đầu.
