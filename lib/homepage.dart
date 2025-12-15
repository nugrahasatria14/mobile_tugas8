import 'package:flutter/material.dart';
import 'package:match8/theme_provider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final TextEditingController nameController = TextEditingController(
      text: themeProvider.username ?? "",
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan Tema')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              themeProvider.username == null || themeProvider.username!.isEmpty
                  ? "Tambah nama"
                  : "Selamat siang, ${themeProvider.username!}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Masukkan Nama",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final provider = Provider.of<ThemeProvider>(
                  context,
                  listen: false,
                );
                provider.setUsername(nameController.text.trim());
              },
              child: const Text("Simpan Nama"),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mode Gelap', style: TextStyle(fontSize: 20)),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    final provider = Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    );
                    provider.toggleTheme(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}