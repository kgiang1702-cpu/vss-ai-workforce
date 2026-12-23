# BỘ CÔNG THỨC ĐỊNH MỨC & TÍNH VẢI CHUẨN MAY MẶC

## 1. Công thức cốt lõi
1. **Chiều dài 1 kg vải (mét/kg)**:
   $$\text{Mét/kg} = \frac{1000}{\text{GSM (g/m}^2\text{)} \times \text{Khổ vải sử dụng (m)}}$$
   *(Ví dụ: Vải GSM `250`, khổ `1.60m` → `1000 / (250 × 1.6) = 2.50 m/kg`.)*

2. **Số sản phẩm từ 1 kg vải (SP/kg)**:
   $$\text{SP/kg} = \frac{\text{Mét/kg}}{\text{Định mức bình quân 1 SP (m/SP)} \times (1 + \text{Hao hụt cắt})}$$
   *(Hao hụt trải/cắt/đầu tấm mặc định `3%–5%` nếu chưa có số thực tế từ giác sơ đồ).*

3. **Định mức bình quân theo tỉ lệ size**:
   $$\text{ĐM}_{\text{bq}} = \frac{\sum (\text{SL}_{\text{size } i} \times \text{ĐM}_{\text{size } i})}{\sum \text{SL}_{\text{size } i}}$$

4. **Số sản phẩm từ 1 cây vải (theo tỉ lệ size)**:
   $$\text{SP/cây} = \lfloor \text{Trọng lượng 1 cây (kg)} \times \text{SP/kg} \rfloor$$
   *(Hoặc dùng trực tiếp `Số mét/cây ÷ ĐM_bq ÷ (1 + hao hụt)` khi NCC bán theo mét).*

5. **Số cây vải cần đặt theo PO**:
   $$\text{Số cây} = \lceil \frac{\text{Tổng SL đặt (SP)}}{\text{SP/cây}} \rceil$$
   *(Kiểm tra thêm dung sai giao hàng `±3%` theo Hợp đồng và quy cách đóng cây thực tế của từng NCC, vd: Nylon ~`27 kg/cây`).*

## 2. Quy tắc kiểm chứng (Zero Hallucination)
- Luôn hỏi hoặc đối chiếu đúng **GSM**, **Khổ vải thực dùng**, **Trọng lượng/cây (kg)** và **Định mức giác sơ đồ** từ tab `ĐỊNH MỨC` trong `BẢNG TÍNH TIỀN CỌC ĐƠN+ VẢI` hoặc `BÁO GIÁ SẢN XUẤT VSS (2).xlsx` trước khi chốt số cây đặt mua.
