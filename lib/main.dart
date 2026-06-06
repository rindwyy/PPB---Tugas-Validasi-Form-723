import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(const AplikasiValidasiForm());
}

class AplikasiValidasiForm extends StatelessWidget {
  const AplikasiValidasiForm({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 723-Validasi Form',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 255, 162, 243),
      ),
      home: const LayarValidasi(),
    );
  }
}

class LayarValidasi extends StatefulWidget {
  const LayarValidasi({super.key});

  @override
  State<LayarValidasi> createState() => _LayarValidasiState();
}

class _LayarValidasiState extends State<LayarValidasi> {
  // Soal 1
  final _key1 = GlobalKey<FormState>();
  final _inputProduk = TextEditingController();

  // Soal 2
  final _key2 = GlobalKey<FormState>();
  final _inputEmail = TextEditingController();
  final _inputPassword = TextEditingController();
  final _inputConfirmPassword = TextEditingController();
  bool _sudahDaftar = false;

  // Soal 3
  final _key3 = GlobalKey<FormState>();
  final _inputNoHp = TextEditingController();

  // Soal 4
  final _key4 = GlobalKey<FormState>();
  final _inputTanggal = TextEditingController();
  String _hasilFormatIso = '';

  // Soal 5
  final _key5 = GlobalKey<FormState>();
  final _inputJalan = TextEditingController();
  final _inputKodePos = TextEditingController();
  final _inputKota = TextEditingController();
  String? _errorAlamatGlobal;

  @override
  void dispose() {
    _inputProduk.dispose();
    _inputEmail.dispose();
    _inputPassword.dispose();
    _inputConfirmPassword.dispose();
    _inputNoHp.dispose();
    _inputTanggal.dispose();
    _inputJalan.dispose();
    _inputKodePos.dispose();
    _inputKota.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas 723 - Validasi Form'),
        backgroundColor: const Color.fromARGB(255, 255, 162, 243),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Soal 1
            const Text(
              'Soal 1: Validasi Nama Produk',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _key1,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _inputProduk,
                    decoration: const InputDecoration(
                      labelText: 'Nama Produk',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama produk tidak boleh kosong ya';
                      }
                      if (value.length < 5 || value.length > 30) {
                        return 'Panjang nama produk minimal 5 dan maksimal 30';
                      }
                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return 'Harus mengandung minimal satu angka';
                      }
                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return 'Harus mengandung minimal satu huruf kapital';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_key1.currentState!.validate()) {
                        print('Nama Produk Valid: ${_inputProduk.text}');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Valid: ${_inputProduk.text}')),
                        );
                      }
                    },
                    child: const Text('Cek Nama'),
                  ),
                ],
              ),
            ),
            const Divider(height: 40),

            // Soal 2
            const Text(
              'Soal 2: Form Pendaftaran Akun',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _key2,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _inputEmail,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Email tidak boleh kosong';
                      }
                      if (!RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+$").hasMatch(val)) {
                        return 'Format email salah';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _inputPassword,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Kata Sandi',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return 'Kata sandi wajib diisi';
                      }
                      if (val.length < 8) {
                        return 'Kata sandi minimal 8 karakter';
                      }
                      if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$').hasMatch(val)) {
                        return 'Harus mengandung minimal 1 huruf besar, 1 huruf kecil, dan 1 angka';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _inputConfirmPassword,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Konfirmasi Kata Sandi',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return 'Konfirmasi kata sandi tidak boleh kosong';
                      }
                      if (val != _inputPassword.text) {
                        return 'Konfirmasi kata sandi tidak cocok dengan kata sandi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_key2.currentState!.validate()) {
                        setState(() {
                          _sudahDaftar = true;
                        });
                      } else {
                        setState(() {
                          _sudahDaftar = false;
                        });
                      }
                    },
                    child: const Text('Daftar'),
                  ),
                  if (_sudahDaftar)
                    const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        'Pendaftaran Berhasil! Semua data valid.',
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            ),
            const Divider(height: 40),

            // Soal 3
            const Text(
              'Soal 3: Validasi Nomor Telepon',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _key3,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _inputNoHp,
                    decoration: const InputDecoration(
                      labelText: 'Nomor Telepon (+62 / +1)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nomor telepon tidak boleh kosong';
                      }
                      if (!value.startsWith('+62') && !value.startsWith('+1')) {
                        return 'Nomor harus diawali +62 (Indonesia) atau +1 (AS)';
                      }
                      if (value.startsWith('+62')) {
                        if (!RegExp(r'^\+62\d{7,12}$').hasMatch(value)) {
                          return 'Format nomor tidak valid';
                        }
                      } else if (value.startsWith('+1')) {
                        if (!RegExp(r'^\+1\d{8,13}$').hasMatch(value)) {
                          return 'Format nomor tidak valid';
                        }
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_key3.currentState!.validate()) {
                        print('Nomor HP lolos: ${_inputNoHp.text}');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Nomor HP disimpan: ${_inputNoHp.text}')),
                        );
                      }
                    },
                    child: const Text('Simpan'),
                  ),
                ],
              ),
            ),
            const Divider(height: 40),

            // Soal 4
            const Text(
              'Soal 4: Format Tanggal Lahir',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _key4,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _inputTanggal,
                    decoration: const InputDecoration(
                      labelText: 'Tanggal Lahir (DD-MM-YYYY)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return 'Tanggal lahir wajib diisi';
                      }
                      if (!RegExp(r"^\d{2}-\d{2}-\d{4}$").hasMatch(val)) {
                        return 'Format harus pas DD-MM-YYYY';
                      }

                      final pecah = val.split('-');
                      final formatIso = '${pecah[2]}-${pecah[1]}-${pecah[0]}';

                      final tglHasilParse = DateTime.tryParse(formatIso);
                      if (tglHasilParse == null) {
                        return 'Tanggal tidak valid';
                      }
                      
                      if (tglHasilParse.day != int.parse(pecah[0]) || 
                          tglHasilParse.month != int.parse(pecah[1])) {
                        return 'Tanggal tidak valid';
                      }
                      
                      if (tglHasilParse.isAfter(DateTime.now())) {
                        return 'Tanggal tidak boleh di masa depan';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_key4.currentState!.validate()) {
                        final partIsi = _inputTanggal.text.split('-');
                        setState(() {
                          _hasilFormatIso = '${partIsi[2]}-${partIsi[1]}-${partIsi[0]}';
                        });
                      } else {
                        setState(() {
                          _hasilFormatIso = '';
                        });
                      }
                    },
                    child: const Text('Proses'),
                  ),
                  if (_hasilFormatIso.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Hasil Format ISO: $_hasilFormatIso',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            ),
            const Divider(height: 40),

            // Soal 5
            const Text(
              'Soal 5: Validasi Alamat Lengkap',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _key5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _inputJalan,
                    decoration: const InputDecoration(
                      labelText: 'Alamat Jalan',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Alamat jalan wajib diisi';
                      }
                      if (value.length < 10 || !RegExp(r'^(Jl\.|Jalan)', caseSensitive: false).hasMatch(value)) {
                        return "Alamat harus diawali dengan 'Jl.' atau 'Jalan'";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _inputKodePos,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Kode Pos',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kode Pos harus 5 digit angka';
                      }
                      if (!RegExp(r"^\d{5}$").hasMatch(value)) {
                        return 'Kode Pos harus 5 digit angka';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _inputKota,
                    decoration: const InputDecoration(
                      labelText: 'Kota',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kota wajib diisi';
                      }
                      if (value.length < 3 || !RegExp(r"^[a-zA-Z\s]+$").hasMatch(value)) {
                        return 'Kota hanya boleh huruf dan spasi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  if (_errorAlamatGlobal != null)
                    Text(
                      _errorAlamatGlobal!,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _errorAlamatGlobal = null;
                      });

                      if (_key5.currentState!.validate()) {
                        final jalan = _inputJalan.text.trim();
                        final pos = _inputKodePos.text.trim();
                        final kota = _inputKota.text.trim();

                        final gabunganAlamat = '$jalan $pos $kota';

                        if (gabunganAlamat.length >= 200) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Alamat terlalu panjang, ringkas!'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                          setState(() {
                            _errorAlamatGlobal = 'Alamat terlalu panjang, ringkas!';
                          });
                        } else {
                          final Map<String, dynamic> dataJson = {
                            'jalan': jalan,
                            'pos': pos,
                            'kota': kota,
                          };
                          print(jsonEncode(dataJson));

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Alamat Valid! JSON dicetak ke konsol.'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      }
                    },
                    child: const Text('Kirim'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}