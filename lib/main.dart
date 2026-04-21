import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'controllers/auth_services.dart';
import 'views/add_contact_page.dart';
import 'views/home.dart';
import 'views/login_page.dart';
import 'views/sign_up_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Khởi tạo Firebase dựa trên file google-services.json bạn đã chép
  // await Firebase.initializeApp();
  try {
    // Truyền trực tiếp thông số vào đây để bỏ qua lỗi đọc file của Android
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDP_RH_rjafOQnm2VPgXEYF31tWmIitmik",
        appId: "1:778169810676:android:9c91ca8973b25c329768a1",
        messagingSenderId: "778169810676",
        projectId: "lab4-contacts",
      ),
    );
    debugPrint('Firebase initialized');
  } catch (e, s) {
    debugPrint('Firebase init error: $e\n$s');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contacts App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.soraTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange.shade800),
        useMaterial3: true,
      ),
      routes: {
        "/": (context) => const CheckUser(),
        "/home": (context) => const Homepage(),
        "/signup": (context) => const SignUpPage(),
        "/login": (context) => const LoginPage(),
        "/add": (context) => const AddContact(),
      },
    );
  }
}

// class CheckUser extends StatefulWidget {
//   const CheckUser({super.key});

//   @override
//   State<CheckUser> createState() => _CheckUserState();
// }

// class _CheckUserState extends State<CheckUser> {
//   @override
//   void initState() {
//     AuthService().isLoggedIn().then((value) {
//       if (value) {
//         Navigator.pushReplacementNamed(context, "/home");
//       } else {
//         Navigator.pushReplacementNamed(context, "/login");
//       }
//     });
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: CircularProgressIndicator(),
//       ),
//     );
//   }
// }
class CheckUser extends StatefulWidget {
  const CheckUser({super.key});
  @override
  State<CheckUser> createState() => _CheckUserState();
}

class _CheckUserState extends State<CheckUser> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AuthService().isLoggedIn().then((isLogged) {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, isLogged ? "/home" : "/login");
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
