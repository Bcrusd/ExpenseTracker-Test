# IEXP-003 — Geçersiz harcama kaydını engelle

## Amaç

Boş veya yalnızca boşluk içeren isim ve sıfır/negatif tutar ile harcama kaydedilmesini engellemek. Kullanıcı neden kaydedemediğini ekranda anlayabilmeli.

## Öğreneceklerin

- `Bool`: doğru/yanlış sonuç.
- Computed property: başka değerlerden hesaplanan özellik.
- `trimmingCharacters(in:)`: metnin başındaki ve sonundaki boşlukları temizleme.
- `isEmpty`, `&&`, `!`: koşul oluşturma.
- `.disabled(...)`: butonun kullanılabilirliğini koşula bağlama.
- `guard`: Save işlemini geçersiz durumda durdurma.

## Adımlar

1. İlk küçük adım: `AddView` içine `isNameValid` adlı computed property yaz. `name` başındaki/sonundaki boşluklar temizlenince boş kalmıyorsa true döndürmeli.
2. Tutarın pozitif ve sonlu olmasını kontrol eden `isAmountValid` özelliğini ekle.
3. İki koşulu birleştirip `isFormValid` oluştur.
4. Save butonunu form geçersizken devre dışı bırak; Save işleminin içinde de kontrol uygula.
5. Geçersiz alanın altında kısa bir açıklama göster. Sadece butonun soluk görünmesine güvenme.
6. Kaydedilen ismin başındaki ve sonundaki boşlukları temizle.

Kod, sohbet sırasında adım adım geliştirici tarafından yazılacak. İlk adımı bitirmeden diğerlerine geçmek zorunda değilsin.

## Kabul kriterleri

- Boş isim ve yalnızca boşluk içeren isim kaydedilemiyor.
- Sıfır ve negatif tutar kaydedilemiyor.
- Geçerli isim ve pozitif tutar kaydediliyor; para birimi korunuyor.
- Kullanıcı geçersiz alanın sebebini görüyor.
- Save kontrolü ile butonun etkinlik koşulu aynı kurala dayanıyor.
- İsimdeki baş/son boşluklar kayda taşınmıyor.

Manuel denemelerde girilen değerleri ve gördüğün sonucu paylaş. Negatif sayı için gerekiyorsa simulator'da donanım klavyesi veya yapıştırma kullan. Klavyenin bir karakteri göstermemesi, değerin doğrulandığı anlamına gelmez.

## Kapsam sınırı

Bu taskta tutar hâlâ `.number` ile Double'a bağlı. Sayıya çevrilemeyen metinde önceki değerin kalması gibi metin ayrıştırma durumları ayrıca kontrol edilerek ileride ele alınacak. Decimal geçişi, aylık toplam ve yeni tasarım bu taska dahil değil.
