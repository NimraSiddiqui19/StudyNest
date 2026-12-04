import 'package:flutter/material.dart';
import 'package:study_session_planner/screens/home.dart';
import 'package:study_session_planner/utils/app_assets.dart';
import 'package:study_session_planner/utils/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool hidePassword = true; // hide/show password
  bool isLoading = false; // show "Signing in..."

  void login() async {
    setState(() => isLoading = true);

    // fake wait of 2 seconds (replace with your real login later)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  // same style for both text fields
  InputDecoration fieldStyle(String hint, [Widget? icon]) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: icon,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // purple background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.loginGradientStart, AppColors.loginGradientEnd],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white24,
                  child: Icon(AppAssets.logo, color: Colors.white, size: 32),
                ),
                const SizedBox(height: 16),
                const Text(
                  'StudyNest',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Welcome back! Plan your study sessions and stay on track.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),

                // email
                TextField(decoration: fieldStyle('Email')),
                const SizedBox(height: 14),

                // password with eye icon
                TextField(
                  obscureText: hidePassword,
                  decoration: fieldStyle(
                    'Password',
                    IconButton(
                      icon: Icon(hidePassword
                          ? AppAssets.visibility
                          : AppAssets.visibilityOff),
                      onPressed: () =>
                          setState(() => hidePassword = !hidePassword),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot password?',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),

                // login button (shows spinner when loading)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.loginButton,
                      disabledBackgroundColor: AppColors.loginButtonDisabled,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    child: isLoading
                        ? const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator( //spiner
                                    strokeWidth: 2, color: Colors.black87),
                              ),
                              SizedBox(width: 12),
                              Text('Signing in...',
                                  style: TextStyle(color: Colors.black87)),
                            ],
                          )
                        : const Text('Login',
                            style: TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 20),

                const Text('New here? Sign up',
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}