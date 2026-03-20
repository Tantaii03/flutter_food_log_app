import 'package:flutter/material.dart';

class AddFoodUi extends StatefulWidget {
  const AddFoodUi({super.key});

  @override
  State<AddFoodUi> createState() => _AddFoodUiState();
}

class _AddFoodUiState extends State<AddFoodUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1),
      appBar: AppBar(
        // 🌿 ใช้สีเขียวเดียวกับ Loading ในหน้าแรก
        backgroundColor: const Color(0xff4CAF50),
        title: const Text(
          'เพิ่มรายการอาหารที่ชอบกับเถอะ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context); // ย้อนกลับไปหน้า ShowAllFoodUi
          },
          icon: const Icon(
            Icons.arrow_back_ios_new, // ใช้ Icon แบบ iOS จะดูโมเดิร์นกว่า
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 40),

              const Text(
                '🍱 🥙 🍰',
                style: TextStyle(fontSize: 40),
              ),

              const SizedBox(height: 20),

              const Text(
                'เพิ่มข้อมูลอาหารของคุณ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff333333),
                ),
              ),

              const SizedBox(height: 30),

              // --- พื้นที่สำหรับใส่ TextField หรือ Form ในอนาคต ---

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFFB74D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3,
                  ),
                  child: const Text(
                    'บันทึกรายการอาหาร',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
