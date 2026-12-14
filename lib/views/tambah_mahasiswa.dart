import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mahasiswa_controller.dart';
import '../models/mahasiswa.dart';

class TambahMahasiswaView extends StatelessWidget {
  TambahMahasiswaView({super.key});

  final MahasiswaController controller = Get.find();

  final npmController = TextEditingController();
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final telpController = TextEditingController();
  final alamatController = TextEditingController();
  final tempatLahirController = TextEditingController();
  final tanggalLahirController = TextEditingController();
  final sexController = TextEditingController();

  Widget input(TextEditingController c, String label) {
    return TextField(
      controller: c,
      decoration: InputDecoration(labelText: label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Mahasiswa')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            input(npmController, 'NPM'),
            input(namaController, 'Nama'),
            input(emailController, 'Email'),
            input(telpController, 'Telepon'),
            input(alamatController, 'Alamat'),
            input(tempatLahirController, 'Tempat Lahir'),
            input(tanggalLahirController, 'Tanggal Lahir (YYYY-MM-DD)'),
            input(sexController, 'Jenis Kelamin (L/P)'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final mahasiswa = Mahasiswa(
                  npm: npmController.text,
                  nama: namaController.text,
                  email: emailController.text,
                  telp: telpController.text,
                  alamat: alamatController.text,
                  tempatLahir: tempatLahirController.text,
                  tanggalLahir: tanggalLahirController.text,
                  sex: sexController.text.trim().toUpperCase(),
                );
                try {
                  await controller.simpanMahasiswa(mahasiswa);
                  Get.back();
                } catch (e) {
                  Get.snackbar('Gagal', '$e');
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}