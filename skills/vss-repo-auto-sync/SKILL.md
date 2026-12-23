---
name: vss-repo-auto-sync
version: "1.0"
description: Tự động kiểm tra phiên bản mới của Repo quy tắc chung VSS LABEL (vss-ai-workforce và các repo skill liên kết) trên GitHub Private, thông báo thay đổi (CHANGELOG) và tải cập nhật đồng bộ về máy cho toàn bộ thành viên (GIANG, LINH, XUÂN) mà không ghi đè local_profile.md.
---

# VSS REPO AUTO-SYNC (`vss-repo-auto-sync` v1.0)

## 1. Khi nào kích hoạt?
- **Tự động đầu phiên**: Mỗi khi bắt đầu 1 phiên làm việc mới với bất kỳ Nhân sự AI nào của VSS LABEL (hoặc khi người dùng gõ `/sync`, `"check update skill"`, `"đồng bộ repo mới"`).
- **An toàn tuyệt đối**: File `local_profile.md` nằm trong `.gitignore` nên **không bao giờ bị ghi đè** khi cập nhật.

## 2. Quy trình 4 bước
1. **Kiểm tra phiên bản từ xa (`git fetch`)**:
   - Chạy `scripts/sync_repo.ps1 -CheckOnly` (hoặc `git fetch origin` rồi so sánh file `VERSION` cục bộ với `origin/main:VERSION`).
2. **Nếu đã là bản mới nhất**: Không làm phiền người dùng, tiếp tục thực hiện yêu cầu chính.
3. **Nếu có bản mới hơn trên GitHub**:
   - Đọc phần mới nhất trong `origin/main:CHANGELOG.md`.
   - Thông báo ngắn gọn cho thành viên: *"Đã có bản mới `vX.Y` (hiện tại `vA.B`) — Thay đổi chính: ..."*.
   - Chạy `scripts/sync_repo.ps1` để `git pull --ff-only` và tự đồng bộ toàn bộ thư mục `skills/*` vào thư mục config của Antigravity (`%USERPROFILE%\.gemini\config\skills\`), Codex (`~/.codex/skills`), hoặc Claude (`~/.claude/skills`) nếu tồn tại.
4. **Nếu máy đang có chỉnh sửa cục bộ chưa commit (conflict)**:
   - **Không ép ghi đè (`git reset --hard`)** — dừng lại báo rõ file nào đang sửa cục bộ để người dùng chọn giữ hay gộp.
