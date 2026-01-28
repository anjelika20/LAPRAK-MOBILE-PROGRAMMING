import 'package:flutter/material.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    final data = ModalRoute.of(context)?.settings.arguments;

    if (data != null) {
      controller.text = data as String;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Form Catatan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              onSubmitted: (value) {
                Navigator.pop(context, value);
              },
              decoration: const InputDecoration(
                labelText: 'Isi catatan',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, controller.text);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
