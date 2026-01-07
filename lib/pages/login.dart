import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../routes/app_routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nimCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  bool _loading = false;

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _login() async {
    setState(() => _loading = true);

    try {
      final body = {
        'nim': _nimCtrl.text.trim(),
        'password': _passwordCtrl.text,
      };

      final res = await ApiService.login(body);

      if (res.statusCode == 200) {
        _showSnack('Login berhasil');
        Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
      } else {
        // login gagal
        String msg = 'Login gagal';
        try {
          final json = jsonDecode(res.body);
          if (json['message'] != null) {
            msg = json['message'];
          }
        } catch (_) {}

        _showSnack(msg);
      }
    } catch (e) {
      _showSnack('Terjadi error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Telcopedia',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              TextField(
                controller: _nimCtrl,
                decoration: const InputDecoration(labelText: 'NIM'),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _passwordCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loading ? null : _login,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Login'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
