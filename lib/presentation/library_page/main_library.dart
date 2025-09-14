import 'package:flutter/material.dart';
import 'article.dart'; // Detay sayfası

class KutuphaneSayfasi extends StatelessWidget {
  const KutuphaneSayfasi({super.key});

  // Ortak push fonksiyonu
  void _goToArticle(
    BuildContext context, {
    required String baslik,
    required String kategori,
    required String yazar,
    required String tarih,
    required String imagePath,
    required String icerik,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MakaleDetaySayfasi(
          baslik: baslik,
          kategori: kategori,
          yazar: yazar,
          tarih: tarih,
          imagePath: imagePath,
          icerik: icerik,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Örnek içerikler (hepsi farklı)
    const lorem1 =
        "Kısa bir nefes egzersiziyle başlayın. Günün temposunda zihni odaklamak için 4-4-6 ritmi etkili olur. "
        "Davranış kalıplarını fark etmek, küçük ama sürdürülebilir değişimlerin kapısını aralar.";
    const lorem2 =
        "Uyku hijyeni yalnızca yatmadan önce değil gün içi alışkanlıklarla da şekillenir. "
        "Işık maruziyeti, kafein ve ekran süresi mikrouykularınızı bile etkileyebilir.";
    const lorem3 =
        "Stres bir düşman değil; vücudun bilgi sinyali. Dozu yönetebildiğinizde performans desteğine dönüşür. "
        "Anahtar; bedensel duyumları etiketlemek ve niyeti yeniden çerçevelemek.";
    const lorem4 =
        "Derin odak için ritüeliniz olsun: aynı saat, aynı yer, aynı açılış hareketi. "
        "Beyin ipuçlarını seviyor; tutarlılık verimliliği katlıyor.";
    const lorem5 =
        "Kısa şekerlemeler (10–20 dk) bilişsel tazeleme sağlar; uzarsa uyku sarhoşluğu yapabilir. "
        "Akşamüstü yerine öğle civarı, parlak ışık yerine yumuşak ışık önerilir.";
    const lorem6 =
        "Zor duyguları bastırmak yerine adlandırmak, sinir sisteminde regülasyon yaratır. "
        "‘Şu an kaygılıyım’ demek, ‘Kaygılı olmamalıyım’ demekten daha sağlıklıdır.";

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Üst Bar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: const Center(
                  child: Text(
                    "Kütüphane",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF687FE5),
                      fontFamily: "DM Sans",
                    ),
                  ),
                ),
              ),

              /// En Popüler Makaleler
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "En Popüler Makaleler",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade800,
                    fontFamily: "DM Sans",
                  ),
                ),
              ),
              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _makaleKart(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                        kategori: "Psikoloji",
                        yazar: "Sedat Bakla",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library1.png",
                        icerik: lorem1,
                      ),
                      kategori: "Psikoloji",
                      baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                      yazar: "Sedat Bakla",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library1.png",
                    ),
                    _makaleKart(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                        kategori: "Uyku",
                        yazar: "Sedat Bakla",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library2.png",
                        icerik: lorem2,
                      ),
                      kategori: "Uyku",
                      baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                      yazar: "Sedat Bakla",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library2.png",
                    ),
                    _makaleKart(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                        kategori: "Stres Yönetimi",
                        yazar: "Ben",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library3.png",
                        icerik: lorem3,
                      ),
                      kategori: "Stres Yönetimi",
                      baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                      yazar: "Ben",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library3.png",
                    ),
                  ],
                ),
              ),

              /// Konulara Göre Filtrele
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Konulara Göre Filtrele",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade800,
                  ),
                ),
              ),
              SizedBox(
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _chip("Hepsi", isSelected: true),
                    _chip("Psikoloji"),
                    _chip("Terapiler"),
                    _chip("Meditasyonlar"),
                    _chip("Uyku"),
                    _chip("Duygular"),
                    _chip("Mindfullness"),
                    _chip("Stres Yönetimi"),
                  ],
                ),
              ),

              /// Senin İçin (Dikey Liste)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Senin İçin",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade800,
                  ),
                ),
              ),
              ListView(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _seninIcinKart(
                    onTap: () => _goToArticle(
                      context,
                      baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                      kategori: "Psikoloji",
                      yazar: "Sedat Bakla",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library4.png",
                      icerik: lorem4,
                    ),
                    kategori: "Psikoloji",
                    baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                    yazar: "Sedat Bakla",
                    tarih: "10 gün önce",
                    imagePath: "assets/images/library4.png",
                  ),
                  const SizedBox(height: 12),
                  _seninIcinKart(
                    onTap: () => _goToArticle(
                      context,
                      baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                      kategori: "Uyku",
                      yazar: "Sedat Bakla",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library5.png",
                      icerik: lorem5,
                    ),
                    kategori: "Uyku",
                    baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                    yazar: "Sedat Bakla",
                    tarih: "10 gün önce",
                    imagePath: "assets/images/library5.png",
                  ),
                  const SizedBox(height: 12),
                  _seninIcinKart(
                    onTap: () => _goToArticle(
                      context,
                      baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                      kategori: "Stres Yönetimi",
                      yazar: "Ben",
                      tarih: "10 gün önce",
                      imagePath: "assets/images/library6.png",
                      icerik: lorem6,
                    ),
                    kategori: "Stres Yönetimi",
                    baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                    yazar: "Ben",
                    tarih: "10 gün önce",
                    imagePath: "assets/images/library6.png",
                  ),
                ],
              ),

              /// Senin İçin (Yatay Kaydırılabilir Mini Kartlar)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Senin İçin",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade800,
                  ),
                ),
              ),
              SizedBox(
                height: 224,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _seninIcinMiniCard(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                        kategori: "Psikoloji",
                        yazar: "Sedat Bakla",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library4.png",
                        icerik: lorem1,
                      ),
                      kategori: "Psikoloji",
                      baslik: "Yatma Psikolojisi: Daha İyi Yatmanın Sırları Üzerine",
                      yazar: "Sedat Bakla",
                      imagePath: "assets/images/library4.png",
                    ),
                    const SizedBox(width: 12),
                    _seninIcinMiniCard(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                        kategori: "Uyku",
                        yazar: "Sedat Bakla",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library5.png",
                        icerik: lorem2,
                      ),
                      kategori: "Uyku",
                      baslik: "Uyuma Psikolojisi: Daha İyi Uyumanın Sırları Üzerine",
                      yazar: "Sedat Bakla",
                      imagePath: "assets/images/library5.png",
                    ),
                    const SizedBox(width: 12),
                    _seninIcinMiniCard(
                      onTap: () => _goToArticle(
                        context,
                        baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                        kategori: "Stres Yönetimi",
                        yazar: "Ben",
                        tarih: "10 gün önce",
                        imagePath: "assets/images/library4.png",
                        icerik: lorem3,
                      ),
                      kategori: "Stres Yönetimi",
                      baslik: "Çalışma Psikolojisi: Daha İyi Çalışmanın Sırları Üzerine",
                      yazar: "Ben",
                      imagePath: "assets/images/library4.png",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      /// Alt Bar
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
    );
  }

  // ---------- Kart Bileşenleri ----------

  Widget _makaleKart({
    required String kategori,
    required String baslik,
    required String yazar,
    required String tarih,
    required VoidCallback onTap,
    String? imagePath,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 210,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
                image: imagePath != null
                    ? DecorationImage(
                        image: AssetImage(imagePath),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.black,
                  ),
                  child: Text(
                    kategori,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              baslik,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF333333),
              ),
            ),
            Text(
              "Yazar: $yazar",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF777777),
              ),
            ),
            Text(
              tarih,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF777777),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected ? const Color(0xFF687FE5) : Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: Color(0xFF333333)),
      ),
    );
  }

  Widget _seninIcinKart({
    required String kategori,
    required String baslik,
    required String yazar,
    required String tarih,
    required VoidCallback onTap,
    String? imagePath,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
        ),
        child: Row(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
                image: imagePath != null
                    ? DecorationImage(
                        image: AssetImage(imagePath),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color(0xFFFCD8CD),
                    ),
                    child: Text(
                      kategori,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ),
                  Text(
                    baslik,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF333333),
                    ),
                  ),
                  Text(
                    "Yazar: $yazar",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF777777),
                    ),
                  ),
                  Text(
                    tarih,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF777777),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _seninIcinMiniCard({
    required String kategori,
    required String baslik,
    required String yazar,
    required VoidCallback onTap,
    String? imagePath,
  }) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Görsel alanı
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
                image: imagePath != null
                    ? DecorationImage(
                        image: AssetImage(imagePath),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 8),
            // Kategori chip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color(0xFFFCD8CD),
              ),
              child: Text(
                kategori,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            const SizedBox(height: 4),
            // Başlık
            Text(
              baslik,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF333333),
              ),
            ),
            // Yazar
            const SizedBox(height: 2),
            Text(
              "Yazar: $yazar",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF777777),
              ),
            ),
          ],
        ),
      ),
    );
  }
}