import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../home/home_screen.dart';
import '../../widgets/primary_button.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
                children: [
                const SizedBox(height: 40),
                Text(
                  'NewsOra',
                  style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                  color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Welcome Back',
                  style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  'Login to your account',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: pass,
                  obscureText: true,
                  decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 30),
                loading
                  ? const CircularProgressIndicator()
                  : PrimaryButton(
                    text: 'Login',
                    onTap: () async {
                      setState(() => loading = true);
                      try {
                      await context.read<AuthProvider>().login(email.text, pass.text);
                      Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                      } catch (e) {
                      ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(e.toString())));
                      } finally {
                      setState(() => loading = false);
                      }
                    },
                    ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                    Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                    },
                    child: Text(
                      'Register',
                      style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                      ),
                    ),
                  )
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
