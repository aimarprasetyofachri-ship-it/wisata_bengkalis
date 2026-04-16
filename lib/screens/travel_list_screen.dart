import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/travel_destination.dart';
import '../widgets/travel_card.dart';
import 'travel_detail_screen.dart';

class TravelListScreen extends StatelessWidget {
  const TravelListScreen({super.key});

  static final List<TravelDestination> destinations = [
    TravelDestination(
      id: 1,
      name: 'Pantai Selat Baru',
      location: 'Bantan, Bengkalis, Riau',
      description:
          'Pantai Selat Baru di Kecamatan Bantan, Bengkalis, Riau, adalah destinasi wisata bahari unggulan yang berjarak sekitar 17 km atau 30-45 menit dari pusat Kota Bengkalis. Pantai ini populer dengan pemandangan Selat Malaka, pasir kuning, rimbunnya pohon kelapa, serta menjadi lokasi pesta pantai tahunan.',
      price: 5000,
      imagePath: 'assets/images/pantai_selat_baru.jpg',
      rating: 4.5,
    ),
    TravelDestination(
      id: 2, // 🔥 diperbaiki (tadi double id)
      name: 'Pantai Beting Aceh',
      location: 'Rupat, Bengkalis, Riau',
      description:
          'Pulau Beting Aceh merupakan pulau kecil dengan luas sekitar dua hektar di Rupat Utara, Kabupaten Bengkalis, Riau. Pulau ini memiliki panorama indah dan unik. Saat air laut surut, pengunjung dapat melihat hamparan pasir putih yang dikelilingi lautan biru.',
      price: 10000,
      imagePath: 'assets/images/pantai_beting_aceh.jpg',
      rating: 4.5,
    ),
    TravelDestination(
      id: 3,
      name: 'Pantai Lapin',
      location: 'Bengkalis, Riau',
      description:
          'Pantai Lapin adalah destinasi wisata pantai yang indah di Bengkalis, Riau. Pantai ini menawarkan pemandangan alam yang menakjubkan dengan pasir putih yang lembut dan air laut yang jernih. Cocok untuk bersantai, fotografi, dan menikmati sunset yang memukau.',
      price: 8000,
      imagePath: 'assets/images/pantai_lapin.jpg',
      rating: 4.6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          children: [
            SizedBox(height: 20.h),

            // ===== HEADER =====
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Jelajahi Wisata",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Temukan keindahan alam di sekitar Anda",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 20.h),

                // Divider custom
                Container(
                  height: 4.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            // ===== TITLE SECTION =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Destinasi Populer",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("Lihat Semua"),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // ===== LIST DESTINATIONS =====
            ...destinations.map((destination) {
              return TravelCard(
                destination: destination,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          TravelDetailScreen(destination: destination),
                    ),
                  );
                },
              );
            }).toList(),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}