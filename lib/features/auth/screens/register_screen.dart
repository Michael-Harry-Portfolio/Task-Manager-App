import 'package:flutter/material.dart';
import 'package:task_manager_app/features/auth/services/auth_service.dart';
import 'package:task_manager_app/features/dashboard/dashboard_screen.dart';
import 'package:task_manager_app/features/auth/screens/login_screen.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override 
  State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {

final nameController = TextEditingController();
final emailController = TextEditingController();
final passwordController = TextEditingController();
final confirmPasswordController = TextEditingController();

bool isLoading = false;
bool obscurePassword = true;
bool obscureConfirmPassword = true;

Future<void> handleRegister() async {
  if (passwordController.text != confirmPasswordController.text){
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Passwords do not match')),
    );
    return;
  }
  setState(() {
     isLoading = true;
  });

  try {
  final user = await AuthService.register( 
      email: emailController.text.trim(),
      password: passwordController.text,
      displayName: nameController.text.trim(),
  );

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Welcome, ${user.displayName}!')),
);

Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) => const DashboardScreen(),
  ),
);
  } catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error.toString())),
    );
  } finally {
    if (mounted){
      setState(() {
        isLoading = false;
      });
    }
  }
}
 @override 
 void dispose() {
  nameController.dispose();
  emailController.dispose();
  passwordController.dispose();
  confirmPasswordController.dispose();

  super.dispose();
 }
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
          const SizedBox(height: 40),

          const Text(
            'Create Account',
            textAlign: TextAlign.center,
            style:  TextStyle(
              fontSize: 28,
              fontWeight:  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),
          const Text(
          'Get started by creating your account',
          textAlign:  TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
         ),
         const SizedBox(height: 32),
         
         const Text(
         'Full Name',
         style: TextStyle(
          fontSize: 14,
          fontWeight:  FontWeight.w600,
         ),
         ),
         const SizedBox(height: 8),

         TextField(
          controller: nameController,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            hintText: 'Enter your full name',
            prefixIcon: const Icon(Icons.person_outline),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
         ),
         const SizedBox(height: 20),

         const Text(
          'Email Address',
           style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
           ),
         ),

         const SizedBox(height: 8),

         TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'Enter your email',
            prefixIcon: const Icon(Icons.email_outlined),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
         ),
         
         const SizedBox(height: 20),

         const Text(
          'Password',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
         ),

         const SizedBox(height: 8),

         TextField(
          controller:passwordController,
          obscureText: obscurePassword,
          decoration: InputDecoration(
              hintText:'Create a password',
              prefixIcon: const Icon(Icons.lock_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
                ),
                onPressed: (){
                setState(() {

                  obscurePassword = !obscurePassword;
                });
                },
            ),
          ),
         ),
      const SizedBox(height: 20),

const Text(
  'Confirm Password',
  style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  ),
),

const SizedBox(height: 8),

TextField(
  controller: confirmPasswordController,
  obscureText: obscureConfirmPassword,
  decoration: InputDecoration(
    hintText: 'Confirm your password',
    prefixIcon: const Icon(Icons.lock_outline),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    suffixIcon: IconButton(
      icon: Icon(
        obscureConfirmPassword
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
      ),
      onPressed: () {
        setState(() {
          obscureConfirmPassword = !obscureConfirmPassword;
        });
      },
    ),
  ),
),

const SizedBox(height: 32),

ElevatedButton(
  onPressed: isLoading ? null : handleRegister, // disables button while registration is processing, prevents duplicate submissions , handle register calls backend logic
    style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  child: isLoading
      ? const CircularProgressIndicator(color: Colors.white) // loading indicator for api request
      : const Text(
          'Create Account',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        ),
const SizedBox(height: 24),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text("Already have an account? "),
    TextButton(
      onPressed: () {
        Navigator.pushReplacement( // replaces registration screen with login screen so user doesn't have to back out
          context,
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
        );
      },
      child: const Text('Log in'),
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