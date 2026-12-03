# Mức trưởng thành governance của CaseCo · Nhóm HoangLamMinh

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | Repo Ngày 2: `capstone/van-hanh/raci.md` (RACI 8 quyết định, mỗi dòng một A; owner, steward, custodian cho dữ liệu chuyến đi); repo này: `capstone/skills/caseco-dq-rule/references/owners.md` | Ghi steward cho bảng thanh toán |
| Cơ quan và quyết định | 2 | Repo Ngày 2: `capstone/van-hanh/so-do-governance.md`, `capstone/quyet-dinh/0002-sms-khuyen-mai-theo-tuyen.md` | Đưa quy chế 4 tầng cho ban chỉ đạo ban hành |
| Chính sách và tiêu chuẩn | 2 | Repo Ngày 2: `capstone/chinh-sach/chinh-sach-su-dung-du-lieu-chuyen-di.md`, `capstone/chinh-sach/tieu-chuan-so-dien-thoai.md` | Hội đồng duyệt, ban chỉ đạo ban hành, rồi đo tuân thủ |
| Metadata và glossary | 1 | Repo Ngày 2 chưa có catalog; cập nhật theo repo Ngày 3 của nhóm | Chép điểm và bằng chứng từ repo Ngày 3 |
| Chất lượng dữ liệu | 3 | `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv`, `capstone/chat-luong/quy-tac-cde.md` (15 quy tắc chạy được, ngưỡng số, SLA và hành động) | Lên 4 khi `ngay-04/nhat-ky-su-co.md` có sự cố đủ nguyên nhân gốc, khớp với lineage và hợp đồng |
| Bảo vệ dữ liệu cá nhân | 2 | Repo Ngày 2: `capstone/quyet-dinh/0003-chia-se-doi-tac-bao-hiem.md` | DPO lập hồ sơ đánh giá tác động theo Điều 21 |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: **Chất lượng dữ liệu**, từ 3 lên 4. Quy tắc đã chạy được trên tuần 48; bước tiếp là ghi sự cố có nguyên nhân gốc và dùng lineage để báo đúng người, để lỗi như giá ghi theo nghìn đồng được chặn trước khi tới dashboard doanh thu.
