class Food {
  String? id;
  String? foodName;
  String? foodDate;
  String? foodMeal;
  double? foodPrice;
  int? foodPerson;

  Food({
    this.id,
    this.foodName,
    this.foodDate,
    this.foodMeal,
    this.foodPrice,
    this.foodPerson,
  });

  // แปลงจาก Supabase Map -> Flutter Object
  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      foodName: json['foodName'] ?? 'ไม่ระบุชื่ออาหาร',
      foodDate: json['foodDate'] ?? '',
      foodMeal: json['foodMeal'] ?? '',
      // ป้องกัน Error เรื่องประเภทตัวเลข
      foodPrice: json['foodPrice'] != null
          ? double.parse(json['foodPrice'].toString())
          : 0.0,
      foodPerson: json['foodPerson'] ?? 1,
    );
  }

  // แปลงจาก Flutter Object -> Map เพื่อ Insert/Update
  Map<String, dynamic> toJson() {
    return {
      'foodName': foodName,
      'foodDate': foodDate,
      'foodMeal': foodMeal,
      'foodPrice': foodPrice,
      'foodPerson': foodPerson,
    };
  }
}
