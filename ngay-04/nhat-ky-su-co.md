# Nhật ký sự cố chất lượng dữ liệu · Nhóm HoangLamMinh

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Thanh toán và giá cước của đối tác HK02 ghi theo nghìn đồng (tuần 48)

> Nguồn: skill `caseco-dq-incident` nháp trên Claude Desktop (Opus 5.5) ngày 03/12/2026, tôi duyệt. Skill đặt mã tạm DQ-001, tôi đổi thành DQ-1 theo nhật ký này. Bằng chứng: `capstone/skills/bang-chung/DQ-1-dau-ra.txt`, `DQ-1.png`.

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Chưa có quy tắc (chưa có quy tắc chất lượng nào kiểm `thanh_toan.don_vi`); quy tắc mới đề xuất là DQ-R14 |
| Phát hiện lúc, bởi | 03/12/2026 · skill caseco-dq-profile khi chạy hồ sơ chất lượng tuần 48 (Lab 4, chặng 2) |
| Mức độ | 1 · Lỗi đi thẳng vào `doanh_thu_vnd` trên dashboard Giám đốc Kinh doanh, làm sai doanh thu báo cáo; pipeline phải chặn dòng lỗi |
| Owner | Trưởng khối Tài chính |
| SLA | Khoanh vùng trong 4 giờ kể từ lúc phát hiện |
| Ảnh hưởng | Dashboard Giám đốc Kinh doanh (doanh thu theo kênh tuần 48); đối soát thanh toán; báo cáo dùng `gia_cuoc_vnd` của HK02. Liên quan: Trưởng khối Vận hành (owner của `chuyen_di.gia_cuoc_vnd`) |
| Trạng thái | đang xử lý |

**Dữ kiện:** D1: Tuần 48 (23–29/11/2026), 15 thanh toán thành công ghi `don_vi = nghin_VND`, `so_tien` ghi theo nghìn (ví dụ 160 thay vì 160.000). D2: Cả 15 thanh toán đều là chuyến của đối tác HK02; mọi chuyến HK02 trong tuần đều bị. D3: 4 chuyến HK02 cũng có `gia_cuoc_vnd` chỉ 26 đến 107, nghi ghi theo nghìn đồng. D4: Bước 2 của pipeline (`02_stg_thanh_toan.sql`) chỉ lọc `trang_thai = thanh_cong`, không kiểm `don_vi`; bước 3 (`03_doanh_thu_theo_kenh.sql`) cộng thẳng `so_tien` vào `doanh_thu_vnd`. D5: Phát hiện ngày 03/12/2026 bởi skill caseco-dq-profile; trước đó chưa có quy tắc chất lượng nào kiểm `don_vi`.

**5 lần vì sao**

1. Vì sao doanh thu tuần 48 trên dashboard Giám đốc Kinh doanh sai? Vì bước 3 cộng thẳng `so_tien` vào `doanh_thu_vnd`, trong đó có 15 thanh toán ghi theo nghìn đồng, nên mỗi khoản bị tính nhỏ đi 1.000 lần (D1, D4).
2. Vì sao số ghi theo nghìn lọt vào bước 3? Vì bước 2 chỉ lọc theo trạng thái thanh toán, không kiểm đơn vị, nên dòng `nghin_VND` đi qua như dòng VND (D4).
3. Vì sao không có kiểm tra nào chặn sớm hơn? Vì chưa có quy tắc chất lượng nào cho cột `don_vi`; lỗi chỉ lộ ra khi chạy hồ sơ chất lượng ngày 03/12, sau khi tuần đã kết thúc (D5).
4. Vì sao dữ liệu tuần 48 có đơn vị nghìn đồng? Vì toàn bộ dòng lỗi đến từ một nguồn là đối tác HK02, ở cả bảng thanh toán lẫn bảng chuyến đi (D2, D3).
5. Vì sao dữ liệu HK02 tuần 48 ghi theo nghìn đồng? Chưa có dữ kiện, dừng ở lần 4 (xem Cần hỏi thêm).

**Nguyên nhân gốc:** Chưa xác định (thiếu dữ kiện cho lần vì sao thứ 5). Đã rõ vì sao lỗi lọt tới dashboard: pipeline không kiểm đơn vị và chưa có quy tắc cho `don_vi` (D4, D5); đây là lý do lỗi không bị chặn, chưa phải lý do lỗi sinh ra · **Nhánh xương cá:** Chưa chốt cho nguyên nhân gốc; phần lỗi lọt tới dashboard thuộc nhánh quy trình và đo lường

**Khoanh vùng (trong SLA 4 giờ):** Bước 2 tạm cách ly các dòng có `don_vi` khác VND, không đưa vào `doanh_thu_vnd`; đánh dấu số liệu tuần 48 trên dashboard là "chưa tin cậy" cho tới khi owner xác nhận. Không sửa tay dữ liệu.

**Sửa ở nguồn:** Chưa chốt được vì chưa có nguyên nhân gốc. Khi biết vì sao HK02 gửi theo nghìn, sửa tại điểm HK02 gửi hoặc điểm CaseCo nhận dữ liệu đối tác (không quy đổi trong dashboard); Trưởng Data Engineering (custodian) thực hiện · **Quy tắc mới:** Chiều Hợp lệ, CDE `thanh_toan.don_vi`: 0 thanh toán thành công có `don_vi` khác VND mỗi ngày, có vi phạm thì chặn bước 2; owner Trưởng khối Tài chính (trùng DQ-R14 trong `capstone/chat-luong/quy-tac-cde.md`) · **Cần hỏi thêm:** Hệ thống HK02 có đổi định dạng hoặc đơn vị tiền khi gửi dữ liệu từ tuần 48 không, các tuần trước có gửi theo VND không (hỏi Chuyên viên đối soát thanh toán); đặc tả hoặc hợp đồng dữ liệu với HK02 có quy định đơn vị tiền không, ai duyệt khi đối tác đổi định dạng (hỏi Trưởng khối Tài chính); vì sao chỉ 4 chuyến HK02 có `gia_cuoc_vnd` thấp trong khi mọi thanh toán HK02 đều ghi theo nghìn (hỏi Steward dữ liệu chuyến đi)
