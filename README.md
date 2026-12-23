# VSS LABEL — AI OPERATING SYSTEM (`vss-ai-workforce` v1.1)

Hệ điều hành **Nhân sự AI dùng chung** cho phòng **R&D & Design của VSS LABEL** — thiết kế theo mô hình **Monorepo 3 Tầng**, chạy mượt trên **mọi nền tảng AI Agent** (**Antigravity, GPT Codex, Claude Code, Cursor, Windsurf, Gemini**).

## 1. Cấu trúc Monorepo (Tích hợp sẵn cả System + 3 Role Agents + Kho Task Skills)
```text
vss-ai-workforce/
├── AGENTS.md                  # Router chuẩn cho GPT Codex, Cursor, Windsurf
├── CLAUDE.md                  # Router chuẩn cho Claude Code
├── GEMINI.md                  # Router chuẩn cho Antigravity & Gemini CLI
├── install.ps1 / install.sh   # Bộ cài 1 chạm (tự backup + hỗ trợ -Rollback)
├── VERSION · CHANGELOG.md     # Quản lý phiên bản & nhật ký thay đổi
├── .gitignore                 # Bảo vệ local_profile.md không bị ghi đè
├── local_profile.example.md   # Mẫu hồ sơ cá nhân (GIANG / LINH / XUÂN)
├── skills/                    # [TẦNG 1 & 2] Hệ thống lõi & 3 Vai trò AI
│   ├── vss-brand-os/          # Bộ não thương hiệu 2026, Bản đồ file, Sổ lỗi
│   ├── vss-repo-auto-sync/    # Tự kiểm tra VERSION & đồng bộ update
│   ├── vss-role-rd/           # Nhóm 1: Creative Director & Fashion Designer
│   ├── vss-role-production/   # Nhóm 2: Sản Xuất, Merchandiser & QC/QA
│   └── vss-role-visual/       # Nhóm 3: Art Director, Graphic & UX/UI
├── task-skills/               # [TẦNG 3] Tích hợp các Skill chi tiết theo từng nhóm
│   ├── rd/                    # (HSSP, Techpack, Đóng gói & Gắn nhãn...)
│   ├── production/            # (QLSX Sync, PDF Ưu tiên chuyền, Cọc vải...)
│   ├── visual/                # (Thông tin mô tả sàn 7 module, Model AI, Web...)
│   └── shared/                # (AI Training Tracker, /review, /lite)
└── tests/
    └── golden_test_kit.md     # Bộ kiểm thử nghiệp vụ 100% năng lực cho 3 nhóm
```

## 2. Cài đặt 1 chạm cho mọi thành viên (GIANG / LINH / XUÂN)
1. Clone hoặc tải Private Repo về máy:
   ```powershell
   git clone https://github.com/kgiang1702-cpu/vss-ai-workforce.git
   cd vss-ai-workforce
   ```
2. Tạo hồ sơ cá nhân (chỉ làm 1 lần, không bao giờ bị ghi đè khi update):
   ```powershell
   copy local_profile.example.md local_profile.md
   ```
3. Chạy bộ cài 1 chạm (tự phát hiện Antigravity, Claude Code, GPT Codex, Cursor + tự sao lưu bản cũ):
   - **Windows**: `.\install.ps1` *(thêm `-DryRun` để kiểm tra trước; dùng `.\install.ps1 -Rollback` nếu muốn quay lại bản cũ)*
   - **macOS / Linux**: `bash ./install.sh` *(dùng `bash ./install.sh --rollback` để khôi phục)*
4. **Dùng trên Web AI (ChatGPT / Gemini Gem / Claude Project)**: Tải file `AGENTS.md` + `skills/vss-brand-os/SKILL.md` + `SKILL.md` của nhóm vai trò bạn đang dùng vào mục Knowledge.

## 3. Quy tắc Cách ly Project & Phát hành (Release / Rollback)
- **Không làm nhiễu project ngoài**: `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` chỉ kích hoạt Brand OS khi tác vụ liên quan đến **VSS LABEL**.
- **Quy trình phát hành bản mới**: Chạy kiểm thử theo `tests/golden_test_kit.md` → team duyệt → tăng `VERSION +0.1` + ghi `CHANGELOG.md` → đẩy lên `main` → thành viên chạy `.\install.ps1` (hoặc `/sync`) để đồng bộ.
