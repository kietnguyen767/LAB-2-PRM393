import 'dart:async';

class AsyncService {
  // Giả lập tải dữ liệu (Future)
  Future<String> fetchData() async {
    await Future.delayed(const Duration(seconds: 3)); // Chờ 3 giây
    return "Dữ liệu đã tải xong từ Server!";
  }

  // Luồng đếm số (Stream)
  Stream<int> counterStream() {
    return Stream.periodic(const Duration(seconds: 1), (i) => i + 1).take(10);
  }
}