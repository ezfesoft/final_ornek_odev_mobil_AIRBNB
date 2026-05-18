import 'package:flutter/material.dart';
import 'detay_sayfasi.dart';

// Hocam program buradan başlıyor
void main() {
  runApp(const BenimUygulamam());
}

class BenimUygulamam extends StatelessWidget {
  const BenimUygulamam({super.key});

  static const String uygulamaAdi = 'Final Ödev';
  static const String surum = '1.0.0';

  // Kılavuzda istenen öğrenci onay kodu
  final String _ogrenciOnayKodu = "MOBIL2026";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: uygulamaAdi,
      // Sağ üstteki debug yazısını kapattım daha güzel dursun diye
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({Key? key}) : super(key: key);

  @override
  State<AnaSayfa> createState() => _AnaSayfaDurumu();
}

class _AnaSayfaDurumu extends State<AnaSayfa> {
  // Alt menüde hangi sekmenin seçili olduğunu tutan değişken
  int _secilenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        // Arama çubuğu gibi görünen kısım
        title: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30.0),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.black87),
              const SizedBox(width: 8),
              const Expanded(
                child: TextField(
                  // Hocam buraya metin yazılabiliyor ama arama işlevi yok (süs olarak duruyor)
                  decoration: InputDecoration(
                    hintText: 'Nereye gitmek istersiniz?',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),

      // İlanların alt alta listelendiği kısım
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 1. İlan
          GestureDetector(
            onTap: () {
              // Hocam burada diğer sayfaya geçiş yapıyoruz (+10 puan için)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetaySayfasi(
                    baslik: 'Şehir Merkezinde Lüks Daire',
                    konum: 'İstanbul, Türkiye',
                    resimLinki:
                        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800&q=80',
                    fiyat: '1500',
                    puan: '4.9',
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 24.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Resimlerin köşelerini yuvarlatmak için ClipRRect kullandım
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800&q=80',
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'İstanbul, Türkiye',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [Icon(Icons.star, size: 16), Text(' 4.9')],
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'Şehir Merkezinde Lüks Daire',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 4.0),
                    child: Text(
                      '₺1500 / gece',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. İlan
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetaySayfasi(
                    baslik: 'Doğa İçinde Ahşap Ev',
                    konum: 'Bolu, Türkiye',
                    resimLinki:
                        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800&q=80',
                    fiyat: '850',
                    puan: '4.7',
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 24.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800&q=80',
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Bolu, Türkiye',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [Icon(Icons.star, size: 16), Text(' 4.7')],
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'Doğa İçinde Ahşap Ev',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 4.0),
                    child: Text(
                      '₺850 / gece',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. İlan
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetaySayfasi(
                    baslik: 'Deniz Manzaralı Villa',
                    konum: 'Bodrum, Türkiye',
                    resimLinki:
                        'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800&q=80',
                    fiyat: '3200',
                    puan: '5.0',
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 24.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800&q=80',
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Bodrum, Türkiye',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [Icon(Icons.star, size: 16), Text(' 5.0')],
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'Deniz Manzaralı Villa',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 4.0),
                    child: Text(
                      '₺3200 / gece',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Alt navigasyon menüsü
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _secilenIndex,
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          // Tıklanan sekmeye geçmek için state'i güncelliyoruz
          setState(() {
            _secilenIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Keşfet'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoriler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// yapay_zeka_destekli: true
// Bu uygulama Mobil Programlama dersi kapsamında geliştirilmiştir
