import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:irec_sydney_app/screens/contact/contact_page.dart';
import 'package:irec_sydney_app/screens/home/home_page.dart';
import 'package:irec_sydney_app/screens/relay/kebaktian_umum_page.dart';
import 'package:irec_sydney_app/screens/relay/pelita-ministries-page.dart';
import 'package:irec_sydney_app/screens/relay/reformed21_page.dart';
import 'package:irec_sydney_app/screens/relay/relay_others_page.dart';
import 'package:irec_sydney_app/screens/relay/relay_page.dart';
import 'package:irec_sydney_app/screens/sermonlist/sermon_list_page.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/push_notification_svc.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  await initContainer();
  await PushNotificationService().initialize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: const Color(0xff01587a),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
      ),
      darkTheme: ThemeData(
          brightness: Brightness.dark, primaryColor: const Color(0xff01587a), appBarTheme: const AppBarTheme(elevation: 0)),
      home: const Home(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },
      routes: <String, WidgetBuilder>{
        '/sermon-list': (BuildContext context) => const SermonList(),
        '/resources': (BuildContext context) => RelayPage(),
        '/live-sermon': (BuildContext context) => const KebaktianUmum(),
        '/grii-others': (BuildContext context) => RelayOthersPage(),
        '/contact': (BuildContext context) => const ContactPage(),
        '/reformed21': (BuildContext context) => const Reformed21Page(),
        '/pelita': (BuildContext context) => PelitaMinistriesPage(),
      },
    );
  }

  Map<int, Color> themeColor = {
    50: const Color(0xff01587a),
    100: const Color(0xff01587a),
    200: const Color(0xff01587a),
    300: const Color(0xff01587a),
    400: const Color(0xff01587a),
    500: const Color(0xff01587a),
    600: const Color(0xff01587a),
    700: const Color(0xff01587a),
    800: const Color(0xff01587a),
    900: const Color(0xff01587a),
  };
}
