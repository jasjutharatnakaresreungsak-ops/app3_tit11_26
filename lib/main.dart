import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          primary: const Color(0xFFFF7EB3),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF5F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFD1E3),
          foregroundColor: Color(0xFFC2477A),
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF7EB3),
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(56),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Color(0xFFFFC1D9), width: 2),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// กล่องแสดงผลลัพธ์สีชมพู
class ResultBox extends StatelessWidget {
  const ResultBox({super.key, required this.detail, required this.result});
  final String detail;
  final String result;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFA6C9), Color(0xFFFF7EB3)],
        ),
        borderRadius: BorderRadius.circular(36),
      ),
      child: Column(
        children: [
          const Text('🎀', style: TextStyle(fontSize: 36)),
          Text(detail,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 8),
          Text(result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// หน้าเมนู (ไม่เกี่ยวกับ...)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🌸 เมนู 🌸')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text('🐰', style: TextStyle(fontSize: 88)),
            const Text('💗 เลือกเมนูได้เลย 💗',
                style: TextStyle(fontSize: 20, color: Color(0xFFC2477A))),
            const SizedBox(height: 24),
            ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CalculatePage()
                    ),
                  );
                },
                icon: const Icon(Icons.change_history),
                label: const Text('คำนวณพื้นที่')
            ),
            const SizedBox(height: 16),
            // ปุ่มใหม่
            ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => RankinePage()
                    ),
                  );
                },
                icon: const Icon(Icons.thermostat),
                label: const Text('เซลเซียสเป็นแรงคิน')
            ),
          ],
        ),
      ),
    );
  }
}

// หน้าคำนวณ
class CalculatePage extends StatefulWidget {
  const CalculatePage({super.key});
  @override
  State<CalculatePage> createState() => _CalculatePageState();
}

class _CalculatePageState extends State<CalculatePage> {
  // กำหนดตัวแปร = 1/2 * ฐาน * สูง
  // input = 1/2 input1 * input2

  // เก็บค่าจาก TextField
  final baseController = TextEditingController();
  final heightController = TextEditingController();

  double area = 0;
  double base = 0;
  double height = 0;

  void calculate() {
    base = double.tryParse(baseController.text) ?? 0;
    height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = base * height * 0.5;
    });
  }

  // แสดงผลลัพธ์
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🍓 พื้นที่สามเหลี่ยม 🍓')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ResultBox(
              detail: 'ฐาน: ${base} และ สูง: ${height} เมตร',
              result: 'พื้นที่: ${area} ตารางเมตร',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: baseController,
              decoration: InputDecoration(
                  label: Text('ฐาน (เมตร)'),
                  icon: Icon(Icons.straighten),
                  iconColor: Color(0xFFFF7EB3)
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: heightController,
              decoration: InputDecoration(
                  label: Text('ความสูง (เมตร)'),
                  icon: Icon(Icons.height),
                  iconColor: Color(0xFFFF7EB3)
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
                onPressed: calculate,
                icon: const Icon(Icons.calculate),
                label: const Text('คำนวณเลย 💕')
            ),
          ],
        ),
      ),
    );
  }
}

// หน้าแปลงเซลเซียสเป็นแรงคิน
class RankinePage extends StatefulWidget {
  const RankinePage({super.key});
  @override
  State<RankinePage> createState() => _RankinePageState();
}

class _RankinePageState extends State<RankinePage> {
  // สูตร: แรงคิน = (เซลเซียส + 273.15) * 9/5

  // เก็บค่าจาก TextField
  final celsiusController = TextEditingController();

  double celsius = 0;
  double rankine = 0;

  void calculate() {
    celsius = double.tryParse(celsiusController.text) ?? 0;

    setState(() {
      rankine = (celsius + 273.15) * 9 / 5;
    });
  }

  // แสดงผลลัพธ์
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🧁 เซลเซียสเป็นแรงคิน 🧁')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ResultBox(
              detail: 'เซลเซียส: ${celsius} °C',
              result: 'แรงคิน: ${rankine.toStringAsFixed(2)} °R',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: celsiusController,
              decoration: InputDecoration(
                  label: Text('อุณหภูมิ (เซลเซียส)'),
                  icon: Icon(Icons.thermostat),
                  iconColor: Color(0xFFFF7EB3)
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
                onPressed: calculate,
                icon: const Icon(Icons.calculate),
                label: const Text('คำนวณเลย 💕')
            ),
          ],
        ),
      ),
    );
  }
}