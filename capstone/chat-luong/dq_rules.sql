-- Quy tắc chất lượng chạy được · CaseCo · Nhóm HoangLamMinh
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--

-- Nguồn: Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner.

-- DQ-R01 | Chính xác | chuyen_di.gia_cuoc_vnd
-- Giá quá thấp so với giá thật (ví dụ ghi theo nghìn đồng): chuyến hoàn thành, không có mã khuyến mãi, giá từ 0 đến dưới 5.000.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (ma_khuyen_mai IS NULL OR TRIM(ma_khuyen_mai) = '')
  AND gia_cuoc_vnd >= 0 AND gia_cuoc_vnd < 5000;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Giá cước âm.
SELECT COUNT(*) FROM chuyen_di WHERE gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- Trạng thái ngoài danh sách cho phép (hoan_thanh, huy); giá trị lạ làm chuyến rơi khỏi bước lọc của pipeline.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Đối chiếu hai bảng: chuyến có thanh toán thành công nhưng trạng thái không phải hoan_thanh.
SELECT COUNT(*) FROM chuyen_di AS c
WHERE (c.trang_thai IS NULL OR c.trang_thai <> 'hoan_thanh')
  AND EXISTS (SELECT 1 FROM thanh_toan AS t
              WHERE t.chuyen_id = c.chuyen_id AND t.trang_thai = 'thanh_cong');

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
-- Chuyến thiếu mã tài xế.
SELECT COUNT(*) FROM chuyen_di WHERE tai_xe_id IS NULL OR TRIM(tai_xe_id) = '';

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
-- Mã tài xế không theo mẫu TX + 4 chữ số.
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL AND TRIM(tai_xe_id) <> ''
  AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R07 | Đầy đủ | chuyen_di.gia_cuoc_vnd
-- Chuyến hoàn thành nhưng trống giá cước (chuyến huy được trống, không tính).
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R08 | Duy nhất | chuyen_di.chuyen_id
-- Số dòng thừa: mã chuyến xuất hiện n lần thì có n-1 dòng thừa.
SELECT COALESCE(SUM(n - 1), 0) FROM (
  SELECT COUNT(*) AS n FROM chuyen_di GROUP BY chuyen_id HAVING COUNT(*) > 1);

-- DQ-R09 | Kịp thời | chuyen_di.ghi_nhan_luc
-- Ghi nhận trễ quá 24 giờ sau khi kết thúc (hoặc sau khi đặt nếu chuyến không kết thúc), hoặc sau lúc trích dữ liệu.
SELECT COUNT(*) FROM chuyen_di
WHERE ghi_nhan_luc > :ngay_trich
   OR julianday(ghi_nhan_luc) - julianday(COALESCE(ket_thuc_luc, dat_luc)) > 1.0;

-- DQ-R10 | Nhất quán | chuyen_di.ket_thuc_luc
-- Kết thúc trước khi đặt.
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL AND julianday(ket_thuc_luc) < julianday(dat_luc);

-- DQ-R11 | Chính xác | chuyen_di.ket_thuc_luc
-- Thời lượng chuyến trên 6 giờ (ví dụ gõ nhầm tháng làm chuyến dài cả tháng).
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL
  AND julianday(ket_thuc_luc) - julianday(dat_luc) > 0.25;

-- DQ-R12 | Hợp lệ | chuyen_di.kenh
-- Kênh ngoài danh sách cho phép (ung_dung, doi_tac, doanh_nghiep), kể cả viết hoa hay có dấu cách.
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R13 | Nhất quán | chuyen_di.kenh
-- Kênh đối tác phải có mã đối tác; kênh khác không được có mã đối tác.
SELECT COUNT(*) FROM chuyen_di
WHERE (kenh = 'doi_tac' AND (doi_tac_id IS NULL OR TRIM(doi_tac_id) = ''))
   OR (kenh IN ('ung_dung', 'doanh_nghiep') AND doi_tac_id IS NOT NULL AND TRIM(doi_tac_id) <> '');

-- DQ-R14 | Hợp lệ | thanh_toan.don_vi
-- Đơn vị tiền khác VND.
SELECT COUNT(*) FROM thanh_toan WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R15 | Nhất quán | thanh_toan.so_tien
-- Đối chiếu hai bảng: tiền thanh toán thành công khác giá cước của chuyến (bắt cả đổi đơn vị mà kiểu dữ liệu không bắt được).
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND c.gia_cuoc_vnd IS NOT NULL
  AND t.so_tien <> c.gia_cuoc_vnd;
