import 'package:flutter/material.dart';
import 'package:task_manager_app/features/auth/services/auth_service.dart';
import 'package:task_manager_app/features/auth/screens/login_screen.dart';
import 'package:task_manager_app/features/dashboard/dashboard_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool isLoading = true;
  bool isAuthenticated = false;
@override 
void initState() {
   super.initState();
   checkSession();
}

Future<void> checkSession() async { 
final user = await AuthService.getCurrentUser();

if (!mounted) return;

setState(() {
  isAuthenticated = user != null;
  isLoading = false;
});
}

  @override
 
  Widget build(BuildContext context){
    if (isLoading){
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
   if (isAuthenticated) {
    return const DashboardScreen();
   }
  return const LoginScreen();
  }
}