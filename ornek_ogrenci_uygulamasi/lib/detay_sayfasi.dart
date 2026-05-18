import 'package:flutter/material.dart';

// Hocam burada detay sayfasını tasarladım.
// Tıklanan evin bilgilerini bu sayfaya alıyoruz.
class DetaySayfasi extends StatelessWidget {
  final String baslik;
  final String konum;
  final String resimLinki;
  final String fiyat;
  final String puan;

  const DetaySayfasi({
    Key? key,
    required this.baslik,
    required this.konum,
    required this.resimLinki,
    required this.fiyat,
    required this.puan,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Üstteki resim ve geri butonu kısmı
          Stack(
            children: [
              // İnternetten resmi çekiyoruz
              Image.network(
                resimLinki,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // Sol üstteki yuvarlak geri dön butonu
              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () {
                      // Geri dönmek için Navigator.pop kullandım
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
          
          // Alt kısımdaki detay yazıları
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Evin başlığı
                  Text(
                    baslik,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Puan ve konum yan yana
                  Row(
                    children: [
                      const Icon(Icons.star, size: 20),
                      Text(
                        ' $puan · ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        konum,
                        style: const TextStyle(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                  
                  // Araya çizgi çektim güzel dursun diye
                  const Divider(height: 30),
                  
                  const Text(
                    'Mekan Hakkında',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Şehrin merkezinde ama gürültüden uzak, harika manzarası olan ve rahatınız için özel olarak tasarlanmış bir konaklama yeri.',
                    style: TextStyle(fontSize: 16),
                  ),
                  
                  // Boşluk bırakıp butonu en alta itiyoruz
                  const Spacer(),
                  
                  // En alttaki fiyat ve rezervasyon barı
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '₺$fiyat',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('gece'),
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 12,
                            ),
                          ),
                          onPressed: () {
                            // Butona basılınca şimdilik bir şey yapmıyor
                          },
                          child: const Text(
                            'Rezerve edin',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
