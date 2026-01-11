// Lớp cha
class Car {
  String name;
  Car(this.name);
  String honk() => "Bíp bíp! (Còi hơi)";
}

// Lớp con
class ElectricCar extends Car {
  int battery;
  ElectricCar(String name, this.battery) : super(name);
  
  @override
  String honk() => "Im lặng... (Động cơ điện $battery%)";
}