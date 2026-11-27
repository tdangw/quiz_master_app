# Hướng dẫn Cài đặt và Chạy Ứng dụng Quiz Master

Có vẻ như máy tính của bạn chưa được cài đặt **Flutter SDK** hoặc chưa cấu hình biến môi trường (PATH), dẫn đến lỗi `'flutter' is not recognized`.

Vui lòng làm theo các bước sau để khắc phục và chạy ứng dụng:

### Bước 1: Cài đặt Flutter (Nếu chưa có)
1.  Truy cập trang chủ Flutter: [https://docs.flutter.dev/get-started/install/windows](https://docs.flutter.dev/get-started/install/windows)
2.  Tải xuống file `.zip` (Stable channel).
3.  Giải nén vào thư mục `C:\src\flutter` (hoặc nơi bạn muốn, nhưng tránh `Program Files`).
4.  **Quan trọng**: Tìm `flutter_console.bat` trong thư mục vừa giải nén và chạy nó để kiểm tra.

### Bước 2: Thêm Flutter vào PATH
Để chạy lệnh `flutter` từ bất kỳ đâu:
1.  Gõ "env" vào thanh tìm kiếm Windows và chọn **Edit the system environment variables**.
2.  Nhấn nút **Environment Variables...**.
3.  Trong phần **User variables**, tìm biến **Path** và nhấn **Edit**.
4.  Nhấn **New** và dán đường dẫn đến thư mục `bin` của Flutter (Ví dụ: `C:\src\flutter\bin`).
5.  Nhấn OK để lưu tất cả.
6.  **Khởi động lại** VS Code hoặc Terminal để máy nhận diện thay đổi.

### Bước 3: Khởi tạo hoàn chỉnh dự án
Do ứng dụng này được tạo thủ công, nó đang thiếu các thư mục cấu hình cho Android/iOS.
Sau khi cài xong Flutter, hãy chạy lệnh sau trong thư mục dự án này (`quiz_master_app`):

```bash
flutter create .
```
*(Lệnh này có dấu chấm ở cuối, dùng để sửa chữa và tạo lại các file hệ thống còn thiếu)*

### Bước 4: Chạy ứng dụng
Sau khi bước 3 hoàn tất, chạy các lệnh sau:

```bash
flutter pub get
flutter run
```

Chúc bạn thành công!
