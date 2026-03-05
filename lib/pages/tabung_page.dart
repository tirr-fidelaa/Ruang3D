import 'package:flutter/material.dart';
import 'dart:math';

class TabungPage extends StatefulWidget {
  @override
  _TabungPageState createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  final TextEditingController radiusController = TextEditingController();
  final TextEditingController tinggiController = TextEditingController();
  double hasil = 0;

  void hitungVolume() {
    double r = double.parse(radiusController.text);
    double t = double.parse(tinggiController.text);
    setState(() {
      hasil = pi * r * r * t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Volume Tabung')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Masukkan jari-jari'),
            ),
            TextField(
              controller: tinggiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Masukkan tinggi'),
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