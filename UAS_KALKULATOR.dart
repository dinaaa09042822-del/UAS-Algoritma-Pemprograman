
import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator',
      theme: ThemeData.dark(),
      home: const KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() =>
      _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String display = '0';
  double? angkaPertama;
  String? operator;
  bool angkaBaru = false;

  // Memasukkan angka
  void inputAngka(String angka) {
    setState(() {
      if (display == 'Error') {
        display = '0';
      }

      if (angkaBaru) {
        display = angka;
        angkaBaru = false;
      } else if (display == '0') {
        display = angka;
      } else {
        display += angka;
      }
    });
  }

  // Memasukkan koma desimal
  void inputDesimal() {
    setState(() {
      if (display == 'Error') {
        display = '0';
      }

      if (angkaBaru) {
        display = '0.';
        angkaBaru = false;
      } else if (!display.contains('.')) {
        display += '.';
      }
    });
  }

  // Memilih operator
  void pilihOperator(String op) {
    if (display == 'Error') return;

    angkaPertama = double.tryParse(display);

    if (angkaPertama == null) return;

    operator = op;
    angkaBaru = true;
  }

  // Menghitung hasil
  void hitung() {
    if (angkaPertama == null || operator == null) {
      return;
    }

    double? angkaKedua = double.tryParse(display);

    if (angkaKedua == null) return;

    double hasil = 0;

    switch (operator) {
      case '+':
        hasil = angkaPertama! + angkaKedua;
        break;

      case '-':
        hasil = angkaPertama! - angkaKedua;
        break;

      case '×':
        hasil = angkaPertama! * angkaKedua;
        break;

      case '÷':
        if (angkaKedua == 0) {
          setState(() {
            display = 'Error';
            angkaPertama = null;
            operator = null;
            angkaBaru = true;
          });
          return;
        }
        hasil = angkaPertama! / angkaKedua;
        break;
    }

    setState(() {
      display = formatHasil(hasil);
      angkaPertama = null;
      operator = null;
      angkaBaru = true;
    });
  }

  // Format hasil agar tidak menampilkan nol berlebihan
  String formatHasil(double hasil) {
    if (!hasil.isFinite) return 'Error';

    if (hasil == hasil.truncateToDouble()) {
      return hasil.toStringAsFixed(0);
    }

    return hasil.toStringAsFixed(8)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  // Menghapus semua angka
  void hapusSemua() {
    setState(() {
      display = '0';
      angkaPertama = null;
      operator = null;
      angkaBaru = false;
    });
  }

  // Menghapus satu angka
  void hapusSatu() {
    setState(() {
      if (display == 'Error' || angkaBaru) {
        display = '0';
        angkaBaru = false;
      } else if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  // Mengubah positif menjadi negatif
  void ubahTanda() {
    setState(() {
      if (display == 'Error') return;

      double angka = double.parse(display);
      display = formatHasil(-angka);
    });
  }

  // Menghitung persentase
  void persen() {
    setState(() {
      if (display == 'Error') return;

      double angka = double.parse(display);
      display = formatHasil(angka / 100);
    });
  }

  // Membuat tombol kalkulator
  Widget tombol(
    String teks, {
    Color warna = const Color(0xFF303442),
    Color warnaTeks = Colors.white,
    VoidCallback? aksi,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: aksi,
          style: ElevatedButton.styleFrom(
            backgroundColor: warna,
            foregroundColor: warnaTeks,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.zero,
            elevation: 0,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              teks,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const warnaOperator = Color(0xFFF59E0B);
    const warnaFungsi = Color(0xFF64748B);

    return Scaffold(
      backgroundColor: const Color(0xFF171923),

      appBar: AppBar(
        backgroundColor: const Color(0xFF171923),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'KALKULATOR',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [

            // Tampilan angka
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                alignment: Alignment.bottomRight,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    display,
                    style: const TextStyle(
                      fontSize: 55,
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),

            // Baris pertama
            Expanded(
              child: Row(
                children: [
                  tombol('AC',
                    warna: warnaFungsi,
                    aksi: hapusSemua),
                  tombol('+/-',
                    warna: warnaFungsi,
                    aksi: ubahTanda),
                  tombol('%',
                    warna: warnaFungsi,
                    aksi: persen),
                  tombol('÷',
                    warna: warnaOperator,
                    aksi: () => pilihOperator('÷')),
                ],
              ),
            ),

            // Baris kedua
            Expanded(
              child: Row(
                children: [
                  tombol('7', aksi: () => inputAngka('7')),
                  tombol('8', aksi: () => inputAngka('8')),
                  tombol('9', aksi: () => inputAngka('9')),
                  tombol('×',
                    warna: warnaOperator,
                    aksi: () => pilihOperator('×')),
                ],
              ),
            ),

            // Baris ketiga
            Expanded(
              child: Row(
                children: [
                  tombol('4', aksi: () => inputAngka('4')),
                  tombol('5', aksi: () => inputAngka('5')),
                  tombol('6', aksi: () => inputAngka('6')),
                  tombol('−',
                    warna: warnaOperator,
                    aksi: () => pilihOperator('-')),
                ],
              ),
            ),

            // Baris keempat
            Expanded(
              child: Row(
                children: [
                  tombol('1', aksi: () => inputAngka('1')),
                  tombol('2', aksi: () => inputAngka('2')),
                  tombol('3', aksi: () => inputAngka('3')),
                  tombol('+',
                    warna: warnaOperator,
                    aksi: () => pilihOperator('+')),
                ],
              ),
            ),

            // Baris kelima
            Expanded(
              child: Row(
                children: [
                  tombol('0',
                    flex: 2,
                    aksi: () => inputAngka('0')),
                  tombol('⌫',
                    aksi: hapusSatu),
                  tombol('.',
                    aksi: inputDesimal),
                  tombol('=',
                    warna: warnaOperator,
                    aksi: hitung),
                ],
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
