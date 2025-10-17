import 'package:flutter/material.dart';

void main() {
  runApp(const Kalkulator());
}

class Kalkulator extends StatelessWidget {
  const Kalkulator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TampilanK());
  }
}

class TampilanK extends StatefulWidget {
  const TampilanK({super.key});

  @override
  State<TampilanK> createState() => _TampilanKState();
}

class _TampilanKState extends State<TampilanK> {
  // kontroller
  final _bbController = TextEditingController();
  final _tbController = TextEditingController();

  // pembuatan variabel hasil
  double? scoreBMI;
  String kategori = "masih kosong";
  String gender = "Laki-laki";

  // fungsi untuk tombol hitung
  void hitungBMI() {
    double berat = double.tryParse(_bbController.text) ?? 0;
    double tinggi = double.tryParse(_tbController.text) ?? 0;

    setState(() {
      if (berat > 0 && tinggi > 0) {
        // rumus bmi
        double bmi = berat / ((tinggi / 100) * (tinggi / 100));
        scoreBMI = bmi;
        // mencari kategori
        if (gender == "Laki-laki") {
          if (bmi < 18.5) {
            kategori = "Cungkring";
          } else if (bmi < 25) {
            kategori = "Normal bos";
          } else if (bmi < 30) {
            kategori = "Gendut";
          } else {
            kategori = "Obesitas";
          }
        } else {
          if (bmi < 18.0) {
            kategori = "Cungkring";
          } else if (bmi < 24.0) {
            kategori = "Normal";
          } else if (bmi < 20.0) {
            kategori = "Gendut";
          } else {
            kategori = "Obesitas";
          }
        }
      } else {
        scoreBMI = null;
        kategori = "Tidak valid";
      }
    });
    // mencari score bmi
  }

  void resetForm() {
    setState(() {
      _bbController.clear();
      _tbController.clear();
      scoreBMI = null;
      kategori = "masih kosong";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      appBar: AppBar(
        title: const Text(
          "Hitung Berat Badan",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const Text(
                "Masukkan Data Anda",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              // Input Berat Badan
              TextField(
                controller: _bbController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Berat Badan (kg)",
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.monitor_weight),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Input Tinggi Badan
              TextField(
                controller: _tbController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Tinggi Badan (cm)",
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.height),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Dropdown Jenis Kelamin
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Jenis Kelamin : "),
                  DropdownButton<String>(
                    value: gender,
                    items: const [
                      DropdownMenuItem(
                        value: "Laki-laki",
                        child: Text("Laki-laki"),
                      ),
                      DropdownMenuItem(
                        value: "Perempuan",
                        child: Text("Perempuan"),
                      ),
                    ],
                    onChanged: (val) {
                      setState(() {
                        gender = val!;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Tombol Hitung & Reset
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: hitungBMI,
                    icon: const Icon(Icons.calculate),
                    label: const Text("Hitung"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: resetForm,
                    icon: const Icon(Icons.refresh),
                    label: const Text("Reset"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Hasil BMI
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: 300,
                  child: Column(
                    children: [
                      Text(
                        scoreBMI?.toStringAsFixed(1) ?? '0',
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      Text(kategori, style: const TextStyle(fontSize: 30)),
                      Text(
                        "($gender)",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
