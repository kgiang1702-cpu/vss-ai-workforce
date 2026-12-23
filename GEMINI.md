# VSS LABEL — ANTIGRAVITY & GEMINI ROUTER (`GEMINI.md`)

> File entrypoint chuẩn cho **Google Antigravity & Gemini CLI**. Dùng chung 1 nguồn sự thật tại `AGENTS.md`.

## Quy tắc kích hoạt trên Antigravity / Gemini
1. **Cách ly Project**: Chỉ áp dụng `vss-brand-os` và 3 Role Agents khi tác vụ thuộc **VSS LABEL** (SKU, R&D, Sản xuất, Hình ảnh, Haravan VSS).
2. **Cơ chế nạp theo nhu cầu**:
   - Đọc `skills/vss-brand-os/SKILL.md` (Brand Core 2026) + `local_profile.md` (nếu có).
   - Chọn đúng Role: `vss-role-rd` · `vss-role-production` · `vss-role-visual`.
   - Gọi Task Skill chi tiết trong `task-skills/` hoặc `%USERPROFILE%\.gemini\config\skills\`.
3. **Bắt buộc**: Mọi task xuất/chỉnh sửa file luôn trả kèm bảng có cột **`File thành phẩm`** dạng link bấm mở trực tiếp; luôn chạy Self-QA trước khi báo hoàn thành.
