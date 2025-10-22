import 'package:flutter/material.dart';
import '../auth.dart';
import 'login_page.dart';

class HalamanRegistrasi extends StatefulWidget {
  const HalamanRegistrasi({super.key});

  @override
  State<HalamanRegistrasi> createState() => _HalamanRegistrasiState();
}

class _HalamanRegistrasiState extends State<HalamanRegistrasi> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController nameCtrl;
  late final TextEditingController emailCtrl;
  late final TextEditingController passCtrl;
  late final TextEditingController platCtrl;

  late final FocusNode nameFocus;
  late final FocusNode emailFocus;
  late final FocusNode passFocus;
  late final FocusNode platFocus;

  bool passObscure = true;
  bool isSubmitting = false;
  bool agreeTerms = false;
  String? jenisKendaraan;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController();
    emailCtrl = TextEditingController();
    passCtrl = TextEditingController();
    platCtrl = TextEditingController();

    nameFocus = FocusNode();
    emailFocus = FocusNode();
    passFocus = FocusNode();
    platFocus = FocusNode();
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    platCtrl.dispose();

    nameFocus.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    platFocus.dispose();
    super.dispose();
  }

  String? _validateNotEmpty(String? v, String label) {
    if (v == null || v.trim().isEmpty) return "$label wajib diisi";
    return null;
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return "Email wajib diisi";
    final emailReg = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailReg.hasMatch(v.trim())) return "Format email tidak valid";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrasi")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: TextFormField(
                    controller: nameCtrl,
                    focusNode: nameFocus,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Nama Lengkap",
                      icon: Icon(Icons.person),
                    ),
                    validator: (v) => _validateNotEmpty(v, "Nama Lengkap"),
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(emailFocus),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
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
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(passFocus),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: TextFormField(
                    controller: passCtrl,
                    focusNode: passFocus,
                    obscureText: passObscure,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Password",
                      icon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          passObscure ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () =>
                            setState(() => passObscure = !passObscure),
                        tooltip: "Tampil/Sembunyikan Password",
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Password wajib diisi";
                      if (v.length < 6) return "Password minimal 6 karakter";
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(platFocus),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: DropdownButtonFormField<String>(
                    initialValue: jenisKendaraan,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Jenis Kendaraan",
                      icon: Icon(Icons.directions_car),
                    ),
                    items: const [
                      DropdownMenuItem(value: "Mobil", child: Text("Mobil")),
                      DropdownMenuItem(value: "Motor", child: Text("Motor")),
                    ],
                    onChanged: (v) => setState(() => jenisKendaraan = v),
                    validator: (v) =>
                        v == null ? "Jenis Kendaraan wajib dipilih" : null,
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: TextFormField(
                    controller: platCtrl,
                    focusNode: platFocus,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Nomor Plat Kendaraan",
                      icon: Icon(Icons.confirmation_number),
                    ),
                    validator: (v) =>
                        _validateNotEmpty(v, "Nomor Plat Kendaraan"),
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text("Saya setuju dengan syarat & ketentuan"),
                  value: agreeTerms,
                  onChanged: (v) => setState(() => agreeTerms = v),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          if (!(_formKey.currentState?.validate() ?? false)) {
                            return;
                          }
                          if (!agreeTerms) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Anda harus menyetujui syarat & ketentuan",
                                ),
                              ),
                            );
                            return;
                          }
                          setState(() => isSubmitting = true);
                          await Future.delayed(
                            const Duration(milliseconds: 800),
                          );
                          if (!mounted) return;
                          setState(() => isSubmitting = false);

                          SimpleAuth.register(
                            name: nameCtrl.text,
                            email: emailCtrl.text,
                            password: passCtrl.text,
                            jenis: jenisKendaraan!,
                            plat: platCtrl.text,
                          );

                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Akun berhasil dibuat. Silakan login.",
                              ),
                            ),
                          );

                          if (!context.mounted) return;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HalamanLogin(),
                            ),
                          );
                        },
                  child: isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(
                          "Registrasi",
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
