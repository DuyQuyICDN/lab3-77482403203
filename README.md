# Lab 3 & Lab 4 — Nguyễn Duy Quý — 77482403203 — Bộ nhân mul16

- **Họ và tên:** Nguyễn Duy Quý
- **MSSV:** 77482403203
- **Môi trường kiểm thử:** Ubuntu 24.04 trên WSL2
- **Repository:** [DuyQuyICDN/lab3-77482403203](https://github.com/DuyQuyICDN/lab3-77482403203)
- **Nhánh chính:** `main`
- **Tag Lab 3:** [`moc-lab3`](https://github.com/DuyQuyICDN/lab3-77482403203/tree/moc-lab3)
- **Tag Lab 4:** [`moc-lab4`](https://github.com/DuyQuyICDN/lab3-77482403203/tree/moc-lab4)

Repository được tiếp tục sử dụng xuyên suốt Lab 3 và Lab 4; Lab 4 phát triển RTL từ cùng bộ mã nguồn, không tạo repository mới.

## 1. Mục tiêu

- **Lab 3:** Thực hành quy trình kỹ thuật với Git, Makefile, SystemVerilog và Tcl; tìm và sửa các lỗi được cài trong gói `lab3-starter` của giảng viên.
- **Lab 4:** Hoàn thiện bộ nhân tuần tự không dấu `mul16` theo thuật toán dịch-và-cộng, có giao tiếp valid/ready, FSM điều khiển và datapath tham số hóa theo W.

## 2. Nội dung thực hiện

| Phần | Nội dung |
|---|---|
| Makefile | Sửa TAB trong recipe, wildcard tìm RTL `.sv`, chạy đúng binary testbench và khai báo target `clean`. |
| RTL – Lab 3 | Sửa danh sách cổng, tên cổng, độ rộng tín hiệu và kiểu `logic` theo đặc tả. |
| Tcl – Lab 3 | Sửa glob tìm log, cộng số lỗi, nội suy biến và regexp phân tích dòng FAIL. |
| Git – Lab 3 | Tạo các commit sửa lỗi riêng, merge nhánh `sua-tcl`, xử lý xung đột README giữa local và GitHub, tạo tag nghiệm thu. |
| RTL – Lab 4 | Khai báo FSM IDLE/CALC/DONE, các thanh ghi `acc`, `mcand`, `mplier`, `cnt`; hoàn thiện bộ điều khiển, datapath và tín hiệu đầu ra. |
| Xác minh – Lab 4 | Tính tay ví dụ W=4, đối chiếu mô hình trace và kiểm tra trường hợp `3 × 0x8001`, W=16. |

## 3. Cấu trúc thư mục

| Thư mục / tệp | Nội dung |
|---|---|
| `rtl/` | Mã RTL bộ nhân mul16. |
| `tb/` | Testbench smoke test do giảng viên cung cấp. |
| `sw/model/` | Mô hình Python dịch-và-cộng, in trace từng chu kỳ. |
| `sw/scripts/` | Script Tcl tổng hợp kết quả các log mẫu. |
| `logs/` | Năm log mô phỏng mẫu dùng trong Lab 3. |
| `doc/` | Đặc tả bộ nhân và tài liệu tính tay/đối chiếu trace. |
| `tests/` | Unit test cho mô hình tham chiếu Python. |
| `scripts/` | Script audit repository. |
| `docs/engineering/` | Báo cáo xác minh, quyết định kỹ thuật và tài liệu quy trình. |

## 4. Lab 3 — Kết quả và phiên bản nghiệm thu

Lab 3 tập trung sửa lỗi trong bộ starter và hoàn thiện quy trình build, mô phỏng, tổng hợp log và quản lý phiên bản.

Các nhóm sửa lỗi được lưu thành commit riêng:
- Makefile: TAB, wildcard RTL `.sv`, binary testbench và target `clean`.
- RTL: dấu phẩy trong port list, tên cổng `rst`/`p`, độ rộng toán hạng/tích và kiểu `logic`.
- Tcl: tìm file `.log`, cộng số phép nhân sai, in tổng PASS và phân tích regexp dòng FAIL.
- Git: merge nhánh `sua-tcl` và merge thay đổi README từ GitHub, xử lý xung đột.

Tại mốc Lab 3, RTL vẫn là stub theo phạm vi bài Lab 3; do đó timeout sau 0 phép nhân là kết quả dự kiến ở mốc này, không phải kết quả kiểm thử RTL mul16 hoàn chỉnh của Lab 4.

Kết quả kiểm tra ghi nhận tại mốc Lab 3 (28/11/2026):

| Lệnh / kiểm tra | Kết quả tại mốc Lab 3 |
|---|---|
| `make` | Hiển thị danh sách lệnh. |
| `make lint` | Không có lỗi; có cảnh báo tín hiệu chưa sử dụng ở RTL stub. |
| `make sim` | Timeout sau 0 phép nhân, đúng dự kiến của mốc Lab 3. |
| `make sim-icarus` | Timeout sau 0 phép nhân, đúng dự kiến của mốc Lab 3. |
| `make trace` | Ví dụ 13 × 11, W=4 cho kết quả 143, DUNG. |
| `make logs` | Tổng hợp log mẫu: 191 phép nhân sai; 2/5 lần PASS. |
| `make clean` | Xóa thư mục mô phỏng sinh ra. |
| `make verify` | 4/4 unit test mô hình Python đạt. |

**Mốc nghiệm thu Lab 3**
- Tag: [`moc-lab3`](https://github.com/DuyQuyICDN/lab3-77482403203/tree/moc-lab3)
- Commit được tag trỏ tới: `bcbcbdaec1f2848f6446e8a667ff16c6f087d602`.
- Tag `moc-lab3` là annotated tag và đã được đẩy lên GitHub.

## 5. Lab 4 — RTL bộ nhân mul16

### 5.1. Thiết kế

- Toán hạng đầu vào là hai số **không dấu W bit**, mặc định W=16; đầu ra tích rộng 2W bit.
- FSM gồm ba trạng thái:
  - `IDLE`: chờ yêu cầu, `req_ready = 1`.
  - `CALC`: thực hiện một bước dịch-và-cộng mỗi chu kỳ.
  - `DONE`: giữ kết quả hợp lệ, `resp_valid = 1`, chờ `resp_ready`.
- Reset FSM đồng bộ, tích cực mức cao.
- Datapath gồm:
  - `acc`: thanh ghi tích lũy 2W bit.
  - `mcand`: số bị nhân đã mở rộng lên 2W bit, dịch trái mỗi chu kỳ CALC.
  - `mplier`: số nhân W bit, dịch phải mỗi chu kỳ CALC.
  - `cnt`: bộ đếm số chu kỳ CALC.
- Đầu ra `p` nối với `acc`.

### 5.2. Kiểm thử

Kết quả kiểm thử được chạy trên Ubuntu 24.04 WSL2 và ghi nhận trong quá trình thực hiện:

| Lệnh / kiểm tra | Kết quả |
|---|---|
| `make lint` | 0 warning. |
| `make sim` | `PASS: 206/206 phep nhan dung`. |
| `make sim-icarus` | `PASS: 206/206 phep nhan dung`. |
| `make trace A=13 B=11 W=4` | Kết quả 143 = `0x8F`. |
| `make trace A=3 B=0x8001 W=16` | Kết quả 98307 = `0x00018003`. |

### 5.3. Tính tay và đối chiếu trace

Tài liệu [`doc/tinh-tay.md`](doc/tinh-tay.md) ghi lại:
- Bảng tính tay từng chu kỳ cho W=4, a=13, b=11.
- Kết quả p=143=`0x8F`.
- Các mốc thời gian và giá trị thanh ghi được ghi nhận khi đối chiếu trường hợp a=3, b=`0x8001`, W=16.
- Kết quả p=`0x00018003`, khớp với mô hình `make trace`.

**Ghi chú về waveform:** Giá trị và thời điểm trong tài liệu được đối chiếu từ VCD/trace bằng script. Chưa đính kèm ảnh chụp màn hình GTKWave trong repository này; nếu yêu cầu nộp bài cần ảnh waveform, cần bổ sung ảnh riêng.

### 5.4. Sáu commit Lab 4

Các commit triển khai Lab 4 trên nhánh `main`, theo thứ tự:

1. `d217fc4` — Tinh tay 13 x 11 voi W = 4, doi chieu make trace
2. `dcf89ca` — RTL: khai bao trang thai va 4 thanh ghi
3. `565289a` — RTL: bo dieu khien IDLE/CALC/DONE
4. `6235c5b` — RTL: hoan thien datapath tuan tu
5. `62ff95d` — RTL: noi cac dau ra valid ready
6. `2c912b8` — Doi chieu dang song 3 x 0x8001 voi make trace

**Mốc nghiệm thu Lab 4**
- Tag: [`moc-lab4`](https://github.com/DuyQuyICDN/lab3-77482403203/tree/moc-lab4)
- Commit được tag trỏ tới: `2c912b890299efa734810989a55663769c66fcf4`.
- Tag `moc-lab4` là annotated tag và đã được đẩy lên GitHub.

## 6. Lệnh sử dụng

Chạy tại thư mục gốc repository:

```bash
make
make lint
make sim
make sim-icarus
make trace A=13 B=11 W=4
make trace A=3 B=0x8001 W=16
make logs
make verify
make clean
git status
```

## 7. Trạng thái repository

- Nhánh làm việc: `main`.
- Repository tiếp tục dùng chung cho Lab 3 và Lab 4.
- Tag `moc-lab3` và `moc-lab4` đều đã được xác nhận tồn tại trên remote GitHub.
- Sau khi push commit Lab 4, nhánh local `main` đã đồng bộ với `origin/main` và working tree sạch.
- Commit mới nhất tại thời điểm cập nhật README: `2c912b8`.

## 8. Nguồn và ghi chú

Bài lab dựa trên gói starter và đặc tả bộ nhân do giảng viên cung cấp. Các kết quả kiểm thử trong README là kết quả được ghi nhận khi chạy lệnh trên môi trường WSL2; GitHub Actions chưa được cấu hình để chạy CI tự động cho repository này.
