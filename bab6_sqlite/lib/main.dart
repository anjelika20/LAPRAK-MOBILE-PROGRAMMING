import 'package:flutter/material.dart';
import 'database/database_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Mahasiswa',
      home: const MahasiswaPage(),
    );
  }
}

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();

  void _refresh() {
    setState(() {});
  }

  void _showForm({int? id, String? nama, String? nim}) {
    if (nama != null) _namaController.text = nama;
    if (nim != null) _nimController.text = nim;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(id == null ? 'Tambah Mahasiswa' : 'Edit Mahasiswa'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: _nimController,
              decoration: const InputDecoration(labelText: 'NIM'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _namaController.clear();
              _nimController.clear();
              Navigator.pop(context);
            },
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (id == null) {
                await DatabaseHelper.instance.insertMahasiswa(
                  _namaController.text,
                  _nimController.text,
                );
              } else {
                await DatabaseHelper.instance.updateMahasiswa(
                  id,
                  _namaController.text,
                  _nimController.text,
                );
              }

              _namaController.clear();
              _nimController.clear();
              Navigator.pop(context);
              _refresh();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Mahasiswa')),
      body: FutureBuilder(
        future: DatabaseHelper.instance.getMahasiswa(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data as List<Map<String, dynamic>>;

          if (data.isEmpty) {
            return const Center(child: Text('Data masih kosong'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(data[index]['nama']),
                  subtitle: Text(data[index]['nim']),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          _showForm(
                            id: data[index]['id'],
                            nama: data[index]['nama'],
                            nim: data[index]['nim'],
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await DatabaseHelper.instance
                              .deleteMahasiswa(data[index]['id']);
                          _refresh();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
