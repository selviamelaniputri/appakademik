import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../controllers/matakuliah_controller.dart';
import '../models/mata_kuliah.dart';
import 'mahasiswa_view01.dart';

class MatakuliahView extends StatefulWidget {
  const MatakuliahView({super.key});

  @override
  State<MatakuliahView> createState() => _MatakuliahViewState();
}

class _MatakuliahViewState extends State<MatakuliahView> {
  late Future<List<MataKuliah>> futureMataKuliah;

  @override
  void initState() {
    super.initState();
    futureMataKuliah = ApiService().fetchMataKuliah();
  }

  void _refresh() {
    setState(() {
      futureMataKuliah = ApiService().fetchMataKuliah();
    });
  }

  Future<void> generatePdf(List<MataKuliah> mataKuliahs) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Text('Laporan Mata Kuliah',
              style: const pw.TextStyle(fontSize: 24)),
          pw.SizedBox(height: 20),
          pw.TableHelper.fromTextArray(
            headers: ['Kode', 'Mata Kuliah', 'SKS', 'Semester'],
            data: mataKuliahs
                .map((mk) =>
                    [mk.kode, mk.matakuliah, '${mk.sks}', '${mk.semester}'])
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  void _showForm({MataKuliah? mk}) {
    final kode = TextEditingController(text: mk?.kode);
    final nama = TextEditingController(text: mk?.matakuliah);
    final sks = TextEditingController(text: mk?.sks.toString());
    final semester = TextEditingController(text: mk?.semester.toString());

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(mk == null ? 'Tambah Mata Kuliah' : 'Ubah Mata Kuliah'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: kode,
                decoration: const InputDecoration(labelText: 'Kode'),
              ),
              TextField(
                controller: nama,
                decoration:
                    const InputDecoration(labelText: 'Nama Mata Kuliah'),
              ),
              TextField(
                controller: sks,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'SKS'),
              ),
              TextField(
                controller: semester,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Semester'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              final data = MataKuliah(
                id: mk?.id ?? 0,
                kode: kode.text,
                matakuliah: nama.text,
                sks: int.tryParse(sks.text) ?? 0,
                semester: int.tryParse(semester.text) ?? 0,
              );
              if (mk == null) {
                await ApiService().createMataKuliah(data);
              } else {
                await ApiService().updateMataKuliah(mk.id, data);
              }
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
              _refresh();
            },
            child: Text(mk == null ? 'Tambah' : 'Ubah'),
          ),
        ],
      ),
    );
  }

  Future<void> _delete(int id) async {
    await ApiService().deleteMataKuliah(id);
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mata Kuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.people),
            onPressed: () => Get.to(() => MahasiswaView()),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showForm(),
          ),
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              final data = await futureMataKuliah;
              await generatePdf(data);
            },
          ),
        ],
      ),
      body: FutureBuilder<List<MataKuliah>>(
        future: futureMataKuliah,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final list = snapshot.data ?? [];
          if (list.isEmpty) {
            return const Center(child: Text('Mata Kuliah Kosong'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final mk = list[index];
              return ListTile(
                title: Text(mk.matakuliah),
                subtitle: Text('Kode: ${mk.kode}, SKS: ${mk.sks}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showForm(mk: mk),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _delete(mk.id),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}