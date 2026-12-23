# KHO TASK SKILLS CHI TIẾT (`task-skills/`)

Thư mục này dùng để tích hợp **tất cả các Skill nghiệp vụ nhỏ** theo đúng 3 nhóm phòng ban:
- `task-skills/rd/` — Các skill của **Nhóm 1: Nghiên Cứu Phát Triển** (HSSP, Techpack, Quy cách đóng gói & Gắn nhãn...)
- `task-skills/production/` — Các skill của **Nhóm 2: Sản Xuất** (QLSX Sync, PDF Ưu tiên chuyền, Tính tiền cọc vải/đơn hàng, Tìm xưởng & Zalo...)
- `task-skills/visual/` — Các skill của **Nhóm 3: Hình Ảnh** (Thông tin mô tả sàn 7 module, Bộ phối, Model AI, Trang trí Web Haravan...)
- `task-skills/shared/` — Các skill quản trị dùng chung (`update-ai-training-tracker`, `review`, `lite`)

## Quy tắc khi thêm 1 Skill mới đã train xong
1. Thả thư mục skill (có file `SKILL.md`) vào đúng nhóm `task-skills/<nhóm>/<tên-skill>/`.
2. Cập nhật 1 dòng vào `links_to_task_skills.md` và `CHANGELOG.md`, tăng `VERSION +0.1`.
3. Khi thành viên khác chạy `.\install.ps1` (hoặc `./install.sh`), bộ cài tự động quét cả `skills/` lẫn `task-skills/*/*/` và cài đồng bộ vào mọi Agent trên máy!
