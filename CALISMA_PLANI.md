# iExpense: gün gün öğrenme ve geliştirme planı

Amaç: iExpense’i fiş tarama, bütçe takibi, onboarding, paywall ve settings içeren; Adapty, Amplitude ve Firebase Crashlytics kullanan bir portföy uygulamasına dönüştürmek ve App Store başvurusuna hazırlamak.

Süre: 8 hafta, 56 çalışma günü. Günlük yaklaşık 1–2 saat. Gün numaraları takvim tarihi değildir; bir iş bitmezse ertesi gün devam et. Apple incelemesi, hesap onayları ve servis yapılandırmalarının bekleme süreleri bu tahmine dahil değildir.

## Nasıl çalışacaksın?

Her gün yaklaşık 20 dakika konuyu öğren, 50–70 dakika uygula, 15 dakika doğrula ve 5 dakika öğrenme notu yaz. Haftanın son gününü eksik kapatma ve tekrar için kullan.

- Önce ilgili resmi dokümanı oku, sonra küçük bir örneği kendin yaz.
- Yardım almadan önce problemi, denediğin çözümü ve beklediğin sonucu yaz.
- Aldığın kodu satır satır açıklayabiliyor ol. Anlamadığın kodu projeye ekleme.
- Günün tamamlanma ölçütünü karşılayınca kutuyu işaretle ve anlamlı bir Git commit’i oluştur.
- Her gün öğrenme günlüğüne şu üç sorunun cevabını ekle: Ne öğrendim? Neyi neden seçtim? Nerede zorlandım?
- Gerçek fişler yerine kişisel bilgi içermeyen örnek görseller kullan. Gizli servis anahtarlarını GitHub’a koyma.

## İlk sürümün sınırları

Ücretsiz: manuel harcama ekleme/düzenleme/silme, kategori ve tarih seçimi, aylık toplam, temel bütçe takibi.

Pro: fişten bilgi önerisi, ayrıntılı raporlar, CSV dışa aktarma, özel kategoriler. Abonelik modelini seçersen kullanıcıya sürekli sağlanan değeri açıkça tanımla; yerel ve sabit özellikler için tek seferlik Pro satın alma seçeneğini de değerlendir.

İlk sürüm tek ana para birimi kullanır. Kayıtlarda para birimi saklanır; mevcut harcamalar varken para birimi değiştirmek tutarları kendiliğinden dönüştürmez. İlk sürümde bu değişikliği engelle veya açık bir veri sıfırlama akışıyla yönet. Eski kayıtlarda para birimi bulunmadığından geçiş varsayımını belgele ve kullanıcıya doğrulat.

Bulut senkronizasyonu, hesap sistemi, banka bağlantısı ve kur API’si sonraki sürüme kalır. Firebase başlangıçta yalnızca Crashlytics için kullanılır. RevenueCat, Mixpanel ve Sentry kullanılmaz.

## 1. hafta — Mevcut kodu anla ve temeli düzelt

- [ ] **Gün 1 — Projeyi tanı.** SwiftUI `App`, `View`, `@State`, `@Observable` ve veri akışını öğren. `ContentView`, `Expenses` ve `AddView` arasındaki ilişkiyi çiz. **Çıktı:** Harcamanın ekrandan depolamaya nasıl gittiğini kendi cümlelerinle açıklayan kısa not.
- [ ] **Gün 2 — Git ve başlangıç kontrolü.** Branch, commit, diff ve `.gitignore` öğren. Mevcut değişiklikleri incele, uygulamayı çalıştır, bilinen sorunları yaz. Minimum iOS sürümünü (şu an 26.5) hedef cihazlar ve gereken API’lere göre değerlendir. **Çıktı:** Başlangıç ekran görüntüsü, hata listesi ve bilinçli sürüm kararı.
- [ ] **Gün 3 — Veri modeli.** `Identifiable`, `Codable`, enum ve para için `Decimal` kullanımını öğren. Modeli ayrı dosyaya taşı; para birimi ve kategori modelini tasarla. **Çıktı:** Tutar, tarih, kategori ve para birimi içeren model; eski kayıt geçişi için yazılı yaklaşım.
- [ ] **Gün 4 — Form doğrulama.** Binding ve türetilmiş doğrulama durumunu öğren. Boş isim, geçersiz sayı, sıfır/negatif tutar için açıklayıcı hata ekle. Türkçe virgüllü sayı girişini dene. **Çıktı:** Geçersiz veri kaydedilemiyor, kullanıcı sebebini görüyor.
- [ ] **Gün 5 — Tarih ve düzenleme.** `DatePicker`, sheet ve ekleme/düzenleme farkını öğren. Mevcut kaydı kimliğini koruyarak düzenle. **Çıktı:** Geçmiş tarihli harcama ekleme ve düzenleme çalışıyor.
- [ ] **Gün 6 — Hata yönetimi.** `throws`, `do/catch` ve kullanıcıya hata sunmayı öğren. Saklama hatalarının sessizce geçmesini kaldır. Testlerde gerçek `UserDefaults` yerine ayrı test alanı kullan. **Çıktı:** Bozuk kayıt senaryosu görünür hata veriyor; testler kullanıcı verisine dokunmuyor.
- [ ] **Gün 7 — Tekrar.** Ekle, düzenle, sil, kapat ve tekrar aç. **Çıktı:** İlk hafta kontrol listesi tamam; kalan sorunlar yazılı. Kendine anlat: Neden parayı `Double` yerine `Decimal` ile tutmak istiyorum?

## 2. hafta — Kalıcı veri ve sade mimari

- [ ] **Gün 8 — SwiftData temeli.** `@Model`, `ModelContainer`, `ModelContext` ve `@Query` öğren. Ayrı bir küçük örnekte kayıt ekleyip getir. **Çıktı:** Ana projeyi değiştirmeden çalışan bir saklama örneği.
- [ ] **Gün 9 — Saklama katmanı.** Örneği projeye uygula. Ekran, hesaplama ve kalıcı veri sorumluluklarını ayır. **Çıktı:** Harcamalar SwiftData ile saklanıyor; para birimi kodu kayıtta korunuyor.
- [ ] **Gün 10 — Eski veriyi taşı.** Veri geçişi ve işlemin tekrar çalışmasına dayanıklılığı öğren. Eski `Items` kayıtlarını içe aktar; başarı doğrulanmadan eski veriyi silme. **Çıktı:** Geçiş iki kez tetiklense de kayıtlar çoğalmıyor; bozuk veride kurtarma mümkün.
- [ ] **Gün 11 — Hesaplamalar.** Tarih aralığı, ay sınırları ve kategorilere gruplama öğren. Aylık toplam ve bütçe hesaplarını ekran kodundan çıkar. **Çıktı:** Önceki ayın harcaması bu ayın toplamına girmiyor; farklı para birimleri toplanmıyor.
- [ ] **Gün 12 — Anlamlı testler.** Swift Testing, bağımlılık verme ve bellek içi veri deposunu öğren. Ay sınırı, ondalıklı tutar, boş liste ve geçişte tekrar senaryolarını test et. **Çıktı:** Gerçek veri kullanmadan bu durumları doğrulayan testler.
- [ ] **Gün 13 — Servis arayüzleri.** Protocol ve dependency injection öğren. Satın alma, analitik ve hata takibi için küçük arayüzler ve sahte uygulamalar oluştur. **Çıktı:** Preview ve testler gerçek servis hesabı gerektirmeden açılıyor.
- [ ] **Gün 14 — Tekrar.** Dosyaları `App`, `Features`, `Core` altında düzenle; gereksiz soyutlamaları çıkar. **Çıktı:** README’de kısa mimari açıklaması. Kendine anlat: SwiftData ve UserDefaults hangi farklı ihtiyaçları karşılıyor?

## 3. hafta — Ürün tasarımı ve ana ekranlar

- [ ] **Gün 15 — Kullanıcı akışı.** Hedef kullanıcı ve tek ana problemi tanımla. Onboarding → ilk harcama → rapor → Pro akışını kağıtta çiz. **Çıktı:** İlk sürüm özellikleri ve ekran taslakları.
- [ ] **Gün 16 — Tasarım sistemi.** Renk, tipografi, boşluk, SF Symbols ve tekrar kullanılabilir bileşenleri öğren. **Çıktı:** Ortak kart, buton, tutar gösterimi ve boş durum bileşenleri.
- [ ] **Gün 17 — Ana sayfa.** SwiftUI yerleşimleri ve görsel hiyerarşiyi öğren. Aylık toplam, kalan bütçe ve son harcamaları göster. **Çıktı:** Gerçek veriye bağlı ana sayfa; boş veriyle de düzgün görünüyor.
- [ ] **Gün 18 — Harcama listesi.** Arama, sıralama ve filtrelemeyi öğren. Tarih ve kategori filtresi ekle. Filtrelenmiş listede silmeyi gerçek kayıt kimliği üzerinden yap. **Çıktı:** Arama sonucu silindiğinde doğru kayıt siliniyor.
- [ ] **Gün 19 — Harcama formu.** Klavye, focus ve form erişilebilirliğini öğren. Ekleme/düzenleme ekranını tasarım sistemine uyarla. **Çıktı:** Küçük ekranda ve klavye açıkken form tamamlanabiliyor.
- [ ] **Gün 20 — Grafikler.** Swift Charts ve veri görselleştirme temellerini öğren. Kategori dağılımı ve ay seçimi ekle. **Çıktı:** Grafikteki toplam ile listedeki toplam aynı; boş veri durumu açıklayıcı.
- [ ] **Gün 21 — Görsel kontrol.** Açık/koyu tema, büyük yazı ve VoiceOver ile temel akışı dene. **Çıktı:** Taşan metinler ve okunmayan kontrastlar düzeltilmiş; güncel ekran görüntüleri var.

## 4. hafta — Onboarding, settings ve bütçe

- [ ] **Gün 22 — Uygulama başlangıcı.** Launch screen ile uygulama içi yükleme ekranının farkını öğren. Başlangıç yönlendirmesini kur; yapay bekleme ekleme. **Çıktı:** İlk açılış onboarding’e, sonraki açılış ana ekrana gidiyor.
- [ ] **Gün 23 — Onboarding.** Kalıcı tercih ve sayfalı akış öğren. Üç kısa adım tasarla: fayda, para birimi, bütçe. **Çıktı:** İlerleme ve bitirme çalışıyor; isteğe bağlı bütçe adımı atlanabiliyor.
- [ ] **Gün 24 — Tercihlerin kalıcılığı.** `@AppStorage` ve varsayılan değerleri öğren. Onboarding tamamlanmasını ve tercihleri sakla. **Çıktı:** Uygulama tekrar açıldığında onboarding tekrarlanmıyor.
- [ ] **Gün 25 — Bütçe mantığı.** Kalan bütçe ve aşım durumunu modelle. Önceki aylara ait bütçeyi yanlışlıkla değiştirmeyen veri yapısı seç. **Çıktı:** Sıfır bütçe ve bütçe aşımı güvenli biçimde gösteriliyor.
- [ ] **Gün 26 — Settings.** Görünüm, para birimi bilgisi, destek, gizlilik ve abonelik yönetimi alanlarını ekle. Hazır olmayan bağlantıları yayın sürümünden önce tamamlama listesine yaz. **Çıktı:** Ayarlar kalıcı; para birimi değişimi mevcut veriyi yanlış etiketlemiyor.
- [ ] **Gün 27 — Veri kontrolü.** Silme onayı ve CSV formatı öğren. Tüm verileri silme ve CSV dışa aktarma geliştir; virgül, tırnak ve satır sonlarını doğru işle. **Çıktı:** Silme iptal edilebiliyor; dışa aktarılan dosya düzgün açılıyor.
- [ ] **Gün 28 — Tekrar.** Temiz kurulum ve mevcut veriyle güncelleme akışlarını ayrı ayrı dene. **Çıktı:** Onboarding + settings + bütçe uçtan uca çalışıyor. Kendine anlat: Tercih verisi ile harcama verisi neden ayrı?

## 5. hafta — Fiş taraması ve eşzamanlılık

- [ ] **Gün 29 — OCR temeli.** PhotosPicker, Vision, async/await ve MainActor öğren. Mevcut tarama kodunun iş yükünün nerede çalıştığını incele. **Çıktı:** Metin tanımayı UI’dan ayrı bir servise taşıma taslağı.
- [ ] **Gün 30 — Tarama servisi.** Görsel yükleme ve OCR’ı ekrandan ayır. Başarı, hata ve iptal sonuçlarını tanımla; ağır işi ana thread’i kilitlemeden yürüt. **Çıktı:** Tarama sırasında arayüz yanıt vermeye devam ediyor.
- [ ] **Gün 31 — Tutar ayrıştırma.** Regex ve yerelleştirilmiş sayı formatlarını öğren. `TOPLAM`, `TOTAL`, ondalık virgül/nokta ve birden çok tutarı ele al. **Çıktı:** Örnek fişlerde tutar adayları ve belirsizlik bilgisi üretiliyor.
- [ ] **Gün 32 — Mağaza ve tarih.** Metinden alan çıkarmanın sınırlarını öğren. Mağaza/tarih önerisi ekle; belirsiz alanı otomatik kesinleştirme. **Çıktı:** Eksik tarih veya anlaşılmayan metin taramayı tamamen bozmuyor.
- [ ] **Gün 33 — Kullanıcı onayı.** OCR sonucunu düzenlenebilir forma aktar. Kaydetmeden önce kullanıcıya doğrulat. **Çıktı:** Yanlış tanınan tutar düzeltilebiliyor; tarama kendiliğinden harcama kaydetmiyor.
- [ ] **Gün 34 — Dayanıklılık.** Task iptali ve eski sonuçların yeni isteği ezmesini önlemeyi öğren. Art arda fotoğraf seçme, ekranı kapatma ve metinsiz görsel durumlarını dene. Fiş metnini konsola yazmayı kaldır. **Çıktı:** Loading her durumda bitiyor; eski tarama yeni formu bozmuyor.
- [ ] **Gün 35 — Tekrar.** Kişisel bilgi içermeyen 10–15 örnek fişle dene. **Çıktı:** Hangi formatların desteklendiği ve nerede manuel düzeltme gerektiği yazılı. Kendine anlat: OCR ile anlamlı alan ayrıştırma arasındaki fark ne?

## 6. hafta — Adapty ve gerçek Pro erişimi

- [ ] **Gün 36 — StoreKit kavramları.** Product, transaction, subscription, entitlement/access level ve restore kavramlarını öğren. Tek seferlik Pro ile aboneliği karşılaştır; fiyat ve model kararını yaz. **Çıktı:** Ürün kimlikleri, `pro` erişim seviyesi ve ücretsiz/Pro sınırları belli.
- [ ] **Gün 37 — Hesap ve ürün kurulumu.** Adapty hesabı/projesi aç; gerçek mağaza testleri için Apple Developer ve App Store Connect gereksinimlerini tamamla. Ürünleri, access level ve paywall placement’ını eşleştir. **Çıktı:** Yapılandırma kontrol listesi tamam. Hesap onayı bekliyorsa mock geliştirmeye devam et; gerçek satın alma doğrulamasını tamamlanmış sayma.
- [ ] **Gün 38 — SDK kurulumu.** Swift Package Manager ve Adapty başlangıç yapılandırmasını öğren. SDK’yı satın alma servisinin arkasına bağla. **Çıktı:** Ürünler servisten geliyor; yükleme hatasında anlaşılır durum gösteriliyor.
- [ ] **Gün 39 — Paywall.** Adapty paywall yapılandırması ve ürün fiyatı gösterimini öğren. Avantajlar, yerelleştirilmiş fiyat, satın alma, kapatma ve restore ekle. Abonelikse süre/yenileme ve koşulları belirt. **Çıktı:** Fiyatlar elle yazılmıyor; ürün yüklenmediyse satın alma butonu yanlış çalışmıyor.
- [ ] **Gün 40 — Satın alma ve erişim.** SDK sonucunu ve aktif access level’ı işle. Başarılı, iptal edilen, bekleyen ve başarısız işlemleri ayır. **Çıktı:** Pro yalnızca doğrulanmış erişimle açılıyor; sadece yerel bir boolean’a güvenilmiyor.
- [ ] **Gün 41 — Restore ve yaşam döngüsü.** Geri yükleme, uygulama açılışında erişim yenileme ve abonelik yönetimini öğren. **Çıktı:** Yeniden kurulum sonrası erişim geri geliyor; süre bitimi ve çevrimdışı davranış tanımlı.
- [ ] **Gün 42 — Satın alma doğrulaması.** Yerel StoreKit testlerinin ve Sandbox/TestFlight’ın farkını öğren. Gerçek Adapty bağlantısıyla satın alma/restore durumlarını dene. **Çıktı:** Test matrisi ve panel kanıtı; doğrulanmayan durumlar açıkça listelenmiş.

## 7. hafta — Amplitude ve Firebase Crashlytics

- [ ] **Gün 43 — Event tasarımı.** Event, property, user ID ve funnel öğren. `onboarding_completed`, `expense_created`, `receipt_scan_completed`, `paywall_viewed` gibi olayları tetiklenme noktalarıyla belgeleyerek seç. **Çıktı:** `EVENTS.md`; fiş metni, açıklama ve fotoğraf gibi hassas içerikler event’lere dahil değil.
- [ ] **Gün 44 — Amplitude kurulumu.** Free planında proje aç, Swift SDK’yı analitik servisine bağla. Geliştirme ve üretim verilerini ayrı tut. **Çıktı:** Bir test olayı doğru projede görülüyor; offline olayların gönderilmesi kontrol edilmiş.
- [ ] **Gün 45 — Event doğruluğu.** Olayları kullanıcı eyleminin doğru noktasında gönder. View tekrar çizildiğinde aynı olayın çoğalmamasını kontrol et. Adapty’den gelecek satın alma olaylarıyla uygulamadan gelenleri çakıştırma. **Çıktı:** Her test eylemi beklenen sayıda event üretiyor.
- [ ] **Gün 46 — Analiz paneli.** Funnel ve retention mantığını öğren. Onboarding → ilk harcama → paywall → satın alma hunisini kur. **Çıktı:** Test kullanıcı akışı panelde izlenebiliyor; küçük örneklemden kesin ürün sonucu çıkarılmıyor.
- [ ] **Gün 47 — Crashlytics kurulumu.** Firebase Spark projesi aç, iOS uygulamasını kaydet, SDK ve Xcode sembol yükleme adımlarını resmi rehbere göre kur. **Çıktı:** Uygulama Firebase’e bağlı; Crashlytics için ücretli depolama/veritabanı eklenmemiş.
- [ ] **Gün 48 — Crash ve hata doğrulama.** Fatal crash ile non-fatal hata farkını öğren. Debugger bağlı olmadan kontrollü crash üret, uygulamayı yeniden aç; yakalanan bir hatayı da raporla. **Çıktı:** Panelde okunabilir stack trace ve doğru sürüm var; test crash kodu kaldırılmış.
- [ ] **Gün 49 — Gizlilik ve tekrar.** Toplanan veri listesini ve SDK’ların veri davranışlarını incele. Kimlik kullanımını, gerekiyorsa izin akışını ve gizlilik açıklamalarını uyumlu hale getir. **Çıktı:** Amplitude, Adapty ve Crashlytics panellerinde doğrulanmış örnekler; finansal içerik loglarda yok.

## 8. hafta — Portföy, TestFlight ve yayın

- [ ] **Gün 50 — Kalite kontrolü.** Gerçek cihazda temiz kurulum, güncelleme, offline kullanım, OCR hatası ve satın alma durumlarını dene. **Çıktı:** Önem derecesine göre hata listesi; veri kaybı ve satın alma sorunları öncelikli çözülmüş.
- [ ] **Gün 51 — Erişilebilirlik ve dil.** VoiceOver, Dynamic Type, koyu tema, Türkçe/İngilizce ve tutar/tarih formatlarını kontrol et. **Çıktı:** Ana akışlar iki dilde ve büyük yazıda kullanılabilir.
- [ ] **Gün 52 — GitHub teslimi.** README, ekran görüntüleri, kısa demo, mimari, kurulum, örnek yapılandırma ve test adımlarını yaz. Depoda gizli anahtar/kişisel veri kontrolü yap. **Çıktı:** Projeyi başka biri talimatlarla açabiliyor; servis hesabı olmadan preview/demo yolu belli.
- [ ] **Gün 53 — Mağaza hazırlığı.** İkon, ekran görüntüleri, açıklama, destek/gizlilik sayfaları ve kullanım koşullarını tamamla. App Privacy yanıtlarını gerçek SDK davranışına göre doldur; üçüncü taraf privacy manifest ve required-reason API durumlarını incele. **Çıktı:** İşleyen bağlantılar ve doğru mağaza metinleri.
- [ ] **Gün 54 — TestFlight.** Archive, imzalama ve build yükleme öğren. Birkaç kişiye test senaryosu ver: ilk harcama, fiş, Pro ve restore. Dış test için gereken Apple onayını hesaba kat. **Çıktı:** Dağıtılabilir build ve kaydedilmiş geri bildirim.
- [ ] **Gün 55 — Yayın adayı.** TestFlight geri bildirimindeki önemli sorunları düzelt. Sürüm/build numarası, üretim servis yapılandırması, ürün durumu ve inceleme notlarını kontrol et. **Çıktı:** Yayın adayı build; test crash/debug menüsü yok, temel kontroller başarılı.
- [ ] **Gün 56 — Başvuru ve değerlendirme.** Hazırsa App Store incelemesine gönder; hazır değilse engelleri açıkça yaz ve tamamla. Öğrendiklerini, mimari kararları ve sonraki sürüm hedeflerini belgeleyerek GitHub’a ekle. **Çıktı:** Başvuru veya somut eksik listesi. Onay sonrası README’ye mağaza bağlantısı ekle.

## Tamamlandı demek için

- [ ] Harcama verileri doğru ve kalıcı; eski kayıtlar kaybolmuyor.
- [ ] Onboarding, launch screen, settings ve paywall tamam.
- [ ] Fişten bilgiler öneriliyor, kullanıcı onayıyla kaydediliyor.
- [ ] Satın alma ve restore Adapty üzerinden doğrulandı.
- [ ] Event’ler Amplitude’da doğru sayıda görülüyor; funnel hazır.
- [ ] Crash/non-fatal hata Crashlytics’te okunabilir biçimde görülüyor.
- [ ] Kritik testler ve gerçek cihaz kontrolü başarılı.
- [ ] GitHub README, görseller, demo ve kurulum adımları hazır.
- [ ] Gizlilik/destek bağlantıları ve App Store bilgileri tamam.
- [ ] App Store başvurusu yapıldı; yayın durumu ayrıca takip ediliyor.

## Resmi kaynaklar ve maliyet notu

Kurulum gününde güncel dokümanı takip et; SDK sürümleri, fiyatlar ve mağaza gereksinimleri değişebilir.

- [SwiftUI](https://developer.apple.com/documentation/swiftui), [SwiftData](https://developer.apple.com/documentation/swiftdata), [Vision](https://developer.apple.com/documentation/vision), [Swift Charts](https://developer.apple.com/documentation/charts).
- [Adapty iOS kurulumu](https://adapty.io/docs/sdk-installation-ios) ve [fiyatlandırması](https://adapty.io/pricing/). 1 Ekim 2026 kontrolünde takip edilen gelir son 30 günde 5.000 USD altında kalırken ücretsiz; eşik aşılınca aylık takip edilen gelirin %1’i. Gelir platform komisyonu öncesi ölçülür; ek ürünlerin ayrı ücretleri olabilir.
- [Amplitude Swift SDK](https://www.amplitude.com/docs/sdks/analytics/ios/ios-swift-sdk) ve [fiyatlandırması](https://www.amplitude.com/pricing). 1 Ekim 2026 kontrolünde Free planı aylık 2 milyon event, kredi kartı ve süre sınırı olmadan sunuluyor.
- [Crashlytics iOS başlangıç rehberi](https://firebase.google.com/docs/crashlytics/get-started?platform=ios) ve [Firebase fiyatlandırması](https://firebase.google.com/pricing). Crashlytics ücretsiz; başlangıçta Spark planı yeterli.
- [Apple üyelik bilgisi](https://developer.apple.com/support/compare-memberships/), [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/) ve [abonelik rehberi](https://developer.apple.com/app-store/subscriptions/). App Store dağıtımı için üyelik, servislerden ayrı bir maliyettir; yıllık 99 USD veya desteklenen yerel para birimindeki karşılığı.

## Günlük not şablonu

```text
Gün:
Bugün öğrendiğim:
Yaptığım değişiklik ve nedeni:
Nasıl doğruladım:
Takıldığım konu:
Sonraki adım:
Commit:
```
