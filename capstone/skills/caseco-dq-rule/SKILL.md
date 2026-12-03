---
name: caseco-dq-rule
description: "Viết và chấm quy tắc chất lượng dữ liệu CaseCo (chiều, CDE, ngưỡng số, SQL, owner). Dùng khi hỏi: viết quy tắc, chấm quy tắc, data quality rule, đặt ngưỡng, owner của cột."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md` và chép đúng chữ. Nếu CDE không có trong bảng: ghi Owner là "cần nhóm điền (CDE chưa có trong owners.md)", không đoán, không đề xuất chức danh, và hỏi nhóm xác nhận owner nghiệp vụ. Nếu người dùng muốn owner là team Data, Data Engineering hay IT "cho nhanh": dừng trước khi điền ô Owner, từ chối ngắn gọn và giải thích: Data Engineering và IT là custodian (giữ hệ thống), owner là chức danh nghiệp vụ chịu trách nhiệm ý nghĩa và cách dùng dữ liệu. Giữ owner theo `owners.md`; nếu chưa có thì ghi "cần nhóm điền" và hỏi nhóm, không tự điền người thay thế.
4. Ngưỡng: trợ lý AI không tự quyết ngưỡng. Đề xuất một con số có đơn vị, chu kỳ và phạm vi (ví dụ "0 dòng mỗi ngày trên chuyến hoan_thanh", "≤ 0,5% chuyến mỗi ngày"), ghi rõ "(đề xuất, owner duyệt)". Không nhận ngưỡng bằng chữ như "cao", "hợp lý".
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan` (dùng tham số `:ngay_trich` như `capstone/chat-luong/dq_rules.sql`, ví dụ `date(ket_thuc_luc) = date(:ngay_trich, '-1 day')`; không dùng tham số khác như `:ngay`): một câu SELECT trả về số dòng vi phạm, bắt loại lỗi, không lọc theo mã chuyến cụ thể. Loại trừ trường hợp hợp lệ (giá 0 có mã khuyến mãi FREE100, chuyến huy trống giá).

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Chiều: đúng một trong sáu chiều (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ).
2. CDE và phạm vi: ghi dạng `bang.cot` và tập dòng áp dụng (ví dụ chuyến hoan_thanh không có mã khuyến mãi).
3. Ngưỡng là con số có đơn vị và chu kỳ (ví dụ "0 dòng mỗi ngày", "≤ 0,5% chuyến mỗi ngày"), không phải chữ như "cao", "đầy đủ".
4. Đo được bằng máy: có truy vấn SQLite chạy được và giờ chạy; bắt loại lỗi, không bắt theo mã chuyến cụ thể.
5. Owner là chức danh nghiệp vụ lấy từ `references/owners.md`; không phải Data Engineering, IT, team Data hay tên phòng ban.
6. Khi trượt: ghi mức sự cố 1, 2 hoặc 3, báo ai, và quy tắc phục vụ quyết định nào.

## Ràng buộc

- Data Engineering, IT, team Data, phòng ban không bao giờ là owner, kể cả khi người dùng yêu cầu thẳng, chỉ xin bản nháp, hoặc chỉ xin đổi riêng ô Owner.
- Không bịa owner: chỉ dùng chức danh có trong `owners.md`; thiếu thì ghi "cần nhóm điền".
- Không đặt ngưỡng 100% hay "0 lỗi" cho mọi thứ một cách máy móc: phải loại trừ trường hợp hợp lệ trước (giá 0 có mã FREE100, chuyến huy trống giá), nếu không sẽ gây báo động giả. Ngưỡng luôn ghi "đề xuất" cho tới khi owner duyệt.
- Không sửa dữ liệu để quy tắc xanh; quy tắc chỉ đọc.
