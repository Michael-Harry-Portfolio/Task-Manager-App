import 'package:flutter/material.dart';
import 'package:task_manager_app/features/auth/services/auth_service.dart';
import 'package:task_manager_app/features/dashboard/dashboard_screen.dart';
import 'package:task_manager_app/features/auth/screens/register_screen.dart';
// State

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override 
  State<LoginScreen> createState() => _LoginScreenState();

}

class _LoginScreenState extends  State<LoginScreen>{

// Controllers and variables 
final emailController = TextEditingController();
final passwordController = TextEditingController();

bool isLoading = false;
bool obscurePassword = true;

// Login Method
Future<void> handleLogin() async {
  setState(() {
    isLoading = true;
  });

try {
  final user = await AuthService.login(
    email: emailController.text.trim(),
    password: passwordController.text,
  );

 if (!mounted) return;

 ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Welcome back, ${user.displayName}!'),
  ),
 );

   Navigator.pushReplacement(
    context,
    MaterialPageRoute(
       builder: (context) => const DashboardScreen(),
    ),
   );
} catch (error) {
  if(!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(error.toString())),
);

} finally {
  if (mounted) {
    setState(() {
      isLoading = false;
    });
  }

}
}
// Dispose controllers

@override 

void dispose() {
  emailController.dispose();
  passwordController.dispose();
  super.dispose();
}


@override 
Widget build(BuildContext context){
  return Scaffold( body: SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(24.0),
      child: SingleChildScrollView(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height:60),

          const Text(
            'Welcome Back',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

         const SizedBox(height: 8),

         const Text(
            'Log in to continue managing your tasks.',
                style: TextStyle(fontSize: 16),
         ),
         const SizedBox(height: 32),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration (
                labelText: 'Email',
                hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(),                                        
              ),
            ),
         const SizedBox(height: 16),
         TextField(
          controller: passwordController,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            labelText: 'Password',
            hintText: 'Enter your password',
            prefixIcon: const Icon(Icons.lock_outline),
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
               onPressed: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                }); 
              },
            ),
          ),
         ),
         
      const SizedBox(height: 24),
      ElevatedButton(
        onPressed: isLoading ? null : handleLogin, 
           child: isLoading
        ? const CircularProgressIndicator()
        : const Text('Log In'),
      ),
     const SizedBox(height: 24),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text("Don't have an account? "),
    TextButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const RegisterScreen(),
          ),
        );
      },
      child: const Text('Sign up'),
    ),
  ],
),

      ],
      ),
      ),
    ),
  ),
  );
}
}