import 'package:flutter/material.dart';

class GradeCalculator {
  // Hàm trả về kết quả đánh giá và màu sắc dựa trên điểm số
  static Map<String, dynamic> checkScore(double score) {
    if (score >= 90) {
      return {'text': 'XUẤT SẮC', 'color': Colors.green};
    } else if (score >= 50) {
      return {'text': 'ĐẠT / KHÁ', 'color': Colors.blue};
    } else {
      return {'text': 'TRƯỢT / YẾU', 'color': Colors.red};
    }
  }
}