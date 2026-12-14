import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mahasiswa_controller.dart';
import 'tambah_mahasiswa.dart';
import 'ubah_mahasiswa.dart';

class MahasiswaView extends StatelessWidget {
  MahasiswaView({super.key});

  final MahasiswaController controller = Get.put(MahasiswaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Mahasiswa')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.mahasiswaList.isEmpty) {
                return const Center(child: Text('Tidak ada data mahasiswa'));
              }
              return ListView.builder(
                itemCount: controller.mahasiswaList.length,
                itemBuilder: (context, index) {
                  final mahasiswa = controller.mahasiswaList[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: mahasiswa.photo != null
                                ? NetworkImage(mahasiswa.photo!)
                                : null,
                            child: mahasiswa.photo == null
                                ? const Icon(Icons.school)
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mahasiswa.nama,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                Text('NPM: ${mahasiswa.npm}'),
                                Text('Email: ${mahasiswa.email}'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => Get.to(() =>
                                EditMahasiswaView(mahasiswa: mahasiswa)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () =>
                                controller.hapusMahasiswa(mahasiswa.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          ElevatedButton(
            onPressed: () => Get.to(() => TambahMahasiswaView()),
            child: const Text('Tambah Mahasiswa'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}