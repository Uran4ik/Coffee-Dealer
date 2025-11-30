import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'screens/home_page.dart';
import 'screens/favorites_page.dart';
import 'screens/card_page.dart';
import 'screens/cart_page.dart';
import 'screens/profile_page.dart';
import 'widgets/bottom_nav.dart';

void main() {
  runApp(const CoffeeDealer());
}

class CoffeeDealer extends StatefulWidget {
  const CoffeeDealer({super.key});

  @override
  State<CoffeeDealer> createState() => _CoffeeDealerState();
}

class _CoffeeDealerState extends State<CoffeeDealer> {
  bool isLoggedIn = false; // флаг, чтобы понять, вошёл пользователь или нет
  int currentPage = 0;

  final pages = const [
    HomePage(),
    FavoritesPage(),
    CardPage(),
    CartPage(),
    ProfilePage()
  ];

  void login() {
    setState(() {
      isLoggedIn = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn
          ? Scaffold(
              body: pages[currentPage],
              bottomNavigationBar: BottomNav(
                currentIndex: currentPage,
                onTap: (index) => setState(() => currentPage = index),
              ),
            )
          : LoginPageWrapper(onLogin: login),
    );
  }
}

// Обёртка для страниц входа/регистрации
class LoginPageWrapper extends StatefulWidget {
  final VoidCallback onLogin;
  const LoginPageWrapper({super.key, required this.onLogin});

  @override
  State<LoginPageWrapper> createState() => _LoginPageWrapperState();
}

class _LoginPageWrapperState extends State<LoginPageWrapper> {
  bool showLogin = true; // true — показываем LoginPage, false — RegisterPage

  void togglePage() {
    setState(() {
      showLogin = !showLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return showLogin
        ? LoginPage(
            onRegisterTap: togglePage,
            onLoginSuccess: widget.onLogin,
          )
        : RegisterPage(
            onLoginTap: togglePage,
            onRegisterSuccess: widget.onLogin,
          );
  }
}
