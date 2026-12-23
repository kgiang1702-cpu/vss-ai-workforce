# UX/UI & TRANG TRÍ WEBSITE HARAVAN THEO BRAND DNA 2026

## 1. Hệ Design Tokens Website VSS LABEL (`Omni ~ Haravan`)
- **Nền chủ đạo**: Kem ấm **`#FFFEF2`** (màu nền web chính) & Trắng sạch **`#FFFFFF`** (dropdown/drawer/card nổi).
- **Màu nhấn thương hiệu**:
  - Đỏ rượu Burgundy **`#7A1121`** (announcement bar, logo `SS` footer, CTA chính `THÊM VÀO GIỎ` / `ĐĂNG NHẬP` / `ĐĂNG KÝ`, nút nổi Back-to-top & Chat).
  - Ink Charcoal **`#231F20`** / Đen **`#000000`** (header sticky, chữ chính, nút `MUA NGAY` / `THANH TOÁN`).
  - Viền mảnh **`#E9E1D6`** (tham chiếu *Sổ giá VSS*); Beige **`#EFEACE`** (nền phụ/card nhẹ).
- **Typography** *(lưu ý chọn 1 chuẩn khi lên live)*:
  - *Theo `CODE WEB PDF.pdf` (trang 1) & 2 video giao diện*: **`Neue Einstellung`** (9 weights Thin→Black, hỗ trợ tiếng Việt).
  - *Theo `VSS LABEL BRANDING MỚI.pdf`*: **`NVN Monument Extended`** (Headline in hoa, tracking thoáng) + **`FK Grotesk`** (Body / Giá / Mô tả / Thông số).

## 2. Nguồn Tham Chiếu Gốc (Bắt buộc đối chiếu trước khi code/design Web)
- **Bộ Brief Web 2026** *(đã có trên Google Drive tại `VSS 2026/VSS_Branding/2026/CODEWEB/` — gắn URL web `drive.google.com` khi đăng nhập `gdrive` hoặc dán link chia sẻ)*:
  - **`CODE WEB PDF.pdf`** (42 trang): Spec Design System (`p01`), PC (`p02–p22`), Mobile (`p23–p41`).
  - **`GIAO DIỆN PC.mp4`** (~13 MB): Video chuẩn bố cục & hiệu ứng tương tác trên **Desktop**.
  - **`GIAO DIỆN MOBILE.mp4`** (~13.7 MB): Video chuẩn bố cục & hiệu ứng tương tác trên **Mobile**.
  - *(Ghi chú: `CODE WEB.zip` chứa bản sao 2 video trên — loại bỏ hoàn toàn các ảnh `.jpg` streetwear nam SS24 cũ trong `Web - Layout/`).*
- **Live UX Reference**: **[Sổ giá VSS](https://so-gia-vss.vss-label-koc-team.workers.dev/)** (tham chiếu responsive `<600px` stacked card, touch target `44px`, slide-over drawer).

## 3. Quy Tắc Hiệu Ứng & Tương Tác Chuẩn (Rút từ `GIAO DIỆN MOBILE.mp4` + `CODE WEB PDF.pdf` — `GIAO DIỆN PC.mp4` đã lưu nguồn tham chiếu)
1. **Announcement Bar Marquee**: Thanh `#7A1121` chạy chữ ngang liên tục (`MADE FOR YOU VSS — SS26 JUST ARRIVED`) ngay dưới thanh header đen `#000000`.
2. **Hero Wordmark Sticky + Scroll-Reveal Logo `SS`**:
   - Cụm chữ trắng **`VSS® LABEL`** giữ cố định giữa màn hình khi **3 ảnh Hero campaign** cuộn/chuyển qua phía dưới.
   - Trên Hero Slide 1: **không** hiện logo `SS` ở giữa header đen. Khi cuộn qua hết Hero vào khu `SẢN PHẨM MỚI`: logo **`SS` trắng fade-in giữa thanh header sticky**, đồng thời **`VSS® LABEL`** cuộn khuất khỏi khung.
   - Góc phải dưới (PC): nút tròn **`^` Back-to-top** `#7A1121` chỉ xuất hiện sau Hero Slide 1, nằm phía trên nút **Chat nhanh** (code lại để đổi được logo `SS`, tính năng giống Haravan).
3. **Menu Điều Hướng**:
   - **PC**: Hover `CỬA HÀNG` → dropdown trắng; hover `Áo` → flyout cấp 2 (`Áo tay lửng`, `Áo tay dài`, `Áo ba lỗ`, `Áo tay ngắn`). Hover `GIỚI THIỆU` → `Về chúng tôi`, `Liên hệ`, `Tuyển dụng`.
   - **Mobile**: Drawer trắng trượt từ **trái** (~80% chiều rộng) phủ scrim tối, gồm `TRANG CHỦ`, `CỬA HÀNG` (accordion mở rộng), `GIỚI THIỆU`, và `SẢN PHẨM ƯA THÍCH (0)`.
4. **Thẻ Sản Phẩm (`SẢN PHẨM MỚI` / `SẢN PHẨM BÁN CHẠY`)**:
   - Lưới **4 cột PC / 2 cột Mobile**, tỷ lệ ảnh **`3:4`**, badge `New` góc trái trên, icon Tim (Wishlist) góc phải trên.
   - Dưới ảnh: **Swatch màu hình dáng áo** (active có viền), Tên + SKU (`BOUTON TOP (ATN01)`), Giá (`69.000₫`), chọn size nhanh (`S M L`) + icon giỏ hàng thêm nhanh; hỗ trợ chuyển góc/360°.
5. **Trang Sản Phẩm (PDP)**:
   - PC: thumbnail dọc bên trái + ảnh lớn 3:4 · Mobile: gallery trượt ngang.
   - Swatch hình dáng áo (tự xuống dòng gọn trên Mobile), nhãn màu đang chọn, `Bảng size` modal, `Số lượng (- / +)`, **CTA xếp dọc full-width trên Mobile**: `#7A1121` **`THÊM VÀO GIỎ`** + `#231F20` **`MUA NGAY`**, 3 accordion (`Thông tin sản phẩm`, `Chính sách vận chuyển`, `Chính sách đổi trả`), phía dưới là `CÓ THỂ BẠN SẼ THÍCH` & `SẢN PHẨM ĐÃ XEM`.
6. **Cart Drawer & Chuyển Trang**:
   - **Chuyển trang**: crossfade nhẹ.
   - **Cart Drawer**: trượt từ **phải** phủ scrim tối, thanh `MIỄN PHÍ GIAO HÀNG TOÀN QUỐC`, list SP (`-/+`, nút thùng rác), link `Xem chi tiết giỏ hàng` (Mobile), nút dính đáy đen **`THANH TOÁN | <tổng tiền>`**.
7. **Popup Đăng Nhập / Đăng Ký**:
   - Modal giữa màn hình fade-in, 2 tab `ĐĂNG NHẬP` / `ĐĂNG KÝ` gạch chân active.
   - **Rule UX đặc thù ô `Ngày sinh*`**: **KHÔNG bật lịch datepicker mặc định** — khi bấm vào cho gõ trực tiếp dạng **`dd/mm/yyyy`**.
8. **Trang Thanh Toán (Checkout)**:
   - PC 2 cột / Mobile có thanh accordion **`Xem / Ẩn đơn hàng (N sản phẩm)`** thu gọn phía trên.
   - Đủ các khối: `THÔNG TIN GIAO HÀNG`, `HÌNH THỨC VẬN CHUYỂN`, `PHƯƠNG THỨC THANH TOÁN` (`COD` / `Chuyển khoản ngân hàng` / `QR - Techcombank`), **`HOÁ ĐƠN ĐIỆN TỬ`** (`Yêu cầu xuất`), Mã khuyến mãi (`Áp dụng`), Checkbox gọi xác thực đơn hàng, nút **`Hoàn tất đơn hàng`**.
9. **Footer**: Logo `SS` đỏ rượu + `MADE FOR YOU / To make you feel more like yourself`, cột `LIÊN HỆ` (`0703 030 331`, `vssclub.vn@gmail.com`, `MON - SAT 08:00 AM - 10:00 PM`, FB/IG/TikTok/Shopee), `HỖ TRỢ` (4 chính sách), `GIỚI THIỆU`, `ĐĂNG KÝ ĐỂ NHẬN THÔNG TIN` + `© 2026 Bản quyền thuộc về VSSLABEL`.

## 4. Phân Quyền & Kiểm Duyệt
- **Phân quyền Cấp 2**: Mọi bản thiết kế banner, layout trang chủ hay chỉnh sửa theme Haravan đều xuất bản preview (PNG/HTML mockup) cho team duyệt trước khi áp dụng trực tiếp lên Website live.
