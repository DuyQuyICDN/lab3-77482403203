# Lab 3 - Nguyễn Duy Quý - 77482403203 - Bộ nhân mul16

- **Họ và tên:** Nguyễn Duy Quý
- **MSSV:** 77482403203
- **Môi trường:** Ubuntu 24.04 WSL2

## 1. Mục tiêu

Thực hành sử dụng Git, Makefile, SystemVerilog và Tcl để xác định, sửa lỗi trong gói `lab3-starter` của giảng viên. Repository là cơ sở cho các lab bộ nhân tiếp theo.

## 2. Nội dung bài lab

| Phần | Nội dung |
|---|---|
| Makefile | Sửa TAB, wildcard tìm file RTL, tên chương trình mô phỏng và target clean. |
| RTL | Sửa dấu phẩy, tên cổng, độ rộng tín hiệu và kiểu logic theo đặc tả. |
| Tcl | Sửa glob, phép cộng, thay thế biến và biểu thức chính quy khi đọc log. |
| Git | Lưu các bản sửa, merge nhánh sua-tcl, xử lý xung đột README giữa máy và GitHub. |

## 3. Cấu trúc thư mục

| Thư mục | Nội dung |
|---|---|
| `rtl/` | Mã RTL bộ nhân mul16. |
| `tb/` | Testbench do giảng viên cung cấp. |
| `sw/model/` | Mô hình Python dịch và cộng. |
| `sw/scripts/` | Script Tcl tổng hợp log. |
| `logs/` | Năm file log mẫu. |
| `doc/` | Đặc tả bộ nhân. |
| `bai-tap/` | Thư mục bài tập SystemVerilog. |
| `tests/`, `scripts/` | Kiểm tra bổ sung. |
| `docs/engineering/` | Tài liệu và ghi chú kỹ thuật. |

## 4. Cách chạy và kết quả

Chạy tại thư mục gốc của repository:

```bash
make
make lint
make sim
make sim-icarus
make trace
make logs
make clean
git status
```

Kết quả kiểm tra trên WSL ngày 28/11/2026:

| Lệnh | Kết quả |
|---|---|
| `make` | Hiển thị danh sách lệnh. |
| `make lint` | Không có lỗi; có cảnh báo tín hiệu chưa sử dụng. |
| `make sim` | Timeout sau 0 phép nhân, đúng dự kiến Lab 3. |
| `make sim-icarus` | Timeout sau 0 phép nhân, đúng dự kiến Lab 3. |
| `make trace` | 13 × 11 = 143, DUNG. |
| `make logs` | Tổng số phép nhân sai: 191; số lần PASS: 2/5. |
| `make clean` | Xóa thư mục sim. |
| `git status` | Working tree clean tại thời điểm nghiệm thu. |

Kiểm tra bổ sung: `make verify` (4/4 unit test Python đạt).

**Lưu ý:** RTL hiện là stub, chưa có FSM và datapath. Timeout là kết quả mong đợi của bài Lab 3. Số liệu 191 và 2/5 được tổng hợp từ log mẫu, không phải kết quả chức năng của RTL hiện tại.

## 5. Phiên bản nghiệm thu

- Tag: [moc-lab3](https://github.com/DuyQuyICDN/lab3-77482403203/tree/moc-lab3)
- Commit nghiệm thu: `1c1a23f`
- Đã kiểm tra lại từ bản clone GitHub trước khi tạo tag.

## 6. Nguồn và quá trình thực hiện

Bài lab dựa trên gói starter và đặc tả của giảng viên. 20 commit ban đầu được chuẩn bị với sự hỗ trợ của AI, bao gồm bài tập xung đột qua remote cục bộ. Sinh viên trực tiếp thực hiện kiểm thử trên WSL, đưa repository lên GitHub, xử lý xung đột README thực tế và tạo tag nghiệm thu.
