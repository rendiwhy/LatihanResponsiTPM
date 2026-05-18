import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';

class FavoriteSpellsView extends StatelessWidget {
  // Menggunakan Get.find untuk menyambungkan ke instansi controller global yang ada di main.dart
  final SpellController spellCtrl = Get.find<SpellController>();

  FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite Spell', 
          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.bold)
        ),
        backgroundColor: const Color(0xFFFBEFFF),
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
      ),
      body: Obx(() {
        // Melacak keys dan values dari map reaktif secara real-time
        var favoriteKeys = spellCtrl.favoriteSpellsMap.keys.toList();
        var favoriteItems = spellCtrl.favoriteSpellsMap.values.toList();

        if (favoriteItems.isEmpty) {
          return const Center(
            child: Text('Belum ada spell favorit.', style: TextStyle(color: Colors.black54)),
          );
        }

        return ListView.builder(
          itemCount: favoriteItems.length,
          itemBuilder: (context, index) {
            var spell = favoriteItems[index];
            
            // Validasi string nama spell agar aman dari data kosong
            String spellName = '';
            if (spell is Map && spell['spell'] != null) {
              spellName = spell['spell'].toString();
            } else {
              spellName = favoriteKeys[index].toString();
            }

            String spellUse = '';
            if (spell is Map && spell['use'] != null) {
              spellUse = spell['use'].toString();
            } else {
              spellUse = 'No description available';
            }

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.black54),
                title: Text(
                  spellName, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
                ),
                subtitle: Text(
                  spellUse, 
                  style: const TextStyle(fontSize: 12)
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  // Aksi penekanan tombol tong sampah
                  onPressed: () {
                    if (spellName.isNotEmpty) {
                      spellCtrl.removeFavoriteWithNotification(spellName);
                    }
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}