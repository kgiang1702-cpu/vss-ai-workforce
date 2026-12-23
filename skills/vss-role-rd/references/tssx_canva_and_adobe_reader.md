# ĐỌC THÔNG SỐ SẢN XUẤT (TSSX) ĐA NGUỒN — CANVA & ADOBE ILLUSTRATOR

Phòng R&D vận hành song song **2 nguồn Thông Số Sản Xuất (TSSX)**:
1. **Nguồn Canva (GIANG sử dụng)**:
   - File chính thức: **[THÔNG SỐ SẢN XUẤT](https://canva.link/l6rsgncfuxmmkuy)** (`Canva ID: DAHQMQu0_HY`, 62 trang).
   - Truy xuất qua Canva MCP (`read-design` theo `page_indices` tương ứng mã SKU) hoặc export PDF.
2. **Nguồn Adobe Illustrator (chị LINH Design sử dụng)**:
   - File `.ai` hoặc `.pdf` lưu trong thư mục Techpack/TSSX trên Drive chung / máy cục bộ (vd: `BVKT/TECHPACK/TECH PACK-TLKT/VSS27SS - TECHPACK.ai`, `VSS-TECH PACK -2509.ai`).
   - Khi chị Linh lưu file mới vào thư mục, Agent đọc thông số bằng 1 trong 2 cách:
     - **Với `.pdf` / `.ai` có PDF-compatible stream**: Trích xuất text trực tiếp hoặc render trang thành PNG kiểm tra bằng mắt.
     - **Với `.ai` mở qua Illustrator COM**: Chạy script JSX đọc toàn bộ `doc.textFrames` theo tọa độ `(x, y)` để tái dựng bảng thông số chính xác từng mm, không gõ tay sai lệch.
3. **Nguyên tắc đối chiếu**: Trước khi làm Bảng Size (Mô tả 2) hoặc Techpack, luôn xác nhận đâu là **bản TSSX mới nhất** (Canva hay Adobe của chị Linh) để tránh lệch số đo giữa sản xuất và sàn TMĐT.
