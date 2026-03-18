import 'package:flutter/material.dart';
import '../logic/calculations.dart';
import 'result_screen.dart';

class Calc1Screen extends StatefulWidget {
  const Calc1Screen({super.key});

  @override
  State<Calc1Screen> createState() => _Calc1ScreenState();
}

class _Calc1ScreenState extends State<Calc1Screen> {
  final controllers = List.generate(7, (_) => TextEditingController());

  double getVal(int i) => double.tryParse(controllers[i].text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор для розрахунку складу сухої та горючої маси палива'),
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
            buildField("Hp", 0),
            buildField("Cp", 1),
            buildField("Sp", 2),
            buildField("Np", 3),
            buildField("Op", 4),
            buildField("Wp", 5),
            buildField("Ap", 6),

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
                String result = Calculations.calc1(
                  hp: getVal(0),
                  cp: getVal(1),
                  sp: getVal(2),
                  np: getVal(3),
                  op: getVal(4),
                  wp: getVal(5),
                  ap: getVal(6),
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
          labelText: "$label %",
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