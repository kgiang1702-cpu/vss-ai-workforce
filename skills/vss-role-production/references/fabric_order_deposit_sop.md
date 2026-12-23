# QUY TRÌNH TÍNH TIỀN ĐẶT CỌC VẢI & ĐƠN HÀNG (`vss-fabric-order-deposit`)

## 1. Mục đích
Lập bảng tính minh bạch để báo cáo **Kế toán & Founder** chuẩn bị dòng tiền, cân nhắc số lượng đơn hàng, lên kế hoạch phù hợp và trao đổi với xưởng sắp xếp chuyền.

## 2. File đích bắt buộc
- **[BẢNG TÍNH TIỀN CỌC ĐƠN+ VẢI](https://docs.google.com/spreadsheets/d/11ar2c3UI8LcujMgZ_Uli0krqMen3E2ZteZMs2DBYeZE/edit?gid=127636024#gid=127636024)** (`Sheet ID: 11ar2c3UI8LcujMgZ_Uli0krqMen3E2ZteZMs2DBYeZE`).
- **Quy tắc tạo tab**: Mỗi SKU hoặc đợt vải mới → **tạo 1 sheet tab mới đặt tên đúng Mã SKU** (vd: `ATL09`, `QD02`) ngay trong file tổng này (không ghi đè tab cũ).

## 3. Hai Mẫu Bảng Chuẩn (Đối chiếu trực tiếp từ file tổng)
### Mẫu A — Tính tiền đặt cọc vải (theo tab `Tổng vải đặt nylon`, `gid=127636024`)
- Cột: `MÃ HÀNG | HÌNH ẢNH | MÀU | MÃ MÀU | SỐ LƯỢNG VẢI (cây) | SỐ LƯỢNG VẢI (kg) | TỔNG TIỀN` (kèm bảng phân bổ `SỐ LƯỢNG SẢN XUẤT` theo từng size `S / M / L / XL`).
- Tổng hợp cuối bảng: `TỔNG SỐ` → `CỌC VẢI (vd 20% hoặc theo thỏa thuận NCC)`.

### Mẫu B — Tính tiền đặt cọc đơn hàng sản xuất (theo tab `QD01`)
- Cột: `STT | MÃ HÀNG | MÀU | SỐ LƯỢNG SẢN XUẤT (vd 85S-60M-25L) | TỔNG SL DỰ TÍNH | ĐƠN GIÁ 1 SP (ĐÃ GỒM NPL - CHƯA VAT) | TỔNG TIỀN ĐƠN HÀNG (CHƯA VAT)`. *(Có thể đặt song song 2 cột để so sánh nhiều phương án NCC vải, vd Vải chị Lộc vs Vải anh Lực).*
- Tổng hợp cuối bảng (áp dụng **Công nợ linh hoạt** theo dòng SP/Công nợ):
  1. `TỔNG TIỀN ĐƠN HÀNG (CHƯA VAT)`
  2. `TỔNG ĐƠN HÀNG (SAU VAT 8%)`
  3. `CỌC / TẠM ỨNG ĐƠN HÀNG` *(linh hoạt: 50–60% nếu không Công nợ vải; 30–40% với hàng quay vòng nhanh; 0% với restock vải sẵn tùy xưởng)*
  4. `THANH TOÁN KHI NHẬN HÀNG` *(vd 20% sau 5 ngày hoặc 30% khi giao hàng)*
  5. `CÔNG NỢ CÒN LẠI` *(vd 20% sau 14 ngày hoặc 20–30 ngày sau IQC + đủ Hóa đơn GTGT)*
