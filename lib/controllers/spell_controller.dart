import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../main.dart';

class SpellController extends GetxController {
  var isLoading = true.obs;
  var spellList = [].obs;
  
  var favoriteSpellsMap = <String, dynamic>{}.obs;
  final Box _box = Hive.box('favorite_spells');

  @override
  void onInit() {
    fetchSpells();
    loadFavoritesFromHive();
    super.onInit();
  }

  void fetchSpells() async {
    try {
      isLoading(true);
      var response = await http.get(Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'));
      if (response.statusCode == 200) {
        spellList.value = jsonDecode(response.body);
      }
    } finally {
      isLoading(false);
    }
  }

  void loadFavoritesFromHive() {
    favoriteSpellsMap.clear();
    for (var key in _box.keys) {
      favoriteSpellsMap[key.toString()] = _box.get(key);
    }
  }

  bool isFavorite(String spellName) {
    return favoriteSpellsMap.containsKey(spellName);
  }

  void toggleFavorite(Map spell) {
    String name = spell['spell'] ?? '';

    if (favoriteSpellsMap.containsKey(name)) {
      _box.delete(name);
      favoriteSpellsMap.remove(name);
      
      Get.closeCurrentSnackbar();
      Get.snackbar(
        'Remove!', 
        '$name removed from fav list!', 
        backgroundColor: Colors.redAccent, 
        colorText: Colors.white, 
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    } else {
      _box.put(name, spell);
      favoriteSpellsMap[name] = spell;
      
      Get.closeCurrentSnackbar();
      Get.snackbar(
        'Add!', 
        '$name successfully added to fav list!', 
        backgroundColor: Colors.green, 
        colorText: Colors.white, 
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    }
    favoriteSpellsMap.refresh();
  }

  // FUNGSI UTAMA EKSEKUSI POP-UP NOTIFIKASI
  void removeFavoriteWithNotification(String spellName) async {
    try {
      // 1. Eksekusi hapus di database dan GetX map secara aman
      await _box.delete(spellName);
      favoriteSpellsMap.remove(spellName);
      favoriteSpellsMap.refresh();

      // 2. Setup detail notifikasi spesifik berprioritas tinggi
      const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        'harry_potter_final_channel', 
        'Spells Delete Channel',
        channelDescription: 'Channel resmi untuk pop up hapus list favorit',
        importance: Importance.max,   
        priority: Priority.high,       
        playSound: true,
        enableVibration: true,
      );
      
      const NotificationDetails generalDetails = NotificationDetails(android: androidDetails);
      
      
      await localNotificationsPlugin.show(
        DateTime.now().millisecond, // ID Unik dinamis agar sistem bersedia me-refresh banner baru
        'Delete notification', 
        'You deleted $spellName from your fav list!', 
        generalDetails,
      );
    } catch (e) {
      print("Gagal menampilkan pop up notifikasi sistem: $e");
    }
  }
}