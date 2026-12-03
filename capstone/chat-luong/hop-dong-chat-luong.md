# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm HoangLamMinh

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe CaseCo (bảng `chuyen_di`) và hệ thống thanh toán (bảng `thanh_toan`)
**Bên sử dụng:** Data Engineering (pipeline 06:00), báo cáo doanh thu theo kênh của Giám đốc Kinh doanh, mô hình chấm điểm tài xế của nhóm Khoa học dữ liệu
**Owner hợp đồng (chức danh):** Trưởng khối Vận hành (phần chuyến đi) và Trưởng khối Tài chính (phần thanh toán)

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND, đồng nguyên | ≥ 5.000 với chuyến hoan_thanh không khuyến mãi; 0 chỉ khi có mã khuyến mãi miễn phí (FREE100); NULL khi chuyến huy; không âm | DQ-R01, DQ-R02, DQ-R07 | accuracy, conformity, completeness |
| chuyen_di.trang_thai | TEXT | chữ thường, gạch dưới | {hoan_thanh, huy}; không trống | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | TX + 4 chữ số | Khớp mẫu TX0000; không trống | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | chữ thường, gạch dưới | {ung_dung, doi_tac, doanh_nghiep}; kenh = doi_tac thì có doi_tac_id | DQ-R12, DQ-R13 | conformity, consistency |
| thanh_toan.so_tien | INTEGER | VND, đồng nguyên | Không âm; bằng gia_cuoc_vnd của chuyến | DQ-R15 | accuracy, consistency |
| thanh_toan.don_vi | TEXT | mã tiền tệ | Chỉ VND | DQ-R14 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 30
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Owner của cột bị vi phạm: Trưởng khối Vận hành (chuyến đi), Trưởng khối Tài chính (thanh toán). Trưởng Data Engineering thực hiện chặn theo quyết định đó.
**dbt contract có bắt được đổi đơn vị không:** Không. dbt model contract chỉ kiểm tên cột và kiểu dữ liệu lúc build; 74000 đổi thành 74 vẫn là số nguyên nên contract vẫn xanh. Chỉ cột "Miền giá trị hợp lệ" và quy tắc DQ-R14 (don_vi chỉ là VND), DQ-R15 (so_tien bằng gia_cuoc_vnd) mới bắt được.

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
