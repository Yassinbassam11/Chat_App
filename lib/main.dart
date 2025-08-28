// import 'package:chatapp/screens/signin_screen.dart';

import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/screens/globalChat_screen.dart';
import 'package:chat_app/screens/forget_password_screen.dart';
import 'package:chat_app/screens/private_chat_screen.dart';
import 'package:chat_app/screens/signin_screen.dart';
import 'package:chat_app/screens/signup_screen.dart';
import 'package:chat_app/screens/usersList_screen.dart';
import 'package:chat_app/screens/verify_screen.dart';
import 'package:chat_app/view_model/view_model.dart';
import 'package:chat_app/view_model/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

late ViewModel viewModel;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  viewModel = ViewModel();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      builder: (context, _) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF6C63FF),
          secondary: const Color(0xFF00BFA6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(Color(0xFF6C63FF)),
            foregroundColor: MaterialStatePropertyAll(Colors.white),
            shape: MaterialStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            ),
            textStyle: MaterialStatePropertyAll(
              TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
              ),
            ),
            padding: MaterialStatePropertyAll(
              EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 20,
          ),
          hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Color(0xFF22223B)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF4A4E69)),
          labelLarge: TextStyle(
            fontSize: 16,
            color: Color(0xFF6C63FF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark)
            .copyWith(
              primary: const Color(0xFF6C63FF),
              secondary: const Color(0xFF00BFA6),
            ),
        scaffoldBackgroundColor: const Color(0xFF181A20),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF23243A),
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(Color(0xFF6C63FF)),
            foregroundColor: MaterialStatePropertyAll(Colors.white),
            shape: MaterialStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            ),
            textStyle: MaterialStatePropertyAll(
              TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
              ),
            ),
            padding: MaterialStatePropertyAll(
              EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF23243A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 20,
          ),
          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFFB0B3C7)),
          labelLarge: TextStyle(
            fontSize: 16,
            color: Color(0xFF00BFA6),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      themeMode: themeProvider.themeMode,
      initialRoute: FirebaseAuth.instance.currentUser?.uid != null
          ? '/chat'
          : '/signin',
      routes: {
        '/signin': (context) => SigninScreen(),
        '/signup': (context) => SignupScreen(),
        '/chat': (context) => GlobalChatScreen(),
        '/verify': (context) => VerifyScreen(),
        '/forgot_password': (context) => ForgotPasswordScreen(),
        '/users': (context) => UsersListScreen(),
        //'/private_chat': (context) => PrivateChatScreen(),
      },
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/private_chat':
            final arguments = settings.arguments as Map<String, dynamic>;
            final chatId = arguments['chatId'] as String?;
            final userModel = arguments['userModel'] as UserModel?;
            return MaterialPageRoute(
              builder: (context) =>
                  PrivateChatScreen(chatId: chatId, userModel: userModel),
            );
          default:
            return null;
        }
      },
    );
  }
}
