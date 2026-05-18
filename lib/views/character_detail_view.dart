import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CharacterDetailView extends StatelessWidget {
  const CharacterDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map character = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(character['fullName'] ?? 'Detail', style: const TextStyle(fontSize: 16, color: Colors.black87)),
        backgroundColor: const Color(0xFFFBEFFF),
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  character['image'] ?? '', 
                  height: 300, fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => const Icon(Icons.person, size: 150),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: character.entries.map((entry) {
                    if (entry.key == 'image' || entry.key == 'index') return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      key: ValueKey(entry.key),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${entry.key.toUpperCase()}: ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.indigo)),
                          Expanded(child: Text('${entry.value}', style: const TextStyle(fontSize: 13))),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}