// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
// อย่าลืมสร้างไฟล์หรือ import หน้า AddFoodUi นะครับ
import 'package:flutter_food_log_app/views/add_food_ui.dart';

class ShowAllFoodUi extends StatefulWidget {
  const ShowAllFoodUi({super.key});

  @override
  State<ShowAllFoodUi> createState() => _ShowAllFoodUiState();
}

class _ShowAllFoodUiState extends State<ShowAllFoodUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1),
      appBar: AppBar(
        // 🌿 ปรับสี AppBar เป็นสีเขียวเพื่อให้เข้ากับธีม Loading ในหน้าแรก
        backgroundColor: const Color(0xff4CAF50),
        title: const Text(
          'EatFoodList ได้เวลาเพิ่มความอร่อย',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
            // ส่วนแสดง Logo
            Image.asset(
              'assets/images/food_img.png',
              width: 250,
              height: 250,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            // ส่วนแสดงรายการกินทั้งหมดที่บันทึกไว้ที่ Supabase
          ],
        ),
      ),
      // ปรับตำแหน่งปุ่มให้อยู่กึ่งกลาง (CenterDocked)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddFoodUi(),
            ),
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
        backgroundColor: const Color(0xffFFB74D),
      ),
    );
  }
}
