class Food {
  String? id;
  DateTime? createAt; // แก้จาก create at ที่พิมพ์ผิดใน log
  DateTime? foodDate;
  String? foodName;
  String? foodMeal;
  double? foodPrice;
  int? foodPerson;

  // Constructor: ใช้สำหรับกำหนดค่าเริ่มต้น
  Food({
    this.id,
    this.createAt,
    this.foodDate,
    this.foodName,
    this.foodMeal,
    this.foodPrice,
    this.foodPerson,
  });

  // สำหรับแปลงข้อมูลจาก Map (Supabase) มาเป็น Object Food
  factory Food.fromMap(Map<String, dynamic> map) => Food(
        id: map['id'] as String,
        createAt: DateTime.parse(map['create_at'] as String),
        foodDate: DateTime.parse(map['foodDate'] as String),
        foodMeal: map['foodMeal'] as String,
        foodName: map['foodName'] as String,
        foodPrice: double.parse(map['foodPrice'] as String),
        foodPerson: int.parse(map['foodPerson'] as String),
      );

  // สำหรับแปลงจาก Object Food เป็น Map เพื่อส่งไปเก็บที่ Supabase
  Map<String, dynamic> toJson() {
    return {
      'food_date': foodDate,
      'food_name': foodName,
      'food_meal': foodMeal,
      'food_price': foodPrice,
      'food_person': foodPerson,
    };
  }
}
