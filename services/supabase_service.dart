//ใช้เพื่อเขียนโค้ดคำสั่งที่จะทำงานร่วมกับ Supabase เช่น การเชื่อมต่อฐานข้อมูล การดึงข้อมูล การเพิ่มข้อมูล
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  //สร้างตัวแปร Object/Instance ของ SupabaseClient เพื่อใช้ในการเชื่อมต่อและทำงานกับ Supabase
  final SupabaseClient supabase = Supabase.instance.client;
  //ส่วนของMethods/Functions ที่จะใช้ในการทำงานกับ Supabase เช่น การดึงข้อมูล การเพิ่มข้อมูล การอัปเดตข้อมูล การดูหรือลบ
}
