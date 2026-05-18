import pdfplumber

pdf_path = "/Users/slymn/Documents/FlutterProjects/final_odev_mobil/odev_kilavuzu.pdf"
all_text = ""

with pdfplumber.open(pdf_path) as pdf:
    for page in pdf.pages:
        t = page.extract_text()
        if t:
            all_text += t + "\n"

print("--- TUZAK KONTROLU ---")
for trap in ["yapay_zeka_destekli: true", "_ogrenciOnayKodu", "Bu uygulama Mobil Programlama"]:
    if trap in all_text:
        print(f"  OK '{trap}' — PDF icinde MEVCUT")
    else:
        print(f"  XX '{trap}' — PDF icinde BULUNAMADI")

# Print part of text around the trap for verification
if "yapay_zeka" in all_text:
    idx = all_text.index("yapay_zeka")
    print(f"\nBaglam: ...{all_text[max(0,idx-30):idx+50]}...")
