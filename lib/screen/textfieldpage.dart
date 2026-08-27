import 'package:flutter/material.dart';
import 'dart:math';

class ButtonPages extends StatefulWidget {
  const ButtonPages({super.key});

  @override
  State<ButtonPages> createState() => _ButtonPagesState();
}

class _ButtonPagesState extends State<ButtonPages> {
  // ตัวแปรสำหรับรับค่าจาก TextField
  final TextEditingController txt1 = TextEditingController();

  // ตัวแปรคำตอบที่สุ่ม
  String _answer = '';

  // ตัวแปรแสดงผลลัพธ์
  String _result = '';

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  // สร้างฟังก์ชันสุ่มตัวเลข 1 - 9
  String randomNumber() {
    var rgn = Random();
    String num = (rgn.nextInt(9) + 1).toString();
    return num;
  }

  // ฟังก์ชันเริ่มเกมใหม่
  void _newGame() {
    setState(() {
      _answer = randomNumber();
      _result = '';
      txt1.clear();
    });
  }

  // ฟังก์ชันตรวจสอบตัวเลขที่เดา
  void guessNumber() {
    setState(() {
      if (_answer == txt1.text) {
        _result = 'ถูกต้อง 🎉';
      } else {
        _result = 'คำตอบผิด ที่ถูกคือ : $_answer';
      }
    });
  }

  @override
  void dispose() {
    txt1.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เกมทายตัวเลข'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // ช่องสำหรับป้อนตัวเลข
              TextField(
                controller: txt1,
                keyboardType: TextInputType.number,
                maxLength: 1,
                decoration: const InputDecoration(
                  labelText: 'กรอกตัวเลข 1 - 9',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // แสดงผลลัพธ์
              Text(
                _result,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ปุ่มส่งคำตอบ
                  MaterialButton(
                    onPressed: guessNumber,
                    color: Colors.red,
                    child: const Text(
                      'ส่งคำตอบ',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // ปุ่มเริ่มใหม่
                  MaterialButton(
                    onPressed: _newGame,
                    color: Colors.blue,
                    child: const Text(
                      'เริ่มใหม่',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
