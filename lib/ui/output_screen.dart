import 'package:flutter/material.dart';
// Import Logic
import '../logic/ex1_basics.dart';
import '../logic/ex2_collections.dart';
import '../logic/ex3_control_flow.dart';
import '../logic/ex4_oop.dart';
import '../logic/ex5_async.dart';

class OutputScreen extends StatefulWidget {
  final int exerciseId;
  final String title;

  const OutputScreen({super.key, required this.exerciseId, required this.title});

  @override
  State<OutputScreen> createState() => _OutputScreenState();
}

class _OutputScreenState extends State<OutputScreen> {
  // Khởi tạo các đối tượng Logic
  final StudentProfile _student = StudentProfile();
  final ShoppingManager _shop = ShoppingManager();
  final AsyncService _asyncService = AsyncService();
  
  // Biến state cho Ex3
  double _score = 50;
  
  // Biến state cho Ex5
  String _asyncData = "Chưa tải";
  bool _isLoading = false;
  int _streamCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildBody(),
      ),
    );
  }

  // Hàm chọn giao diện dựa trên ID bài tập
  Widget _buildBody() {
    switch (widget.exerciseId) {
      case 1: return _buildEx1();
      case 2: return _buildEx2();
      case 3: return _buildEx3();
      case 4: return _buildEx4();
      case 5: return _buildEx5();
      default: return const Text("Chưa có bài tập này");
    }
  }

  // --- UI BÀI 1: BASICS ---
  Widget _buildEx1() {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(_student.name[0])),
            title: Text(_student.name),
            subtitle: Text("Tuổi: ${_student.age} | GPA: ${_student.gpa}"),
            trailing: IconButton(
              icon: const Icon(Icons.cake),
              onPressed: () => setState(() => _student.birthday()), // Gọi logic
            ),
          ),
        ),
        const SizedBox(height: 20),
        SwitchListTile(
          title: const Text("Trạng thái nhập học"),
          value: _student.isEnrolled,
          onChanged: (val) => setState(() => _student.isEnrolled = val),
        )
      ],
    );
  }

  // --- UI BÀI 2: COLLECTIONS ---
  Widget _buildEx2() {
    TextEditingController controller = TextEditingController();
    return Column(
      children: [
        Row(children: [
          Expanded(child: TextField(controller: controller, decoration: const InputDecoration(labelText: "Thêm món hàng"))),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() => _shop.addItem(controller.text)); // Gọi logic
              }
            },
          )
        ]),
        Expanded(
          child: ListView.builder(
            itemCount: _shop.items.length,
            itemBuilder: (ctx, i) => ListTile(
              title: Text(_shop.items[i]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => setState(() => _shop.removeItem(i)), // Gọi logic
              ),
            ),
          ),
        )
      ],
    );
  }

  // --- UI BÀI 3: CONTROL FLOW ---
  Widget _buildEx3() {
    // Gọi logic lấy kết quả và màu sắc
    var result = GradeCalculator.checkScore(_score);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Điểm số: ${_score.toInt()}", style: const TextStyle(fontSize: 24)),
          Slider(
            value: _score, min: 0, max: 100,
            onChanged: (val) => setState(() => _score = val),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            color: result['color'], // Logic quyết định màu
            child: Text(result['text'], style: const TextStyle(color: Colors.white, fontSize: 20)),
          )
        ],
      ),
    );
  }

  // --- UI BÀI 4: OOP ---
  Widget _buildEx4() {
    Car normalCar = Car("Toyota Vios");
    ElectricCar tesla = ElectricCar("Tesla Model 3", 88);

    return Column(children: [
      ListTile(
        leading: const Icon(Icons.directions_car, size: 40, color: Colors.blue),
        title: Text(normalCar.name),
        subtitle: Text(normalCar.honk()), // Gọi method class cha
      ),
      const Divider(),
      ListTile(
        leading: const Icon(Icons.electric_car, size: 40, color: Colors.green),
        title: Text(tesla.name),
        subtitle: Text(tesla.honk()), // Gọi method override
      ),
    ]);
  }

  // --- UI BÀI 5: ASYNC ---
  Widget _buildEx5() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Phần Future
          _isLoading ? const CircularProgressIndicator() : const Icon(Icons.cloud_done, size: 50),
          Padding(padding: const EdgeInsets.all(8.0), child: Text(_asyncData)),
          ElevatedButton(
            onPressed: _isLoading ? null : () async {
              setState(() { _isLoading = true; _asyncData = "Đang tải..."; });
              // Gọi Logic Async
              String data = await _asyncService.fetchData();
              setState(() { _isLoading = false; _asyncData = data; });
            },
            child: const Text("Tải dữ liệu (3s)"),
          ),
          
          const Divider(height: 50),
          
          // Phần Stream
          Text("Bộ đếm Stream: $_streamCount", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          TextButton(
            onPressed: () {
              // Lắng nghe Stream từ Logic
              _asyncService.counterStream().listen((val) {
                setState(() => _streamCount = val);
              });
            },
            child: const Text("Bắt đầu đếm"),
          )
        ],
      ),
    );
  }
}