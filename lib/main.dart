import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'controllers/spell_controller.dart';
import 'views/login_view.dart';
import 'views/character_view.dart';
import 'views/character_detail_view.dart';
import 'views/spells_view.dart';
import 'views/favorite_spells_view.dart';

// Definisi instansi notifikasi global
final FlutterLocalNotificationsPlugin localNotificationsPlugin = FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. Inisialisasi Database Hive Lokal
  await Hive.initFlutter();
  await Hive.openBox('favorite_spells');

  // 2. Registrasi Ikon Default Notifikasi Sistem Android
  const AndroidInitializationSettings initializationSettingsAndroid = 
      AndroidInitializationSettings('@mipmap/ic_launcher');
      
  const InitializationSettings initializationSettings = 
      InitializationSettings(android: initializationSettingsAndroid);
      
  await localNotificationsPlugin.initialize(initializationSettings);

  // 3. Chanel OS Android
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'harry_potter_final_channel', // ID Channel
    'Spells Delete Channel',       // Nama Channel
    description: 'Channel resmi untuk pop up hapus list favorit',
    importance: Importance.max,     
    playSound: true,
    enableVibration: true,
  );

  // Perintahkan Android membuat saluran komunikasi notifikasi tersebut
  await localNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  // 4. Minta Izin Runtime Pop-up Android 
  await localNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.requestNotificationsPermission();

  // 5. Daftarkan Controller secara Permanen sejak Startup
  Get.put(SpellController(), permanent: true);

  // 6. Cek Sesi Otentikasi
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      theme: ThemeData(
        primaryColor: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFFBEFFF),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: isLoggedIn ? '/characters' : '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/characters', page: () => CharacterView()),
        GetPage(name: '/character-detail', page: () => CharacterDetailView()),
        GetPage(name: '/spells', page: () => SpellsView()),
        GetPage(name: '/favorites', page: () => FavoriteSpellsView()),
      ],
    );
  }
}