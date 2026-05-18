import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../controllers/auth_controller.dart';

class SpellsView extends StatelessWidget {
  final SpellController spellCtrl = Get.put(SpellController());
  final AuthController authCtrl = Get.put(AuthController());

  SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery', style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFBEFFF),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black54), 
            onPressed: () => authCtrl.logout()
          ),
        ],
      ),
      body: Obx(() {
        if (spellCtrl.isLoading.value) return const Center(child: CircularProgressIndicator());
        
        return ListView.builder(
          itemCount: spellCtrl.spellList.length,
          itemBuilder: (context, index) {
            var spell = spellCtrl.spellList[index];
            String spellName = spell['spell'] ?? '';

            // Dibungkus Obx dalam list agar perubahan state map langsung merubah ikon instan
            return Obx(() {
              bool fav = spellCtrl.isFavorite(spellName);
              
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: ListTile(
                  leading: const Icon(Icons.book, color: Colors.black54),
                  title: Text(spellName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text(spell['use'] ?? '', style: const TextStyle(fontSize: 12)),
                  trailing: IconButton(
                    icon: Icon(
                      fav ? Icons.favorite : Icons.favorite_border, 
                      color: fav ? Colors.red : Colors.black38
                    ),
                    onPressed: () => spellCtrl.toggleFavorite(spell),
                  ),
                ),
              );
            });
          },
        );
      }),
      
      floatingActionButton: FloatingActionButton(
        mini: true, 
        backgroundColor: const Color(0xFFE8D3F5),
        elevation: 2,
        child: const Icon(Icons.favorite, color: Colors.red),
        onPressed: () => Get.toNamed('/favorites'),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: 1,
          selectedItemColor: Colors.purple,
          unselectedItemColor: Colors.black38,
          backgroundColor: Colors.white,
          elevation: 0,
          onTap: (index) {
            if (index == 0) Get.offAllNamed('/characters');
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Characters'),
            BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Spells'),
          ],
        ),
      ),
    );
  }
}