import 'package:flutter/material.dart';
import '../services/ghibli_service.dart';
import '../models/ghibli_film.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final GhibliService service = GhibliService();

  // ===== WARNA PALET =====
final Color primaryColor   = Color(0xFF6B8F71); // sage utama (appbar, judul)
final Color secondaryColor = Color(0xFF9DB8A0); // sage muda (teks sekunder)
final Color backgroundColor = Color(0xFFE6EFE8); // background lembut
final Color whiteColor     = Color(0xFFFFFFFF); // card

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Studio Ghibli',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: FutureBuilder<List<GhibliFilm>>(
        future: service.fetchFilms(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: primaryColor),
            );
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Terjadi kesalahan'));
          }

          final films = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              // tinggi item responsif untuk HP kecil
              mainAxisExtent: screenHeight * 0.48,
            ),
            itemCount: films.length,
            itemBuilder: (context, index) {
              final film = films[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(film: film),
                    ),
                  );
                },
                child: Card(
                  color: whiteColor,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== FOTO FILM =====
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.network(
                          film.image,
                          width: double.infinity,
                          height: screenHeight * 0.30, // aman untuk layar kecil
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ===== JUDUL =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          film.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 4),

                      // ===== DIRECTOR =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          film.director,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: secondaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
