import 'package:flutter/material.dart';
import 'dart:math';

class BolaPage extends StatefulWidget {
  @override
  _BolaPageState createState() => _BolaPageState();
}

class _BolaPageState extends State<BolaPage> {
  final TextEditingController radiusController = TextEditingController();
  double hasil = 0;

  void hitungVolume() {
    double r = double.parse(radiusController.text);
    setState(() {
      hasil = 4 / 3 * pi * r * r * r;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Volume Bola')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Masukkan jari-jari'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: hitungVolume,
              child: Text('Hitung'),
            ),
            SizedBox(height: 20),
            Text('Hasil: $hasil'),
          ],
        ),
      ),
    );
  }
}