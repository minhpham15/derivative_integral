# Hệ Cơ Sở Tri Thức Đạo Hàm / Tích Phân Cơ Bản

## Giới thiệu dự án

Dự án này là một hệ thống tính toán đạo hàm và tích phân tự động được xây dựng bằng ngôn ngữ Prolog. Hệ thống sử dụng các quy tắc toán học được lưu trữ trong cơ sở tri thức để thực hiện việc tính đạo hàm và nguyên hàm của các biểu thức toán học.

### Tính năng chính

- **Tính đạo hàm, tích phân**: Hỗ trợ các quy tắc đạo hàm, tích phân cơ bản như đạo hàm của tổng, tích, thương, lũy thừa, hàm lượng giác, hàm mũ, logarit...

### Các toán tử và hàm được hỗ trợ

- Phép toán: `+`, `-`, `*`, `/`, `^` (lũy thừa)
- Hàm số: `sin()`, `cos()`, `ln()`, `exp()`, `sqrt()` (căn bậc 2)
- Biến: `x`
- Hằng số: số nguyên và số thực
- Dấu ngoặc: `()` để nhóm biểu thức

### Ví dụ biểu thức

- `x^3 + 5*x`
- `sin(x) * cos(x)`
- `4^x`
- `sqrt(x)`
- `ln(x) / x`
- `(x^2 + 3*x + 1) / (x + 1)`

## Cài đặt SWI-Prolog

### Windows

1. Truy cập trang tải SWI-Prolog: https://www.swi-prolog.org/download/stable
2. Tải file cài đặt cho Windows (file `.exe`)
3. Chạy file cài đặt và làm theo hướng dẫn
4. Sau khi cài đặt, mở Command Prompt và kiểm tra bằng lệnh:
   ```bash
   swipl --version
   ```

**Hoặc sử dụng package manager:**

- **Scoop**:
  ```bash
  scoop install swi-prolog
  ```

- **Chocolatey**:
  ```bash
  choco install swi-prolog
  ```

### macOS

**Sử dụng Homebrew (khuyến nghị):**
```bash
brew install swi-prolog
```

**Hoặc sử dụng MacPorts:**
```bash
sudo port install swipl
```

**Hoặc tải trực tiếp:**
1. Truy cập: https://www.swi-prolog.org/download/stable
2. Tải file `.dmg` cho macOS
3. Mở file và kéo SWI-Prolog vào thư mục Applications
4. Kiểm tra cài đặt:
   ```bash
   swipl --version
   ```

### Linux

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install swi-prolog
```

**Fedora/RHEL/CentOS:**
```bash
sudo dnf install pl
# hoặc
sudo yum install pl
```

**Arch Linux:**
```bash
sudo pacman -S swi-prolog
```

**Hoặc biên dịch từ source:**
1. Tải source code từ: https://www.swi-prolog.org/download/stable
2. Giải nén và biên dịch:
   ```bash
   tar -xzf swipl-*.tar.gz
   cd swipl-*
   mkdir build
   cd build
   cmake ..
   make
   sudo make install
   ```

**Kiểm tra cài đặt:**
```bash
swipl --version
```

## Cách chạy dự án

### Cách 1: Sử dụng giao diện tương tác (khuyến nghị)

1. Mở terminal/command prompt
2. Di chuyển đến thư mục dự án:
   ```bash
   cd /đường/dẫn/đến/derivative_integral
   ```
3. Khởi động SWI-Prolog với file main.pl:
   ```bash
   swipl main.pl
   ```
4. Chạy lệnh khởi động giao diện:
   ```prolog
   start.
   ```
5. Làm theo hướng dẫn trên màn hình:
   - Chọn `1` cho Đạo hàm
   - Chọn `2` cho Tích phân
   - Chọn `0` để thoát

### Cách 2: Chạy trực tiếp từ dòng lệnh

```bash
swipl -g "ensure_loaded(main), start." -t halt main.pl
```

### Cách 3: Sử dụng các hàm demo

Trong SWI-Prolog console:

```prolog
?- [main].
?- demo_derivative.    % Chạy demo đạo hàm
?- demo_integral.      % Chạy demo tích phân
```

### Ví dụ sử dụng

Sau khi chạy `start.`, bạn sẽ thấy menu:

```
Chon chuc nang:
  1. Dao ham
  2. Nguyen ham, Tich phan
  0. Thoat
> 
```

Nhập `1` và nhập biểu thức, ví dụ:
```
Expr = 4^x
```

Hệ thống sẽ hiển thị:
- Biểu thức gốc
- Đạo hàm chưa rút gọn
- Đạo hàm đã rút gọn
- Các công thức đạo hàm được sử dụng

## Cấu trúc dự án

```
derivative_integral/
├── main.pl         # File chính, khởi động ứng dụng
├── ui.pl           # Giao diện người dùng
├── parser.pl       # Parser biểu thức toán học
├── derivative.pl   # Logic tính đạo hàm
├── integral.pl     # Logic tính tích phân
├── simplify.pl     # Đơn giản hóa biểu thức
├── prettier.pl     # Hiển thị biểu thức
├── rules.pl        # Cơ sở tri thức các quy tắc
└── README.md       # File này
```

## Lưu ý

- Hệ thống hiện hỗ trợ các hàm và toán tử cơ bản
- Một số biểu thức phức tạp có thể chưa được hỗ trợ
- Kết quả được đơn giản hóa tự động nhưng có thể chưa tối ưu trong mọi trường hợp



