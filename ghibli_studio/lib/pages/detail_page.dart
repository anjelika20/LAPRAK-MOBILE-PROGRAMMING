import 'package:flutter/material.dart';
import '../models/ghibli_film.dart';

class DetailPage extends StatelessWidget {
  final GhibliFilm film;

  const DetailPage({super.key, required this.film});

  // ===== WARNA PALET =====
static const Color primaryColor    = Color(0xFF6B8F71); // sage utama
static const Color secondaryColor  = Color(0xFF9DB8A0); // sage muda
static const Color backgroundColor = Color(0xFFE6EFE8); // background sage lembut
static const Color whiteColor      = Color(0xFFFFFFFF); // card


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: Text(
          film.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== FOTO HERO =====
            Image.network(
              film.image,
              width: double.infinity,
              height: 300, // ⬅️ hero image ideal
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== JUDUL =====
                  Text(
                    film.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ===== INFO CARD =====
                  Card(
                    color: whiteColor,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 12,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoItem(
                            icon: Icons.movie_creation_outlined,
                            label: 'Director',
                            value: film.director,
                          ),
                          _infoItem(
                            icon: Icons.calendar_month_outlined,
                            label: 'Release',
                            value: film.releaseDate,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ===== STORY =====
                  const Text(
                    'Story',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    film.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: secondaryColor),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: secondaryColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
