# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Nhóm HoangLamMinh

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng (`don_vi = nghin_VND`, 74000 thành 74) mà không báo trước.
**Cột hạ nguồn bị ảnh hưởng:** `stg_thanh_toan.so_tien` (IDENTITY, bước 2 chỉ lọc theo `trang_thai`, không kiểm `don_vi`) → `doanh_thu_theo_kenh.doanh_thu_vnd` (AGGREGATION qua SUM) bị thấp đi ở mọi kênh có thanh toán sai đơn vị. `so_chuyen` không đổi nên doanh thu trên mỗi chuyến cũng sai. `dac_trung_tai_xe` không bị ảnh hưởng vì bước 4 không đọc bảng thanh toán.
**Báo cho:** Trưởng khối Tài chính (owner của `so_tien`, `don_vi`), Giám đốc Kinh doanh (đọc dashboard doanh thu theo kênh), Kế toán trưởng (đối soát); Trưởng Data Engineering (custodian) để giữ bước 3.
**Chặn, cảnh báo hay cách ly:** Chặn bước 3 khi DQ-R14 hoặc DQ-R15 trượt.
**Vì sao:** Lỗi làm sai trực tiếp con số tiền mà Giám đốc Kinh doanh dùng để quyết định ngân sách kênh. Kiểu dữ liệu vẫn là số nguyên nên pipeline vẫn "chạy xanh"; chỉ quy tắc trên miền giá trị (`don_vi`) và đối chiếu với `gia_cuoc_vnd` mới bắt được. Dashboard trễ vài giờ rẻ hơn một quyết định ngân sách dựa trên doanh thu sai.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `gia_tb_vnd` bị kéo xuống bởi giá âm hoặc giá ghi theo nghìn đồng (DQ-R01, DQ-R02); `so_chuyen_dat` tăng ảo khi chuyến bị trùng (DQ-R08); `ty_le_huy` và `gia_tb_vnd` lệch khi `trang_thai` viết sai kiểu, vì `CASE WHEN` không khớp `hoan_thanh` hay `huy` (DQ-R03); mã tài xế sai mẫu tách một tài xế thành hai hồ sơ, mỗi hồ sơ ít chuyến hơn (DQ-R06); `chuyen_cuoi_luc` nhảy tới tương lai khi gõ nhầm tháng (DQ-R11).
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 đọc thẳng bảng `chuyen_di` gốc, không đi qua bước 1. Nếu nhóm chuẩn hóa `trang_thai` hay loại chuyến trùng ở bước 1 (cho doanh thu) mà không áp dụng cho bước 4, thì đặc trưng tính lúc huấn luyện mô hình và lúc chạy chấm điểm hằng tuần sẽ được tính theo hai cách khác nhau: cùng một tài xế có `ty_le_huy`, `gia_tb_vnd` khác nhau tùy dữ liệu đã được làm sạch hay chưa. Mô hình học trên một phân phối nhưng chạy trên phân phối khác, nên xếp chuyến ưu tiên và thưởng tuần bị sai.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R03, DQ-R06, DQ-R08 (chặn hoặc cách ly trước khi tính đặc trưng), cùng DQ-R01, DQ-R02, DQ-R11 (cách ly dòng giá và thời gian sai).
