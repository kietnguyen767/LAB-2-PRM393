# lab2_flutter_ui

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Bài 1: Cú pháp cơ bản & Kiểu dữ liệu (Basic Syntax)
Mục tiêu: Hiểu các kiểu biến int, double, String, bool.

Ý tưởng thực tế: Tạo một "Hồ sơ sinh viên".

Trong Code Logic (ex1_basics.dart): Tôi tạo class StudentProfile chứa tên, tuổi, điểm GPA.

Trên Giao diện (UI):

String (Tên): Hiển thị tên sinh viên.

int (Tuổi): Tôi gắn vào nút Bánh sinh nhật. Mỗi lần bấm, tuổi tăng lên 1 (Logic cộng số nguyên).

bool (Trạng thái học): Tôi dùng cái Công tắc (Switch). Gạt sang phải là true (Đang học), gạt sang trái là false (Nghỉ học).

Bài học: Bạn thấy được dữ liệu thay đổi như thế nào khi người dùng tương tác.

## Bài 2: Collections (Danh sách & Tập hợp)
Mục tiêu: Làm việc với List (Danh sách), thêm/xóa phần tử.

Ý tưởng thực tế: Tạo một "Giỏ hàng đi chợ".

Trong Code Logic (ex2_collections.dart): Class ShoppingManager quản lý một danh sách List<String>.

Trên Giao diện (UI):

Ô nhập liệu + Nút Thêm: Khi bạn nhập "Táo" và bấm thêm, code sẽ chạy list.add('Táo').

Nút Thùng rác (Xóa): Khi bấm vào món hàng, code chạy list.removeAt(index).

Bài học: Hiểu cách ứng dụng quản lý dữ liệu danh sách động (thêm vào/lấy ra) thường thấy trong các app ghi chú hay mua sắm.

## Bài 3: Control Flow (Luồng điều khiển)
Mục tiêu: Sử dụng if/else để rẽ nhánh logic.

Ý tưởng thực tế: Một cái "Máy chấm điểm tự động".

Trong Code Logic (ex3_control_flow.dart): Hàm checkScore(điểm) kiểm tra:

Nếu điểm >= 90: Trả về màu Xanh lá (Xuất sắc).

Nếu điểm >= 50: Trả về màu Xanh dương (Đậu).

Còn lại: Trả về màu Đỏ (Trượt).

Trên Giao diện (UI):

Tôi dùng thanh trượt Slider. Khi bạn kéo thanh điểm số, màu sắc và chữ trên màn hình thay đổi ngay lập tức theo logic trên.

Bài học: Trực quan hóa câu lệnh if/else. Input thay đổi -> Logic kiểm tra -> Output thay đổi màu sắc.

## Bài 4: Hướng đối tượng (OOP)
Mục tiêu: Hiểu Class, Kế thừa (Inheritance) và Ghi đè (Override).

Ý tưởng thực tế: So sánh Xe Xăng vs Xe Điện.

Trong Code Logic (ex4_oop.dart):

Lớp cha Car: Hàm honk() kêu "Bíp bíp".

Lớp con ElectricCar: Kế thừa lớp cha nhưng sửa lại hàm honk() thành "Im lặng..." (Override).

Trên Giao diện (UI):

Hiển thị 2 dòng xe khác nhau. Cùng là hành động "Bấm còi" nhưng mỗi xe lại hiển thị ra một dòng chữ khác nhau.

Bài học: Hiểu tính đa hình (Polymorphism). Cùng một hành động nhưng đối tượng khác nhau sẽ phản ứng khác nhau.

## Bài 5: Async & Future (Bất đồng bộ)
Mục tiêu: Xử lý các tác vụ tốn thời gian (tải mạng) mà không làm đơ ứng dụng.

Ý tưởng thực tế: Giả lập "Tải dữ liệu từ Server".

Trong Code Logic (ex5_async.dart):

Future: Hàm fetchData dùng lệnh delay để giả vờ ngủ 3 giây rồi mới trả về dữ liệu.

Stream: Hàm đếm số liên tục mỗi giây (1, 2, 3...).

Trên Giao diện (UI):

Khi bạn bấm nút "Tải", một vòng tròn xoay xoay (Loading Indicator) hiện ra. Đây là UI tiêu chuẩn khi chờ Future.

Số đếm tự nhảy trên màn hình mà bạn không cần bấm gì thêm, đó là Stream.

Bài học: Đây là bài quan trọng nhất để làm App thực tế (gọi API, tải ảnh, chat realtime).