class ShoppingManager {
  List<String> items = ['Tao', 'Chuoi', 'Sua'];
  Set<String> history = {}; // Lưu lịch sử không trùng lặp

  void addItem(String item) {
    items.add(item);
    history.add(item);
  }

  void removeItem(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
    }
  }
}