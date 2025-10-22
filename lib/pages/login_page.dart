import 'package:flutter/material.dart';
import '../auth.dart';
import 'registration_page.dart';
import 'utama_page.dart';

class HalamanLogin extends StatefulWidget {
  const HalamanLogin({super.key});
  @override
  State<HalamanLogin> createState() => _HalamanLoginState();
}

class _HalamanLoginState extends State<HalamanLogin> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController emailCtrl;
  late final TextEditingController passCtrl;
  late final FocusNode emailFocus;
  late final FocusNode passFocus;
  bool obscurePass = true;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    emailCtrl = TextEditingController();
    passCtrl = TextEditingController();
    emailFocus = FocusNode();
    passFocus = FocusNode();
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    super.dispose();
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return "Email wajib diisi";
    final emailReg = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailReg.hasMatch(v.trim())) return "Format email tidak valid";
    return null;
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return "Password wajib diisi";
    if (v.length < 6) return "Password minimal 6 karakter";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Login"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFeceff1), Color(0xFFcfd8dc)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Row(
                            children: const [
                              Icon(
                                Icons.lock_open,
                                color: Colors.blueGrey,
                                size: 28,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Masuk",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 60,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  margin: const EdgeInsets.only(bottom: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: TextFormField(
                                    controller: emailCtrl,
                                    focusNode: emailFocus,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Email",
                                      icon: Icon(Icons.email),
                                    ),
                                    validator: _validateEmail,
                                    textInputAction: TextInputAction.next,
                                    onFieldSubmitted: (_) => FocusScope.of(
                                      context,
                                    ).requestFocus(passFocus),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  margin: const EdgeInsets.only(bottom: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: TextFormField(
                                    controller: passCtrl,
                                    focusNode: passFocus,
                                    obscureText: obscurePass,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Password",
                                      icon: const Icon(Icons.lock),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          obscurePass
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                        ),
                                        onPressed: () => setState(
                                          () => obscurePass = !obscurePass,
                                        ),
                                        tooltip: "Tampil/Sembunyikan Password",
                                      ),
                                    ),
                                    validator: _validatePassword,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : () async {
                                          if (!(_formKey.currentState
                                                  ?.validate() ??
                                              false)) {
                                            return;
                                          }
                                          if (!SimpleAuth.hasAccount()) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  "Belum ada akun. Silakan registrasi terlebih dahulu",
                                                ),
                                              ),
                                            );
                                            return;
                                          }
                                          setState(() => isLoading = true);
                                          await Future.delayed(
                                            const Duration(milliseconds: 800),
                                          );
                                          if (!mounted) return;
                                          setState(() => isLoading = false);
                                          final ok = SimpleAuth.verify(
                                            emailCtrl.text,
                                            passCtrl.text,
                                          );
                                          if (!mounted) return;
                                          if (ok) {
                                            Navigator.push(
                                              this.context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const HalamanUtama(),
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(
                                              this.context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  "Email atau password salah",
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                  child: isLoading
                                      ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Text(
                                          "Login",
                                          style: TextStyle(fontSize: 16),
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HalamanRegistrasi(),
                        ),
                      );
                    },
                    child: const Text("Belum punya akun? Registrasi"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
