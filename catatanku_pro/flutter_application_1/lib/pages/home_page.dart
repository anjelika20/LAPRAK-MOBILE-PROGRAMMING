import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> catatan = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: catatan.isEmpty
          ? const Center(child: Text('Belum ada catatan'))
          : ListView.builder(
              itemCount: catatan.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(catatan[index]),
                  onTap: () async {
                    // EDIT
                    final hasil = await Navigator.pushNamed(
                      context,
                      '/form',
                      arguments: catatan[index],
                    );
                    if (hasil != null) {
                      setState(() {
                        catatan[index] = hasil as String;
                      });
                    }
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        catatan.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // TAMBAH
          final hasil = await Navigator.pushNamed(context, '/form');
          if (hasil != null) {
            setState(() {
              catatan.add(hasil as String);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
