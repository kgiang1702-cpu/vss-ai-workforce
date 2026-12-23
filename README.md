# VSS LABEL — AI WORKFORCE (`vss-ai-workforce` v1.0)

Hệ sinh thái **Nhân sự AI chính thức** cho phòng **R&D & Design của VSS LABEL**, tương thích đa nền tảng (**Antigravity, GPT Codex, Claude Code, Gemini**).

## Kiến trúc 3 Tầng
1. **Tầng 1 — Bộ não thương hiệu chung (`skills/vss-brand-os`)**: Brand DNA 2026, Chân dung khách hàng, Nhận diện thị giác (`#7A1121`, `#FFFEF2`, `NVN Monument Extended`, `FK Grotesk`), Bản đồ tài nguyên (Drive Sicko, Google Sheets, Canva, Haravan, Lark), Tác phong & Phân quyền 3 cấp, Sổ lỗi cấm tái phạm.
2. **Tầng 2 — 3 Nhân sự AI chính thức**:
   - **`skills/vss-role-rd`** — Creative Director & Fashion Designer (Bộ não chính R&D).
   - **`skills/vss-role-production`** — Chuyên viên Sản Xuất, Merchandiser & QC/QA.
   - **`skills/vss-role-visual`** — Art Director, Graphic & UX/UI Designer.
3. **Hệ thống Đồng bộ Tự động (`skills/vss-repo-auto-sync`)**: Mỗi khi mở phiên mới hoặc gõ `/sync`, Agent tự đối chiếu `VERSION` với GitHub, thông báo `CHANGELOG` mới và tự tải bản cập nhật cho cả team (**GIANG – LINH – XUÂN**).

## Cài đặt nhanh trên máy mới (GIANG / LINH / XUÂN)
1. Clone Private Repo về máy:
   ```powershell
   git clone https://github.com/kgiang1702-cpu/vss-ai-workforce.git
   ```
2. Copy `local_profile.example.md` → `local_profile.md` và điền thông tin/giọng văn riêng của bạn (file này không bị ghi đè khi update).
3. Chạy đồng bộ vào thư mục skills của công cụ bạn dùng:
   - **Antigravity**: Copy 5 thư mục trong `skills/` vào `%USERPROFILE%\.gemini\config\skills\` (hoặc chạy `skills\vss-repo-auto-sync\scripts\sync_repo.ps1`).
   - **Claude Code / GPT Codex**: Trỏ/copy thư mục `skills/` vào thư mục skills của dự án hoặc `~/.claude/skills` / `~/.codex/skills`.
   - **Gemini Web/Gem**: Tải `skills/vss-brand-os/SKILL.md` + `SKILL.md` của vai trò tương ứng làm Knowledge.

## Kết nối Task Skills thực thi
Xem danh sách đầy đủ các Task Skills cắm rời tại [links_to_task_skills.md](links_to_task_skills.md).
