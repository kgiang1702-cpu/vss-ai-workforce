# CHANGELOG — `vss-ai-workforce`

## v1.1 — 2026-12-23
- **Nâng cấp theo Audit phản hồi từ GPT (8.5/10 → Chuẩn triển khai toàn team)**:
  - Bổ sung bộ 3 Universal Agent Routers ngay thư mục gốc: **`AGENTS.md`** (Codex/Cursor/Windsurf), **`CLAUDE.md`** (Claude Code), **`GEMINI.md`** (Antigravity/Gemini) kèm **Project Isolation Guard** (chỉ kích hoạt cho ngữ cảnh VSS LABEL).
  - Bổ sung bộ cài 1 chạm **`install.ps1`** (Windows) & **`install.sh`** (macOS/Linux) tự nhận diện đa nền tảng AI, tự sao lưu trước khi ghi đè và hỗ trợ **`-Rollback`**.
  - Chuẩn hóa kiến trúc **Monorepo** tích hợp sẵn thư mục **`task-skills/`** (`rd/`, `production/`, `visual/`, `shared/`) để chứa toàn bộ các Skill chi tiết theo từng nhóm Agent; xóa sạch 100% đường dẫn ổ `D:\` khỏi `links_to_task_skills.md`.
  - Bổ sung bộ kiểm thử nghiệp vụ **`tests/golden_test_kit.md`** (chạy test 100% năng lực trên cả case quen lẫn phát sinh mới).
  - Bổ sung `.gitignore` trực tiếp vào gói phát hành gốc; chuẩn hóa toàn bộ chữ **`Công nợ`** (không viết tắt) và **Thang trưởng thành 3 giai đoạn (Tháng 12 / Tháng 1–2–3 / Tháng 4–5–6)**.

## v1.0 — 2026-12-23
- Khởi tạo kiến trúc **1 Bộ não chung (`vss-brand-os`) + 3 Nhân sự AI chính thức (`vss-role-rd`, `vss-role-production`, `vss-role-visual`) + Hệ thống đồng bộ tự động (`vss-repo-auto-sync`)**.
- Khóa chuẩn **Branding 2026**, mô hình pháp lý **không sản xuất** (kiểm soát Hóa đơn GTGT từng chặng), chính sách **Công nợ linh hoạt**, tiến độ **Giật chuyền** và luồng phối hợp **R&D → Xưởng → Team Media → MKT**.
