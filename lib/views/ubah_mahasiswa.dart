import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mahasiswa_controller.dart';
import '../models/mahasiswa.dart';

class EditMahasiswaView extends StatefulWidget {
  final Mahasiswa mahasiswa;
  const EditMahasiswaView({super.key, required this.mahasiswa});

  @override
  State<EditMahasiswaView> createState() => _EditMahasiswaViewState();
}

class _EditMahasiswaViewState extends State<EditMahasiswaView> {
  final MahasiswaController controller = Get.find();

  final npmController = TextEditingController();
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final telpController = TextEditingController();
  final alamatController = TextEditingController();
  final tempatLahirController = TextEditingController();
  final tanggalLahirController = TextEditingController();
  final sexController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final m = widget.mahasiswa;
    npmController.text = m.npm;
    namaController.text = m.nama;
    emailController.text = m.email;
    telpController.text = m.telp;
    alamatController.text = m.alamat;
    tempatLahirController.text = m.tempatLahir;
    tanggalLahirController.text = m.tanggalLahir;
    sexController.text = m.sex;
  }

  Widget input(TextEditingController c, String label) {
    return TextField(
      controller: c,
      decoration: InputDecoration(labelText: label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Mahasiswa')),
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
                final data = Mahasiswa(
                  id: widget.mahasiswa.id,
                  npm: npmController.text,
                  nama: namaController.text,
                  email: emailController.text,
                  telp: telpController.text,
                  alamat: alamatController.text,
                  tempatLahir: tempatLahirController.text,
                  tanggalLahir: tanggalLahirController.text,
                  sex: sexController.text.trim().toUpperCase(),
                  photo: widget.mahasiswa.photo,
                );
                try {
                  await controller.ubahMahasiswa(widget.mahasiswa.id!, data);
                  Get.back();
                } catch (e) {
                  Get.snackbar('Gagal', '$e');
                }
              },
              child: const Text('Simpan Perubahan'),
            ),
          ],
        ),
      ),
    );
  }
}