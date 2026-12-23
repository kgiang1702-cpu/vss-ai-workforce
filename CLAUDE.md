# VSS LABEL — CLAUDE CODE ROUTER (`CLAUDE.md`)

> File entrypoint chuẩn cho **Claude Code / Claude Projects**. Toàn bộ quy tắc điều phối, cách ly project (chỉ kích hoạt cho ngữ cảnh VSS LABEL) và kiến trúc 3 tầng dùng chung 1 nguồn sự thật tại `AGENTS.md`.

## Hướng dẫn nạp ngữ cảnh cho Claude
1. **Kiểm tra ngữ cảnh**: Chỉ kích hoạt khi yêu cầu liên quan tới **VSS LABEL** (không nạp nhầm vào dự án ngoài VSS).
2. **Nạp theo nhu cầu (On-demand)**:
   - Luôn đọc `skills/vss-brand-os/SKILL.md` (+ `local_profile.md` nếu tồn tại trên máy).
   - Nạp đúng 1 vai trò tương ứng: `skills/vss-role-rd/SKILL.md` | `skills/vss-role-production/SKILL.md` | `skills/vss-role-visual/SKILL.md`.
   - Khi thực thi nghiệp vụ cụ thể, đọc thêm skill chi tiết tương ứng trong `task-skills/<nhóm>/` (hoặc `~/.claude/skills/`).
3. **Phân quyền thực tế**: Tuân thủ nghiêm Phân quyền 3 cấp (Cấp 1 tự làm · Cấp 2 soạn sẵn chờ người duyệt trước khi gửi Zalo xưởng / đăng Web / chốt tiền · Cấp 3 dừng hỏi khi thiếu số liệu gốc).
