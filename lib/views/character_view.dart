import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/character_controller.dart';
import '../controllers/auth_controller.dart';

class CharacterView extends StatelessWidget {
  final CharacterController charCtrl = Get.put(CharacterController());
  final AuthController authCtrl = Get.put(AuthController());

  CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Characters', style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFBEFFF),
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.logout, color: Colors.black54), onPressed: () => authCtrl.logout()),
        ],
      ),
      body: Obx(() {
        if (charCtrl.isLoading.value) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: charCtrl.characterList.length,
          itemBuilder: (context, index) {
            var character = charCtrl.characterList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    character['image'] ?? '', 
                    width: 40, height: 40, fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const Icon(Icons.person, size: 40),
                  ),
                ),
                title: Text(character['fullName'] ?? '', style: const TextStyle(color: Colors.purple, fontSize: 14, fontWeight: FontWeight.w500)),
                subtitle: Text(character['hogwartsHouse'] ?? 'Unknown', style: const TextStyle(fontSize: 12)),
                onTap: () => Get.toNamed('/character-detail', arguments: character),
              ),
            );
          },
        );
      }),
    
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // Berada di tab Characters
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.black38,
        backgroundColor: Colors.white,
        onTap: (index) {
          if (index == 1) Get.offAllNamed('/spells');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Characters'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Spells'),
        ],
      ),
    );
  }
}