import 'package:flutter/material.dart';

/// Açık temalı, sade bir Bildirimler sayfası.
/// Kullanım:
/// Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationPage()));
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Açık tema vurgusu için Theme override (opsiyonel)
    final lightTheme = Theme.of(context).copyWith(
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF333333),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Color(0xFF333333),
          fontFamily: 'DM Sans',
        ),
      ),
      dividerColor: const Color(0x11000000),
      listTileTheme: const ListTileThemeData(
        iconColor: Color(0xFF687FE5),
        textColor: Color(0xFF333333),
      ),
    );

    // Örnek bildirimler (backend yoksa placeholder)
    final notifications = <_Notif>[
      _Notif(
        title: "Yeni makale hazır 🎉",
        body: "“Uyku Rutini” koleksiyonuna bir makale eklendi.",
        time: "2s",
        unread: true,
      ),
      _Notif(
        title: "Hatırlatma",
        body: "Bugünkü meditasyonunu denemeyi unutma.",
        time: "5s",
      ),
      _Notif(
        title: "Topluluk güncellemesi",
        body: "“Stres Yönetimi” başlığında 3 yeni yorum var.",
        time: "Dün",
      ),
    ];

    return Theme(
      data: lightTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Bildirimler"),
        ),
        body: notifications.isEmpty
            // Boş durum (empty state)
            ? const _EmptyState()
            // Liste
            : ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: notifications.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final n = notifications[index];
                  return InkWell(
                    onTap: () {
                      // TODO: Bildirime göre yönlendirme yap
                      // Örn: Navigator.push(...);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Açılıyor: ${n.title}")),
                      );
                    },
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      leading: Stack(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF2FF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.notifications_outlined),
                          ),
                          if (n.unread)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEB5757),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.white, width: 1.5),
                                ),
                              ),
                            ),
                        ],
                      ),
                      title: Text(
                        n.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: n.unread ? FontWeight.w700 : FontWeight.w600,
                          color: const Color(0xFF333333),
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          n.body,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF666666),
                            height: 1.25,
                          ),
                        ),
                      ),
                      trailing: Text(
                        n.time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

/// Basit bildirim modeli (dummy)
class _Notif {
  final String title;
  final String body;
  final String time;
  final bool unread;
  _Notif({
    required this.title,
    required this.body,
    required this.time,
    this.unread = false,
  });
}

/// Boş state widget
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.notifications_none, size: 56, color: Color(0xFFBDBDBD)),
            SizedBox(height: 12),
            Text(
              "Henüz bildirimin yok",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF333333),
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Yeni etkinlik olduğunda burada görünecek.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF777777),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}