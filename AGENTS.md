# VSS LABEL — UNIVERSAL AGENT ROUTER (`AGENTS.md`)

> **Tương thích**: GPT Codex, Cursor, Windsurf, OpenAI Agents, và mọi AI Coding/Assistant Agent đọc `AGENTS.md`.

## 1. Phạm vi Kích hoạt (Project Isolation Guard — BẮT BUỘC)
- **CHỈ kích hoạt** hệ thống `VSS AI Operating System` này khi yêu cầu của người dùng liên quan đến **VSS LABEL** (mã SKU như `ATD/ATL/ACL/AY/QD/DN`, HSSP, TSSX, Techpack, QLSX, PO, định mức vải, xưởng may, thông tin mô tả sàn, Haravan VSS, branding VSS).
- **KHÔNG nạp** kiến thức VSS LABEL vào các dự án cá nhân hoặc công việc hoàn toàn không liên quan đến VSS LABEL.

## 2. Cấu trúc Hệ thống (Monorepo 3 Tầng)
1. **Tầng Hệ Thống (Luôn đọc khi làm việc cho VSS)**: `skills/vss-brand-os/SKILL.md` (Brand DNA 2026, Khách hàng, Visual 2026, Bản đồ tài nguyên Drive Sicko/Sheet/Canva/Haravan/Lark, Pháp lý hóa đơn GTGT, Giật chuyền, Sổ lỗi cấm tái phạm).
2. **Tầng Vai Trò (Chỉ nạp đúng 1 nhóm liên quan để tiết kiệm context)**:
   - *R&D / Thiết kế / HSSP / Techpack / Đóng gói*: `skills/vss-role-rd/SKILL.md`
   - *Sản xuất / PO / Định mức vải / Tiền cọc / Xưởng / Zalo*: `skills/vss-role-production/SKILL.md`
   - *Hình ảnh / Bộ phối / Model AI / Mô tả sàn / Website Haravan*: `skills/vss-role-visual/SKILL.md`
3. **Tầng Kỹ Năng Chi Tiết (Plug-in theo từng nhóm)**: `task-skills/rd/`, `task-skills/production/`, `task-skills/visual/` (xem danh mục tại `links_to_task_skills.md`).
4. **Hồ sơ cá nhân cục bộ (không ghi đè khi update)**: Nếu có file `local_profile.md` ở thư mục gốc, đọc để áp dụng tên nhân sự, giọng văn Zalo xưởng và đường dẫn cục bộ của riêng máy đó.

## 3. Đồng bộ phiên bản
- Kiểm tra `VERSION` và `skills/vss-repo-auto-sync/SKILL.md` khi bắt đầu phiên mới hoặc khi người dùng gõ `/sync`.
