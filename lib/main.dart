import 'package:flutter/material.dart';

void main() {
  runApp(Ruang3DApp());
}

class Ruang3DApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ruang3D",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        fontFamily: "Roboto",
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedBangun = 0;

  TextEditingController sisiController = TextEditingController();
  TextEditingController jariController = TextEditingController();
  TextEditingController tinggiController = TextEditingController();

  double hasil = 0;

  void hitung() {

    setState(() {

      if (selectedBangun == 0) {

        double s = double.tryParse(sisiController.text) ?? 0;
        hasil = s * s * s;

      }

      if (selectedBangun == 1) {

        double r = double.tryParse(jariController.text) ?? 0;
        double t = double.tryParse(tinggiController.text) ?? 0;
        hasil = 3.14 * r * r * t;

      }

      if (selectedBangun == 2) {

        double r = double.tryParse(jariController.text) ?? 0;
        hasil = 4 / 3 * 3.14 * r * r * r;

      }

    });

  }

  void resetForm() {

    sisiController.clear();
    jariController.clear();
    tinggiController.clear();

    setState(() {
      hasil = 0;
    });
  }

  Widget bangunButton(int index, IconData icon, String title) {

    bool aktif = selectedBangun == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedBangun = index;
          });
          resetForm();
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 6),
          padding: EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: aktif ? Colors.grey : Colors.grey[900],
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Icon(icon, size: 34, color: Colors.white),
              SizedBox(height: 6),
              Text(title, style: TextStyle(color: Colors.white))
            ],
          ),
        ),
      ),
    );

  }

  Widget inputBangun() {

    if (selectedBangun == 0) {

      return TextField(
        controller: sisiController,
        keyboardType: TextInputType.number,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: "Masukkan sisi",
          labelStyle: TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.grey[900],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );

    }

    if (selectedBangun == 1) {

      return Column(
        children: [

          TextField(
            controller: jariController,
            keyboardType: TextInputType.number,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: "Masukkan jari jari",
              labelStyle: TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            controller: tinggiController,
            keyboardType: TextInputType.number,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: "Masukkan tinggi",
              labelStyle: TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

        ],
      );

    }

    if (selectedBangun == 2) {

      return TextField(
        controller: jariController,
        keyboardType: TextInputType.number,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: "Masukkan jari jari",
          labelStyle: TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.grey[900],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );

    }

    return Container();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Ruang3D",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 25),

              Row(
                children: [

                  bangunButton(0, Icons.square_outlined, "Kubus"),
                  bangunButton(1, Icons.circle_outlined, "Tabung"),
                  bangunButton(2, Icons.sports_baseball_outlined, "Bola"),

                ],
              ),

              SizedBox(height: 30),

              inputBangun(),

              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: hitung,
                  child: Text(
                    "Hitung Volume",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              SizedBox(height: 30),

              Text(
                "Hasil",
                style: TextStyle(color: Colors.white70),
              ),

              SizedBox(height: 8),

              Text(
                hasil.toString(),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )

            ],
          ),
        ),
      ),

    );

  }

}