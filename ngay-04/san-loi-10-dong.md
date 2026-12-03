# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm HoangLamMinh

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | | | |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` = (trống), trong khi `trang_thai` = `hoan_thanh` | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh` = `Doi tac` (danh sách cho phép viết `doi_tac`) | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `dat_luc` = 2026-11-22 08:20 nhưng `ket_thuc_luc` = 2026-11-22 08:05 (kết thúc trước khi đặt) | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | `ket_thuc_luc` = 2026-11-22 09:01 nhưng `ghi_nhan_luc` = 2026-11-25 10:15 (trễ hơn 3 ngày) | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id` = CX1005 trùng với dòng 5 (cùng tài xế, giờ, giá 112000) | Tài chính |
| 7 | CX1007 | Lỗi | Chính xác | `gia_cuoc_vnd` = 47 cho chuyến 22 phút (08:30–08:52), các chuyến khác 39000–112000 | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id` = `TX0023-B`, không theo định dạng TX + 4 chữ số | Data Science |
| 9 | CX1009 | Lỗi | Chính xác | `ket_thuc_luc` = 2026-12-22 09:05 (chuyến dài 1 tháng) trong khi `ghi_nhan_luc` = 2026-11-22 09:06 | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd` = -45000 (giá cước âm) | Tài chính |

**Cặp chấm chéo là:** Làm cá nhân (giảng viên cho phép), không có cặp bên cạnh; tự soát lại theo định nghĩa sáu chiều.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Dòng 9 là dòng phân vân nhất. Dòng này vừa có thể là Chính xác (gõ nhầm tháng 11 thành 12, chuyến dài 1 tháng là không có thật), vừa có thể là Nhất quán (chuyến kết thúc sau thời điểm đã được ghi nhận). Chốt Chính xác vì giá trị ngày không khớp với thực tế, và lỗi gốc có lẽ là gõ nhầm tháng. Dòng 7 cũng đáng bàn: 47 có thể là giá ghi theo đơn vị nghìn đồng (47.000), nên có người sẽ xếp vào Nghi vấn; giữ Lỗi.
