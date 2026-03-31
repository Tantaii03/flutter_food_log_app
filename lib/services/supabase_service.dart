import 'package:flutter_food_log_app/models/food.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final supabase = Supabase.instance.client;

  // 1. ดึงข้อมูลทั้งหมด
  Future<List<Food>> getAllFood() async {
    // แก้จาก 'food_tb' เป็น 'tbfor_food'
    final response = await supabase
        .from('tbfor_food')
        .select()
        .order('foodDate', ascending: false); // เรียงตามวันที่ล่าสุด

    return response.map((data) => Food.fromJson(data)).toList();
  }

  // 2. เพิ่มข้อมูลใหม่
  Future<void> insertFood(Food food) async {
    // แก้จาก 'food_tb' เป็น 'tbfor_food'
    await supabase.from('tbfor_food').insert(food.toJson());
  }

  // 3. ลบข้อมูล (ถ้ามีฟังก์ชันนี้)
  Future<void> deleteFood(int id) async {
    await supabase.from('tbfor_food').delete().match({'id': id});
  }
}
