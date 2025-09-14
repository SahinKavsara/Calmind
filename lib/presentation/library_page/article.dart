import 'package:flutter/material.dart';

class MakaleDetaySayfasi extends StatelessWidget {
  final String baslik;
  final String kategori;
  final String yazar;
  final String tarih;
  final String imagePath; // asset
  final String icerik;

  const MakaleDetaySayfasi({
    super.key,
    required this.baslik,
    required this.kategori,
    required this.yazar,
    required this.tarih,
    required this.imagePath,
    required this.icerik,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF687FE5),
        unselectedItemColor: const Color(0xB2687FE5),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Anasayfa"),
          BottomNavigationBarItem(icon: Icon(Icons.mood), label: "Modum"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Topluluk"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst bar (geri + kapsül)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFF333333), width: .9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.favorite_border, size: 20, color: Color(0xFF333333)),
                    ),
                  ],
                ),
              ),

              // Kapak
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    aspectRatio: 311 / 173, // taslaktaki oran
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      // NOT: Network istersen:
                      // Image.network("https://...", fit: BoxFit.cover)
                    ),
                  ),
                ),
              ),

              // Kategori & Tarih
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        kategori,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: 'DM Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      tarih,
                      style: const TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 12,
                        fontFamily: 'DM Sans',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              // Başlık
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  baslik,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF333333),
                    fontSize: 20,
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              // Yazar
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 6),
                child: Text(
                  "Yazar: $yazar",
                  style: const TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 12,
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // İçerik
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  icerik,
                  style: const TextStyle(
                    color: Color(0xFF2C2C2C),
                    fontSize: 16,
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}