import 'package:flutter/material.dart';
import '../auth.dart';
import 'payment_page.dart';
import 'login_page.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});
  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final TextEditingController searchCtrl = TextEditingController();
  final List<String> semuaLokasi = const [
    "Parkiran A - Jl. Merdeka",
    "Parkiran B - Jl. Sudirman",
  ];
  String query = '';
  int _currentIndex = 0;

  // Form Profil Akun
  final GlobalKey<FormState> _formKeyProfile = GlobalKey<FormState>();
  late TextEditingController nameCtrlP;
  late TextEditingController emailCtrlP;
  late TextEditingController passCtrlP;
  late TextEditingController platCtrlP;
  String? jenisKendaraanP;
  bool passObscureP = true;
  bool isSavingProfile = false;

  List<String> get lokasiTersaring {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return semuaLokasi;
    return semuaLokasi.where((e) => e.toLowerCase().contains(q)).toList();
  }

  @override
  void initState() {
    super.initState();
    nameCtrlP = TextEditingController(text: SimpleAuth.name ?? "");
    emailCtrlP = TextEditingController(text: SimpleAuth.email ?? "");
    passCtrlP = TextEditingController(text: SimpleAuth.password ?? "");
    platCtrlP = TextEditingController(text: SimpleAuth.plat ?? "");
    jenisKendaraanP = SimpleAuth.jenisKendaraan;
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    nameCtrlP.dispose();
    emailCtrlP.dispose();
    passCtrlP.dispose();
    platCtrlP.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final list = lokasiTersaring;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          _currentIndex == 0 ? "Silahkan Pilih Lokasi parkir" : "Profil Akun",
        ),
      ),
      body: _currentIndex == 0
          ? Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: searchCtrl,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Cari lokasi parkir...",
                        icon: Icon(Icons.search),
                      ),
                      onChanged: (v) => setState(() => query = v),
                    ),
                  ),
                ),
                if (list.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text("Tidak ada lokasi ditemukan"),
                  )
                else
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 4 / 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final lokasi = list[index];
                        final parts = lokasi.split(' - ');
                        final title = parts.isNotEmpty ? parts.first : lokasi;
                        final address = parts.length > 1 ? parts[1] : '';
                        final isA = title.toLowerCase().contains('a');
                        final Color accent = isA ? Colors.teal : Colors.indigo;
                        final Color light = isA
                            ? Colors.teal.shade200
                            : Colors.indigo.shade200;
                        final double rating = isA ? 4.7 : 4.3;
                        final int capacity = isA ? 24 : 10;

                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    HalamanPembayaran(lokasi: lokasi),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  accent.withValues(alpha: 0.85),
                                  light.withValues(alpha: 0.7),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withValues(alpha: 0.25),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: -20,
                                  right: -20,
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.08,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: -10,
                                  left: -10,
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.06,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.local_parking,
                                            size: 32,
                                            color: Colors.white,
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                          Chip(
                                            label: Text(
                                              isA ? "A" : "B",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            backgroundColor: Colors.black26,
                                            visualDensity:
                                                VisualDensity.compact,
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        address,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber.shade300,
                                            size: 20,
                                          ),
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber.shade300,
                                            size: 20,
                                          ),
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber.shade300,
                                            size: 20,
                                          ),
                                          Icon(
                                            Icons.star,
                                            color: Colors.amber.shade300,
                                            size: 20,
                                          ),
                                          Icon(
                                            isA
                                                ? Icons.star_half
                                                : Icons.star_border,
                                            color: Colors.amber.shade300,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            "$rating",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.15,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(
                                                  Icons.ev_station,
                                                  size: 16,
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  "Kapasitas $capacity",
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.15,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: const Text(
                                              "Mulai Rp 2.000/jam",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKeyProfile,
                    child: Column(
                      children: [
                        Row(
                          children: const [
                            Icon(
                              Icons.person,
                              color: Colors.blueGrey,
                              size: 28,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Profil Akun",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: nameCtrlP,
                          decoration: const InputDecoration(
                            hintText: "Nama Lengkap",
                            prefixIcon: Icon(Icons.person),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return "Nama wajib diisi";
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: emailCtrlP,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: "Email",
                            prefixIcon: Icon(Icons.email),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return "Email wajib diisi";
                            }
                            final emailReg = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                            if (!emailReg.hasMatch(v.trim())) {
                              return "Format email tidak valid";
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: passCtrlP,
                          obscureText: passObscureP,
                          decoration: InputDecoration(
                            hintText: "Password",
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                passObscureP
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () =>
                                  setState(() => passObscureP = !passObscureP),
                              tooltip: "Tampil/Sembunyikan Password",
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Password wajib diisi";
                            }
                            if (v.length < 6) {
                              return "Password minimal 6 karakter";
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: jenisKendaraanP,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            hintText: "Jenis Kendaraan",
                            prefixIcon: Icon(Icons.directions_car),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: "Mobil",
                              child: Text("Mobil"),
                            ),
                            DropdownMenuItem(
                              value: "Motor",
                              child: Text("Motor"),
                            ),
                          ],
                          onChanged: (v) => setState(() => jenisKendaraanP = v),
                          validator: (v) => v == null
                              ? "Jenis Kendaraan wajib dipilih"
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: platCtrlP,
                          decoration: const InputDecoration(
                            hintText: "Nomor Plat Kendaraan",
                            prefixIcon: Icon(Icons.confirmation_number),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return "Nomor Plat wajib diisi";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: isSavingProfile
                              ? null
                              : () async {
                                  if (!(_formKeyProfile.currentState
                                          ?.validate() ??
                                      false)) {
                                    return;
                                  }
                                  setState(() => isSavingProfile = true);
                                  await Future.delayed(
                                    const Duration(milliseconds: 500),
                                  );
                                  SimpleAuth.register(
                                    name: nameCtrlP.text,
                                    email: emailCtrlP.text,
                                    password: passCtrlP.text,
                                    jenis: jenisKendaraanP!,
                                    plat: platCtrlP.text,
                                  );
                                  if (!context.mounted) return;
                                  setState(() => isSavingProfile = false);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Profil diperbarui"),
                                    ),
                                  );
                                },
                          child: isSavingProfile
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text("Simpan Perubahan"),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () {
                            SimpleAuth.logout();
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const HalamanLogin(),
                              ),
                              (route) => false,
                            );
                          },
                          icon: const Icon(Icons.logout, color: Colors.red),
                          label: const Text(
                            "Keluar Akun",
                            style: TextStyle(color: Colors.red),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Cari"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
