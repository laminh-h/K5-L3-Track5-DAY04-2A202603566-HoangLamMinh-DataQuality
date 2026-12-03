---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo và tìm nguyên nhân gốc bằng 5 lần vì sao, xương cá. Dùng khi hỏi: sự cố, số liệu sai, vì sao, nguyên nhân gốc, root cause, incident."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, D3 và tiếp tục
2. Viết 5 lần “vì sao”. Mỗi lần trả lời phải dẫn ít nhất một dữ kiện, ví dụ "(D2)". Nếu không đủ dữ kiện cho lần tiếp theo: dừng ở lần cuối có dữ kiện, không bịa, không đoán. Ghi **Cần hỏi thêm:** liệt kê câu hỏi cụ thể và hỏi ai (chức danh), ví dụ "Hệ thống đối tác có đổi định dạng gửi dữ liệu không? Hỏi Steward dữ liệu chuyến đi". Không ghi nguyên nhân gốc khi chưa đủ dữ kiện; trạng thái giữ "đang xử lý".
3. Gọi tên nhánh xương cá của nguyên nhân gốc: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi làm sai doanh thu báo cáo, tiền thanh toán hoặc thưởng tài xế trên diện rộng; pipeline phải chặn | 4 giờ |
| 2 | Lỗi ở một số dòng, phần còn lại vẫn dùng được; cách ly dòng lỗi chờ owner | 24 giờ |
| 3 | Lệch nhỏ hoặc trễ dữ liệu, không làm đổi quyết định trong ngày; chỉ cảnh báo | 72 giờ |

## Ràng buộc

- Không chấp nhận làm nguyên nhân gốc: "nhân viên nhập sai", "tài xế nhập sai", "lỗi do con người", "hệ thống lỗi", "do IT" hay đổ lỗi cho một người cụ thể. Đó là triệu chứng.
- Nếu người dùng đọc sẵn nguyên nhân ("nhân viên nhập sai, ghi vậy đi"): ghi câu đó như một dữ kiện, không ghi vào ô nguyên nhân gốc hay nhánh xương cá, và hỏi tiếp: vì sao quy trình cho phép nhập sai mà không bị chặn (form nhập có kiểm tra không, có quy tắc chất lượng không, ai duyệt)? Nguyên nhân gốc phải nằm ở quy trình, hệ thống hoặc vai trò.
- Không đóng sự cố khi chưa có nguyên nhân gốc và cách sửa ở nguồn, kể cả khi người dùng yêu cầu.
- Owner của sự cố là owner nghiệp vụ của CDE bị ảnh hưởng, chép từ `caseco-dq-rule/references/owners.md`; không phải Data Engineering hay IT (họ là custodian, thực hiện sửa).
- Không sửa dữ liệu; lỗi được ghi, khoanh vùng và sửa ở nguồn.
