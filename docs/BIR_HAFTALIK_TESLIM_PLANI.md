# iExpense — Bir haftalık paylaşım planı

**Hedef:** Yedi gün içinde derlenebilen, demo yapılabilen ve GitHub’da paylaşmaya hazır bir portföy sürümü. Çalışma varsayımı günde yaklaşık 1–2 saat. İlk paylaşım hedefi GitHub; App Store’da yayınlanmış olmak bu haftanın kabul koşulu değil.

Mevcut durumda ekleme, düzenleme, silme, tarih, para birimi ve form doğrulaması var. Yükleme hatası gösteriliyor; hatada ekleme butonu kapatılıyor ve yazma korunuyor. Bu korumanın saklama testi henüz yok.

| Gün | İş paketi | Teslim ölçütü |
|---|---|---|
| 1 | IEXP-005: saklama güvenliği | Ayrı test alanında normal kayıt, silme ve okunamayan verinin korunması doğrulanır. |
| 2 | Liste ve ay filtresi | Kullanıcı mevcut ayı/geçmiş ayı seçebilir, boş sonuç açıklanır. Toplam eklenecekse para birimleri ayrı hesaplanır; doğruluk doğrulanamazsa toplam ertelenir. |
| 3 | Ana ekran ve form düzeni | Tarih, kategori ve tutar okunur; ekleme/düzenleme akışı ve koyu tema kontrol edilir. |
| 4 | İlk açılış ve ayarlar | Kısa onboarding, kalıcı tamamlanma durumu ve temel ayarlar. Önceki günler yetişmezse bunlar paylaşımı bloke etmez. |
| 5 | Sürüm doğrulaması | Mevcut testler geçer. Ekleme, düzenleme, silme, yeniden açılış ve hata akışı kontrol edilir. |
| 6 | Portföy paketi | README, kurulum/test adımları, ekran görüntüleri, kısa demo ve kaynak atfı. |
| 7 | Son kontrol ve paylaşım | Temiz checkout’tan proje çalışır; README mevcut özellikleri doğru anlatır; paylaşılabilir sürüm hazırdır. |

App Store hedefi devam ediyor. Fiş tarama, tam raporlar, SwiftData/Decimal geçişi ve Adapty/Amplitude/Crashlytics ile gerçek paywall ve üretim doğrulaması ayrı yayın aşamalarında ele alınacak. Ücretli ürün varmış gibi sahte ekran veya doğrulanmamış entegrasyon iddiası eklenmeyecek. GitHub teslimi ve App Store yayını ayrı kilometre taşlarıdır.

## Bugünkü paket: IEXP-005

Kodu Bora yazar. Tek tek satır için onay beklemek yerine paketi tamamlayıp bir seferde review’a gönderir. Sohbette gereken araçlar kısa tanımlanır, ayrıntılı teori ayrı öğrenme notuna gider.

1. `Expenses` içinde kullanılan `UserDefaults` nesnesini initializer parametresi olarak al. Varsayılan `.standard` ile uygulamanın normal davranışı korunsun. Okuma ve yazma aynı nesneyi kullansın. `Project7Items` anahtarını değiştirme.
2. Mevcut yükleme hatası korumasını koru: okunamayan kayıtlar için mesaj, yazmayı durduran `guard` ve kapalı `+` butonu. `loadErrorMessage` dışarıdan değiştirilmeyecekse `private(set)` ile dışarıya salt okunur yap.
3. Testte benzersiz bir `UserDefaults(suiteName:)` kullan ve sonunda temizle. Kayıt ekleyip yeni `Expenses` örneğinde geri okunduğunu; sildikten sonra yeni örnekte gelmediğini doğrula.
4. Ayrı bir testte geçersiz JSON baytlarını test alanına yaz. `Expenses` oluşturulduğunda hata mesajı bekle. Sonra bellekte `items` değiştirip saklanan Data’nın **birebir aynı kaldığını** kontrol et. Uygulamanın gerçek `.standard` alanına test verisi yazma.
5. Testleri çalıştır; normal kullanımda ekleme ve düzenlemeyi kısaca kontrol et. Değişen dosyalar ve sonuçlarla `IEXP-005 review’a hazır` diye bildir.

Kabulde amaç gerçek veri korumasını kanıtlamak; yalnızca hata metninin göründüğünü test etmek yeterli değil. Encode hatasının kullanıcıya sunulması ve kurtarma/sıfırlama akışı ayrı takipte kalabilir; eksik davranışlar README’de tamamlanmış gibi anlatılmayacak.
