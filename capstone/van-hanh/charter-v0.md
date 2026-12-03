# Charter quản trị dữ liệu CaseCo · v0 · Nhóm HoangLamMinh

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Chủ tịch hội đồng dữ liệu (Trưởng văn phòng governance)
- CDE trọng yếu và số quy tắc của mỗi CDE: `chuyen_di.gia_cuoc_vnd` 3 quy tắc (DQ-R01, R02, R07), `chuyen_di.trang_thai` 2 (DQ-R03, R04), `chuyen_di.tai_xe_id` 2 (DQ-R05, R06), `chuyen_di.kenh` 2 (DQ-R12, R13), `thanh_toan.so_tien` 1 (DQ-R15), `thanh_toan.don_vi` 1 (DQ-R14), cùng `chuyen_id`, `ghi_nhan_luc`, `ket_thuc_luc` 4 quy tắc (DQ-R08 đến R11); tổng 15 quy tắc trong [quy-tac-cde.md](../chat-luong/quy-tac-cde.md)
- Mức sự cố 1/2/3 và SLA khoanh vùng: mức 1 (sai doanh thu, tiền, thưởng tài xế trên diện rộng) 4 giờ; mức 2 (lỗi ở một số dòng, cách ly được) 24 giờ; mức 3 (lệch nhỏ hoặc trễ, không đổi quyết định trong ngày) 72 giờ, theo [sla.csv](../chat-luong/sla.csv)
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn DQ-R03, R04, R08, R14, R15 vì làm sai doanh thu hoặc tiền thực thu (quyết định tiền bạc); cách ly DQ-R01, R02, R05, R06, R07, R10, R12 vì lỗi chỉ ở vài dòng, phần còn lại vẫn đáng tin; cảnh báo DQ-R09, R11, R13 vì lệch nhỏ, sửa sau được mà không làm dừng dashboard mỗi ngày
- Lineage cột và thay đổi nguồn nguy hiểm nhất: [lineage-cot.md](../chat-luong/lineage-cot.md); nguy hiểm nhất là hệ thống thanh toán đổi `so_tien` sang nghìn đồng, vì kiểu dữ liệu không đổi nên pipeline vẫn xanh mà doanh thu theo kênh bị thấp đi
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: 30 ngày, theo [hop-dong-chat-luong.md](../chat-luong/hop-dong-chat-luong.md)
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): ví dụ giá ghi theo nghìn đồng. Chặn ở nguồn bằng kiểm tra trong ứng dụng thanh toán: khoảng 1 triệu đồng (vài giờ công lập trình). Sửa sau khi đã vào kho: khoảng 10 triệu đồng (Steward và Kế toán đối soát lại thanh toán, Data Engineering chạy lại báo cáo cả tuần). Để lọt tới quyết định: khoảng 100 triệu đồng (Giám đốc Kinh doanh cắt ngân sách nhầm kênh có doanh thu bị báo thấp, cộng thưởng tài xế tính sai). Giả định: lương khoảng 250.000 đồng/giờ công, ngân sách kênh vài trăm triệu đồng mỗi tháng
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): mọi thẻ quy tắc và nhật ký sự cố do AI nháp ghi dòng **Nguồn**; ngưỡng ghi "đề xuất" cho tới khi owner duyệt; owner chỉ lấy từ owners.md, AI không chọn owner; Steward dữ liệu chuyến đi rà trước khi đưa vào dq_rules.sql
- Nhịp rà quy tắc và ngưỡng: hằng tháng Steward rà số vi phạm và báo động giả của từng quy tắc tại phiên hội đồng dữ liệu; rà ngay khi có sự cố mức 1 hoặc khi nguồn báo trước thay đổi kiểu hay đơn vị

> Thay dòng "Điền ở Ngày 4." bằng các ý dưới đây, mỗi ý một gạch đầu dòng, không để lại "…":
>
> - Owner chương trình chất lượng dữ liệu (chức danh): <một chức danh, không phải đơn vị hay Data Engineering>
> - CDE trọng yếu và số quy tắc của mỗi CDE: <từ capstone/chat-luong/quy-tac-cde.md>
> - Mức sự cố 1/2/3 và SLA khoanh vùng: <từ capstone/chat-luong/sla.csv>
> - Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: <...>
> - Lineage cột và thay đổi nguồn nguy hiểm nhất: <link capstone/chat-luong/lineage-cot.md>
> - Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: <...>
> - Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): <một ví dụ của CaseCo>
> - Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): <...>
> - Nhịp rà quy tắc và ngưỡng: <...>

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
