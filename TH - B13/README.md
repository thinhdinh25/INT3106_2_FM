# Thực hành Buổi 13 — NuSMV

Thư mục này chứa mã nguồn `.smv` và báo cáo giải thích PDF cho **Bài thực hành NuSMV — Buổi 13** (môn Các phương pháp hình thức — `INT3106_2`).

## Danh sách tệp

| Bài | Tệp | Mô tả |
|---|---|---|
| Bài 1 | `bai1_den_giao_thong.smv` | Đèn giao thông theo chu kỳ chuẩn `red -> green -> yellow -> red` và 2 `LTLSPEC` |
| Bài 1 | `bai1_den_giao_thong_loi.smv` | Đèn giao thông sau khi đổi quy tắc `green -> red` để kiểm tra thuộc tính phát hiện lỗi |
| Bài 2 | `bai2_may_in.smv` | Máy in dùng chung (`idle`, `wait`, `grant`, `timeout`) và 2 yêu cầu A, B bằng `LTLSPEC` |
| Bài 3 | `bai3_thiet_bi_khong_turn.smv` | Hai tiến trình dùng chung thiết bị chưa có biến `turn`, kiểm tra `INVARSPEC !(use_a & use_b)` |
| Bài 3 | `bai3_thiet_bi_co_turn.smv` | Hai tiến trình bổ sung biến `turn` luân phiên, kiểm tra `INVARSPEC` và 2 `LTLSPEC` liveness |
| Báo cáo | `Bao_cao_TH_Buoi_13_NuSMV.pdf` | Tài liệu PDF trình bày dự đoán, kết quả chạy NuSMV 2.7.1, phản ví dụ và giải thích chi tiết |

## Cách chạy kiểm chứng bằng NuSMV

```powershell
NuSMV bai1_den_giao_thong.smv
NuSMV bai1_den_giao_thong_loi.smv
NuSMV bai2_may_in.smv
NuSMV bai3_thiet_bi_khong_turn.smv
NuSMV bai3_thiet_bi_co_turn.smv
```
