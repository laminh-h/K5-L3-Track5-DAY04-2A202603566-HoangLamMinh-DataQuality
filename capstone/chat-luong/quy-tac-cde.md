# Quy tắc chất lượng cho CDE · Nhóm HoangLamMinh

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước quá thấp

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` không có mã khuyến mãi |
| Ngưỡng | 0 dòng có giá từ 0 đến dưới 5.000 mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh của Giám đốc Kinh doanh; giá trung bình trong mô hình chấm điểm tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá cước âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến |
| Ngưỡng | 0 dòng có giá âm mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh; giá trung bình của tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái ngoài danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 0 dòng có trạng thái ngoài {hoan_thanh, huy} mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Số chuyến và doanh thu theo kênh (bước 1 lọc theo trạng thái); tỷ lệ hủy của tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** chặn

### DQ-R04 · Có thanh toán nhưng chưa hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến có thanh toán `thanh_cong` trong bảng `thanh_toan` |
| Ngưỡng | 0 chuyến mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Kế toán trưởng |
| Phục vụ quyết định | Đối soát doanh thu với tiền thu thật |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** chặn

### DQ-R05 · Thiếu mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến |
| Ngưỡng | ≤ 0,5% số chuyến mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Đặc trưng tài xế cho mô hình chấm điểm, thưởng tuần |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế sai mẫu

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến có mã tài xế |
| Ngưỡng | 0 dòng không khớp mẫu TX + 4 chữ số mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Gộp chuyến đúng tài xế khi chấm điểm và tính thưởng |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R07 · Chuyến hoàn thành thiếu giá

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` (chuyến `huy` được trống) |
| Ngưỡng | ≤ 0,5% chuyến hoàn thành mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R08 · Trùng mã chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi chuyến |
| Ngưỡng | 0 dòng thừa mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Số chuyến và doanh thu không bị đếm hai lần; số chuyến của tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** chặn

### DQ-R09 · Ghi nhận trễ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · mọi chuyến |
| Ngưỡng | ≤ 1% chuyến ghi nhận trễ quá 24 giờ mỗi ngày; 0 dòng sau thời điểm trích (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Giám đốc Kinh doanh |
| Phục vụ quyết định | Báo cáo doanh thu ngày hôm trước đủ chuyến lúc 06:00 |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cảnh báo

### DQ-R10 · Kết thúc trước khi đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có giờ kết thúc |
| Ngưỡng | 0 dòng mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Ngày ghi doanh thu; thời lượng chuyến trong đặc trưng tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R11 · Chuyến dài bất thường

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có giờ kết thúc |
| Ngưỡng | 0 chuyến dài quá 6 giờ mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Ngày ghi doanh thu; thời điểm chuyến cuối của tài xế |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Kênh ngoài danh sách

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến |
| Ngưỡng | 0 dòng có kênh ngoài {ung_dung, doi_tac, doanh_nghiep} mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Marketing, Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh để phân bổ ngân sách kênh |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cách ly

### DQ-R13 · Kênh đối tác thiếu mã đối tác

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến, đối chiếu với `doi_tac_id` |
| Ngưỡng | 0 dòng mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R13 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Marketing |
| Phục vụ quyết định | Đối soát hoa hồng và doanh thu theo từng đối tác (tuần 48 không có vi phạm; giữ quy tắc để bắt loại lỗi này ở tuần khác) |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** cảnh báo

### DQ-R14 · Đơn vị tiền khác VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi thanh toán |
| Ngưỡng | 0 dòng có đơn vị khác VND mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R14 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Kế toán trưởng, Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu theo kênh (cộng `so_tien`); đối soát tiền |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** chặn

### DQ-R15 · Tiền thanh toán lệch giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán `thanh_cong`, đối chiếu `chuyen_di.gia_cuoc_vnd` |
| Ngưỡng | 0 dòng lệch mỗi ngày (đề xuất, owner duyệt) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R15 · chạy lúc 06:00 mỗi ngày, trước bước 1 của pipeline |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Kế toán trưởng, Giám đốc Kinh doanh |
| Phục vụ quyết định | Doanh thu báo cáo khớp tiền thực thu |

**Nguồn:** Claude (claude.ai) nháp, tôi duyệt và giữ nguyên ngưỡng, owner · **Hành động khi trượt:** chặn
