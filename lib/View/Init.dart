import 'package:eventease/View/dashboard_screen.dart';
import 'package:eventease/View/login_screen.dart';
import 'package:eventease/Controller/storage.dart';
import 'package:flutter/material.dart';


class InitScreen extends StatefulWidget {
  const InitScreen({super.key});

  @override
  State<InitScreen> createState() => _InitScreenState();
}

class _InitScreenState extends State<InitScreen> {
  bool _isLoading = true;
  String? _token;

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    _token = await StorageService.getToken();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // If token exists, go to Dashboard; else Login
    return _token != null
        ? DashboardScreen(token: _token!)
        : const LoginScreen();
  }
}
