import 'package:flutter/material.dart';
import '../logic/calculations.dart';
import 'result_screen.dart';

class Calc2Screen extends StatefulWidget {
  const Calc2Screen({super.key});

  @override
  State<Calc2Screen> createState() => _Calc2ScreenState();
}

class _Calc2ScreenState extends State<Calc2Screen> {
  final controllers = List.generate(8, (_) => TextEditingController());

  double getVal(int i) => double.tryParse(controllers[i].text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор для перерахунку елементарного складу та нижчої теплоти згоряння мазуту'),
        backgroundColor: const Color(0xFFE3F2FD),
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFF1F8E9),
              Color(0xFFFFFDE7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            buildField("Hg", 0),
            buildField("Cg", 1),
            buildField("Sg", 2),
            buildField("Og", 3),
            buildField("Vg", 4),
            buildField("Wg", 5),
            buildField("Ag", 6),
            buildField("Q", 7),

            const SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: const Color(0xFF90CAF9),
                foregroundColor: Colors.black87,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                String result = Calculations.calc2(
                  hg: getVal(0),
                  cg: getVal(1),
                  sg: getVal(2),
                  og: getVal(3),
                  vg: getVal(4),
                  wg: getVal(5),
                  ag: getVal(6),
                  qg: getVal(7),
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResultScreen(result: result),
                  ),
                );
              },
              child: const Text(
                "Розрахувати",
                style: TextStyle(fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildField(String label, int i) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controllers[i],
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}