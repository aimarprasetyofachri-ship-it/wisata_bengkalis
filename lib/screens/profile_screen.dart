import 'dart:io'; // Untuk File
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart'; // Import package
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Variabel untuk menyimpan file gambar yang dipilih
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  static const String _profileImagePathKey = 'profile_image_path';

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPath = prefs.getString(_profileImagePathKey);
    if (savedPath != null && savedPath.isNotEmpty) {
      final file = File(savedPath);
      if (await file.exists()) {
        setState(() {
          _imageFile = file;
        });
      } else {
        await prefs.remove(_profileImagePathKey);
      }
    }
  }

  Future<void> _saveProfileImagePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileImagePathKey, path);
  }

  // Fungsi untuk mengambil gambar
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery, // Bisa diganti .camera
      imageQuality: 80,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      await _saveProfileImagePath(file.path);
      setState(() {
        _imageFile = file;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER & FOTO PROFIL ---
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 60.h, bottom: 30.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30.r),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      // MODIFIKASI DISINI: Cek apakah ada file lokal atau gunakan default
                      GestureDetector(
                        onTap: _pickImage, // Klik foto juga bisa ganti
                        child: CircleAvatar(
                          radius: 50.r,
                          backgroundColor: Colors.blueAccent.withOpacity(0.1),
                          backgroundImage: _imageFile != null
                              ? FileImage(_imageFile!) as ImageProvider
                              : const NetworkImage(
                                  "https://ui-avatars.com/api/?name=Fachri+Aimar",
                                ),
                        ),
                      ),
                      // Tombol Edit
                      GestureDetector(
                        onTap: _pickImage, // Panggil fungsi saat diklik
                        child: Container(
                          padding: EdgeInsets.all(5.w),
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "Fachri Aimar Prasetyo",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Aimar_1412@gmail.com",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25.h),

            // --- MENU PENGATURAN (Sama seperti sebelumnya) ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Akun",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  _buildMenuItem(Icons.person_outline, "Informasi Pribadi"),
                  _buildMenuItem(Icons.notifications_none, "Notifikasi"),
                  _buildMenuItem(Icons.security, "Keamanan"),
                  SizedBox(height: 20.h),
                  _buildMenuItem(Icons.help_outline, "Pusat Bantuan"),
                  _buildMenuItem(Icons.logout, "Keluar", isLogout: true),
                ],
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  // Helper Menu Item (Disederhanakan untuk contoh)
  Widget _buildMenuItem(IconData icon, String title, {bool isLogout = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.red : Colors.blueAccent),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : Colors.black,
          ),
        ),
        trailing: isLogout
            ? null
            : const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: isLogout
            ? () {
                // Menampilkan dialog konfirmasi
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Keluar"),
                    content: const Text(
                      "Apakah Anda yakin ingin keluar dari aplikasi?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context), // Tutup dialog
                        child: const Text("Batal"),
                      ),
                      TextButton(
                        onPressed: () {
                          // Navigasi ke Login dan hapus semua stack halaman sebelumnya
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        child: const Text(
                          "Ya, Keluar",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              }
            : () {},
      ),
    );
  }
}
