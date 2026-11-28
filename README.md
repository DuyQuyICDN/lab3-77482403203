# Lab 3 - Nguyễn Duy Quý - 77482403203 - Bộ nhân mul16

## Lab 3 — Engineering Workflow: Vim, Git, Makefile, Tcl

**Student:** `Nguyễn Duy Quý`
**MSSV:** `77482403203`
**Repository:** `lab3-77482403203`
**Scope:** sửa lỗi starter, xác minh công cụ, quản trị lịch sử Git và chuẩn bị baseline cho các lab bộ nhân.

> **Trạng thái kỹ thuật:** Lab 3 giữ nguyên RTL mul16 ở dạng stub. Chưa triển khai FSM/datapath; do đó smoke simulation timeout sau 0 phép nhân là kết quả dự kiến theo đề, không phải bằng chứng bộ nhân đã hoạt động.

### 1. Mục tiêu

Thực hiện vòng lặp kỹ thuật có thể truy vết:

`Run → Observe → Diagnose → Edit with Vim → Re-run → Verify → Commit`

Mỗi lỗi được xử lý riêng, có commit message nêu nguyên nhân và thay đổi. Nhánh Tcl được phát triển riêng rồi merge `--no-ff`; bài tập xung đột README được lưu thành merge commit.

### 2. Cấu trúc repository

| Path | Responsibility |
|---|---|
| `rtl/` | RTL SystemVerilog; Lab 3 chỉ chuẩn hóa khai báo cổng |
| `tb/` | smoke testbench được cung cấp |
| `sw/model/` | mô hình Python shift-and-add theo chu kỳ |
| `sw/scripts/` | Tcl parser tổng hợp log |
| `logs/` | năm log mẫu, giữ nguyên nội dung |
| `doc/` | đặc tả gốc của mul16 |
| `bai-tap/` | ghi chú bài tập SystemVerilog |
| `tests/` | unit tests cho mô hình tham chiếu |
| `scripts/` | audit repository và release gate |
| `docs/engineering/` | history, verification report, design decisions, oral defense |
| `sim/` | output mô phỏng sinh ra, không commit |

### 3. Quick start

```bash
make
make verify
make trace A=13 B=11 W=4
make trace A=3 B=0x8001 W=16
make logs
```

Kết quả mô hình tham chiếu cần có:
- `13 × 11 = 143` — `DUNG`
- `3 × 0x8001 = 0x18003` — `DUNG`

Kết quả tổng hợp log mẫu:
- Tổng phép nhân sai: `191`
- Số lần PASS: `2/5`

### 4. Toolchain

Các lệnh phần cứng:
```bash
make check-tools
make lint
make sim
make sim-icarus
```

`make sim` và `make sim-icarus` ở Lab 3 được kỳ vọng kết thúc bằng thông báo timeout sau 0 phép nhân vì RTL chưa có datapath/control logic. Không đổi kết quả này thành PASS giả.

### 5. Git workflow

```bash
git log --oneline --graph --decorate
git branch --all
git tag --list
git status
```

- 12 commit sửa lỗi riêng theo thứ tự đề.
- Nhánh `sua-tcl` có 4 commit sửa Tcl và được merge `--no-ff`.
- Có commit remote-side, local-side và merge resolution cho bài tập README conflict.
- Tag `moc-lab3` chỉ được tạo sau khi chạy release gate thành công trên máy có đủ Verilator và Icarus.

### 6. Release gate

Sau khi xác minh bằng toolchain Linux/WSL của bạn, chạy:

```bash
bash scripts/finalize_release.sh
```

Script sẽ từ chối tạo tag nếu thiếu công cụ, lint có `%Error`, smoke test không có kết quả timeout mong đợi, trace/log sai, repository dirty hoặc còn artifact được track.

### 7. Trước khi public repository

1. Thay `<Họ tên>` và `77482403203` trong README.
2. Cấu hình Git identity cá nhân:
   ```bash
   git config user.name "Your Name"
   git config user.email "your-verified-email"
   ```
3. Tạo repository GitHub rỗng tên `lab3-77482403203`.
4. Thêm remote và push:
   ```bash
   git remote add origin git@github.com:<GitHub-username>/lab3-77482403203.git
   git push -u origin main
   ```
5. Sau khi release gate tạo tag:
   ```bash
   git push origin moc-lab3
   ```

**Lưu ý:** lịch sử Git trong gói bàn giao được tạo bằng identity trung tính `Lab 3 Engineering Workflow <lab3@localhost>` để không tự ý giả định email GitHub của sinh viên. Có thể chuẩn hóa author metadata trước khi public nếu giảng viên yêu cầu commit gắn với tài khoản cá nhân.

## Nguon goc va pham vi kiem thu

- Lich su 20 commit ban dau duoc tao voi ho tro AI.
- Xung dot README ban dau duoc tai hien bang remote cuc bo.
- Kiem thu truc tiep tren Ubuntu 24.04 WSL2 ngay 28/11/2026.
- RTL van la stub theo pham vi Lab 3.
