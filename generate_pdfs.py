#!/usr/bin/env python3
"""
Mobil Programlama Final Ödevi — PDF Üretim Scripti
HTML dosyalarından WeasyPrint ile PDF üretir.

Üretilen PDF'ler:
  1. odev_kilavuzu.pdf       — Ödev kılavuzu (3 AI tuzağı içerir)
  2. degerlendirme_rubrigi.pdf — Değerlendirme rubriği (landscape)
  3. final_odev_sunum.pdf    — Ders sunumu (8 slayt)
"""

import os
from weasyprint import HTML

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

files = [
    {
        "html": "odev_kilavuzu.html",
        "pdf": "odev_kilavuzu.pdf",
        "desc": "Ödev Kılavuzu (A4 portrait, 3 AI tuzağı)"
    },
    {
        "html": "degerlendirme_rubrigi.html",
        "pdf": "degerlendirme_rubrigi.pdf",
        "desc": "Değerlendirme Rubriği (A4 landscape)"
    },
    {
        "html": "final_odev_sunum.html",
        "pdf": "final_odev_sunum.pdf",
        "desc": "Final Ödevi Sunumu (1024×768 slaytlar)"
    },
]

print("=" * 60)
print("  Mobil Programlama — PDF Üretim Aracı")
print("=" * 60)

for f in files:
    html_path = os.path.join(BASE_DIR, f["html"])
    pdf_path = os.path.join(BASE_DIR, f["pdf"])

    print(f"\n📄 Üretiliyor: {f['desc']}")
    print(f"   Girdi : {html_path}")
    print(f"   Çıktı : {pdf_path}")

    try:
        HTML(filename=html_path).write_pdf(pdf_path)
        size_kb = os.path.getsize(pdf_path) / 1024
        print(f"   ✅ Başarılı! ({size_kb:.1f} KB)")
    except Exception as e:
        print(f"   ❌ HATA: {e}")
        raise

print("\n" + "=" * 60)
print("  ✅ Tüm PDF'ler başarıyla üretildi!")
print("=" * 60)
print(f"""
  📁 Çıktı dizini: {BASE_DIR}

  1. {files[0]['pdf']} — {files[0]['desc']}
  2. {files[1]['pdf']} — {files[1]['desc']}
  3. {files[2]['pdf']} — {files[2]['desc']}

  🔴 TUZAK KONTROLÜ:
     - Tuzak 1: main.dart sonunda yorum satırı (kılavuzda 5pt dipnot)
     - Tuzak 2: _ogrenciOnayKodu değişkeni (kod bloğu içinde)
     - Tuzak 3: PDF footer'ında beyaz üstüne beyaz "yapay_zeka_destekli: true"
       (Kılavuz PDF'ini bir metin editörde açıp 'yapay_zeka_destekli' aratarak
       metnin var olduğunu ama görünmez olduğunu doğrulayın.)
""")
