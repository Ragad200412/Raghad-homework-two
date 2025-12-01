import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView( // لتفعيل التمرير
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // القسم العلوي
            Container(
              height: 250,
              color: Colors.blue.shade800,
              child: const Center(
                child: Text(
                  'مرحبا بك في واجهة الدكتور',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // القسم الأوسط: معلومات الفورم
            Container(
              color: Colors.grey.shade200, // خلفية فاتحة واضحة
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'معلومات مهمة:',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'الرجاء تعبئة البيانات أدناه بدقة، جميع الحقول مطلوبة.',
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                  const SizedBox(height: 20),

                  // الحقول النصية
                  const TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'اسمك',
                    ),
                  ),
                  const SizedBox(height: 15),

                  const TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'البريد الإلكتروني',
                    ),
                  ),
                  const SizedBox(height: 15),

                  const TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'رقم الهاتف',
                    ),
                  ),
                  const SizedBox(height: 15),

                  const TextField(
                    maxLines: 5,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'ملاحظات إضافية',
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // القسم السفلي: زر الإرسال
            Container(
              height: 150,
              color: Colors.orangeAccent.shade200,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    child: Text(
                      'إرسال',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50), // مسافة إضافية للتمرير
          ],
        ),
      ),
    );
  }
}
