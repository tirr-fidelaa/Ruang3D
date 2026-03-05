import 'package:flutter/material.dart';

class KubusPage extends StatefulWidget {
  @override
  _KubusPageState createState() => _KubusPageState();
}

class _KubusPageState extends State<KubusPage> {

  TextEditingController sisiController = TextEditingController();
  double volume = 0;

  void hitungVolume() {
    double sisi = double.parse(sisiController.text);
    setState(() {
      volume = sisi * sisi * sisi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Volume Kubus"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: sisiController,
              keyboardType: TextInputType.number,
              style: TextStyle(fontSize: 28),
              decoration: InputDecoration(
                labelText: "Masukkan Sisi",
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: hitungVolume,
              child: Text("Hitung", style: TextStyle(fontSize: 20)),
            ),

            SizedBox(height: 30),

            Text(
              "Volume: $volume",
              style: TextStyle(fontSize: 32),
            )
          ],
        ),
      ),
    );
  }
}