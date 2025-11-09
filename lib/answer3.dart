import 'package:flutter/material.dart';

void main() {
  runApp(const CarWashApp());
}

class CarWashApp extends StatelessWidget {
  const CarWashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Wash Calculator',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const CarWashCalculatorPage(),
    );
  }
}

// 1. สร้าง Form และ Key (ในบริบทนี้สามารถละ GlobalKey<FormState> ได้หากไม่มีการ validate ฟอร์มที่ซับซ้อน)
class CarWashCalculatorPage extends StatefulWidget {
  const CarWashCalculatorPage({super.key});

  @override
  State<CarWashCalculatorPage> createState() => _CarWashCalculatorPageState();
}

class _CarWashCalculatorPageState extends State<CarWashCalculatorPage> {
  // 2. การจัดการ State (ประเภทรถ)
  // สร้างตัวแปร int _basePrice = 150; (ค่าเริ่มต้น)
  int _basePrice = 150;
  
  // ใช้ int? สำหรับ DropdownButton เพื่อเก็บค่าที่เลือก (ตรงกับ _basePrice)
  int? _selectedCarSizeValue;

  // รายการตัวเลือกสำหรับ DropdownButton
  final List<Map<String, dynamic>> _carSizeOptions = [
    {'name': 'รถเล็ก (Small)', 'value': 150},
    {'name': 'รถเก๋ง (Medium)', 'value': 200},
    {'name': 'รถ SUV/กระบะ (Large)', 'value': 250},
  ];

  // 3. การจัดการ State (บริการเสริม)
  // สร้างตัวแปร bool _bool_vacuum = false; (ดูดฝุ่น)
  bool _bool_vacuum = false;
  // สร้างตัวแปร bool _bool_wax = false; (เคลือบแว็กซ์)
  bool _bool_wax = false;

  // 4. การคำนวณ: ตัวแปรสำหรับเก็บราคารวม
  int _totalPrice = 0;

  // ฟังก์ชันสำหรับคำนวณราคารวมทั้งหมด
  void _calculateTotal() {
    // 4.1 สูตร: Total = _basePrice
    int total = _basePrice;

    // 4.2 ถ้า _bool_vacuum == true ให้ Total += 50
    if (_bool_vacuum) {
      total += 50;
    }

    // 4.3 ถ้า _bool_wax == true ให้ Total += 100
    if (_bool_wax) {
      total += 100;
    }

    // 5. การแสดงผล: อัปเดต _totalPrice และเรียก setState()
    setState(() {
      _totalPrice = total;
    });
  }

  // กำหนดค่าเริ่มต้นเมื่อ Widget ถูกสร้าง
  @override
  void initState() {
    super.initState();
    // กำหนดค่าเริ่มต้นของ Dropdown เป็นตัวเลือกแรก
    _selectedCarSizeValue = _carSizeOptions[0]['value'] as int;
    // กำหนด _basePrice เริ่มต้น
    _basePrice = _selectedCarSizeValue!; 
    // คำนวณราคารวมเริ่มต้น
    _calculateTotal(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณค่าบริการล้างรถ', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      // *ใช้ SingleChildScrollView เพื่อป้องกัน Overflow เมื่อแป้นพิมพ์ปรากฏ*
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- ส่วนที่ 2: การจัดการ State (ประเภทรถ) ---
            const Text(
              'ขนาดรถ:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // สร้าง DropdownButton<int>
            DropdownButton<int>(
              isExpanded: true,
              value: _selectedCarSizeValue,
              hint: const Text('เลือกรถ'),
              onChanged: (int? newValue) {
                // เมื่อผู้ใช้เลือก ให้ setState() อัปเดต _basePrice และค่าที่เลือก
                if (newValue != null) {
                  setState(() {
                    _selectedCarSizeValue = newValue;
                    _basePrice = newValue;
                    _calculateTotal(); // คำนวณใหม่ทุกครั้งที่เลือก
                  });
                }
              },
              items: _carSizeOptions.map<DropdownMenuItem<int>>((option) {
                return DropdownMenuItem<int>(
                  value: option['value'] as int,
                  child: Text('${option['name']} - ${option['value']} บาท'),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),
            
            // --- ส่วนที่ 3: การจัดการ State (บริการเสริม) ---
            const Text(
              'บริการเสริม:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            
            // สร้าง CheckboxListTile สำหรับ 'ดูดฝุ่น'
            CheckboxListTile(
              title: Text('ดูดฝุ่น (+50 บาท)'),
              subtitle: Text('(ถูกกับ _vacuum)'),
              value: _bool_vacuum,
              onChanged: (bool? newValue) {
                setState(() {
                  _bool_vacuum = newValue!;
                  _calculateTotal(); // คำนวณใหม่ทุกครั้งที่เลือก
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),

            // สร้าง CheckboxListTile สำหรับ 'เคลือบแว็กซ์'
            CheckboxListTile(
              title: Text('เคลือบแว็กซ์ (+100 บาท)'),
              subtitle: Text('(ถูกกับ _wax)'),
              value: _bool_wax,
              onChanged: (bool? newValue) {
                setState(() {
                  _bool_wax = newValue!;
                  _calculateTotal(); // คำนวณใหม่ทุกครั้งที่เลือก
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),

            const SizedBox(height: 40),
            
            // --- ส่วนที่ 4 และ 5: การคำนวณและแสดงผล ---
            // สร้าง Elevated Button "คำนวณราคา"
            ElevatedButton(
              onPressed: _calculateTotal, // เมื่อกดให้เรียกฟังก์ชันคำนวณ
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: const Size(double.infinity, 50), // ขยายเต็มความกว้าง
              ),
              child: const Text(
                'คำนวณราคา',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 40),
            
            // สร้าง Text ขนาดใหญ่ที่แสดงผล
            Center(
              child: Text(
                'ราคารวม: $_totalPrice บาท',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Text(
              '* Text นี้จะถูกอัปเดตอัตโนมัติทุกครั้งที่ setState() ถูกเรียกโดย Dropdown หรือ Checkbox',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}