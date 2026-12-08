import 'package:flutter/material.dart';
import '../main.dart';

// NOTE: the lab guide only printed "key parts" of this screen's code,
// not the full file. The structure, field order, and extra elements
// (the "Use a Sign-In Code" button, "Forgot password?" link, and the
// bot-check footer line) below are reconstructed from the lab guide's
// own screenshot of this screen, not from a fully dictated source —
// double check against your zip/lecturer's file if you have one.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      // Clear splash + login so 'back' on Browse exits the app.
      Navigator.pushNamedAndRemoveUntil(context, '/browse', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NOVAFLIX',
                  style: TextStyle(
                    color: NovaFlixApp.novaRed,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Sign In',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 24),

                // ── EMAIL / PHONE FIELD ──
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: Colors.white),
                  decoration:
                      const InputDecoration(hintText: 'Email or phone number'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Please enter a valid email';
                    }
                    return null; // null == valid
                  },
                ),
                const SizedBox(height: 16),

                // ── PASSWORD FIELD ──
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(hintText: 'Password'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // ── SIGN IN BUTTON ──
                ElevatedButton(
                  onPressed: _signIn,
                  child: const Text('Sign In',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 16),

                const Center(
                  child: Text('OR', style: TextStyle(color: Color(0xFFB3B3B3))),
                ),
                const SizedBox(height: 16),

                // ── ALTERNATE SIGN-IN OPTION (visual only for this lab) ──
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Feature coming soon')),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(color: Color(0xFF808080)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text('Use a Sign-In Code',
                      style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 20),

                // ── FORGOT PASSWORD ──
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reset link sent')),
                    );
                  },
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(color: Color(0xFFB3B3B3)),
                  ),
                ),
                const SizedBox(height: 24),

                // ── LINK TO REGISTRATION ──
                Row(
                  children: [
                    const Text('New to NovaFlix? ',
                        style: TextStyle(color: Color(0xFFB3B3B3))),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/register'),
                      child: const Text(
                        'Sign up now',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  "This page is protected to ensure you're not a bot.",
                  style: TextStyle(color: Color(0xFF737373), fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}