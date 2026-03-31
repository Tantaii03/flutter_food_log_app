// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_food_log_app/models/food.dart';
import 'package:flutter_food_log_app/services/supabase_service.dart';
import 'package:flutter_food_log_app/views/add_food_ui.dart';

class ShowAllFoodUi extends StatefulWidget {
  const ShowAllFoodUi({super.key});

  @override
  State<ShowAllFoodUi> createState() => _ShowAllFoodUiState();
}

class _ShowAllFoodUiState extends State<ShowAllFoodUi> {
  List<Food> foods = [];
  final service = SupabaseService();

  void loadAllFood() async {
    final data = await service.getAllFood();
    setState(() {
      foods = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadAllFood();
  }

  // ฟังก์ชันเลือก Emoji ตามชื่ออาหาร (ป้องกันค่าว่างด้วยการรับ String)
  String getFoodEmoji(String name) {
    String n = name.toLowerCase();
    if (n.contains('เส้น') || n.contains('ก๋วยเตี๋ยว') || n.contains('หมี่'))
      return '🍜';
    if (n.contains('ทอด') || n.contains('ไก่')) return '🍗';
    if (n.contains('ไข่')) return '🍳';
    if (n.contains('หวาน') || n.contains('เค้ก') || n.contains('ขนม'))
      return '🍰';
    if (n.contains('ไอศครีม') || n.contains('ไอติม') || n.contains('แข็งใส'))
      return '🍨';
    if (n.contains('น้ำ') || n.contains('กาแฟ')) return '🥤';
    return '🍛';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1),
      appBar: AppBar(
        backgroundColor: const Color(0xff4CAF50),
        title: const Text(
          'ช้อนชามอารามEat 🥗',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Image.asset(
              'assets/images/food_img.png',
              width: 180,
              height: 180,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: foods.isEmpty
                  ? const Center(child: Text('ยังไม่มีข้อมูลการกินเลย 🥗'))
                  : RefreshIndicator(
                      onRefresh: () async => loadAllFood(),
                      child: ListView.builder(
                        itemCount: foods.length,
                        itemBuilder: (context, index) {
                          // ดึงข้อมูลแต่ละแถวมาเก็บในตัวแปรเพื่อให้อ่านง่ายขึ้น
                          final item = foods[index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 8),
                            child: Container(
                              decoration: BoxDecoration(
                                color: index % 2 == 0
                                    ? Colors.white
                                    : const Color(0xffE8F5E9),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    // แก้ไข .withOpacity เป็น .withValues
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 5,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.transparent,
                                  child: Text(
                                    // แก้ปัญหา String? (ใช้ ?? "" เพื่อกันค่าว่าง)
                                    getFoodEmoji(item.foodName ?? ""),
                                    style: const TextStyle(fontSize: 28),
                                  ),
                                ),
                                title: Text(
                                  item.foodName ?? "ไม่มีชื่อรายการ",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                subtitle: Text(
                                  '📅 ${item.foodDate ?? ""} | 🕒 ${item.foodMeal ?? ""}',
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                                trailing: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      // แก้ปัญหา num? (ใช้ ?? 0.0 เพื่อกันค่าว่างก่อนเรียก toStringAsFixed)
                                      '฿${(item.foodPrice ?? 0.0).toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        color: Color(0xff4CAF50),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const Icon(Icons.chevron_right,
                                        color: Colors.grey, size: 20),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddFoodUi()),
          ).then((value) => loadAllFood());
        },
        label: const Text('เพิ่มรายการกิน',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.add_circle, color: Colors.white),
        backgroundColor: const Color(0xffFFB74D),
      ),
    );
  }
}
