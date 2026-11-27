# iExpense — App Store teslimi

## Sürüm kapsamı

Sürüm adayı: hesap gerektirmeyen harcama takibi, aylık filtre, arama, para birimine göre özet ve günlük grafik, aylık bütçe, cihazda fiş fotoğrafı okuma, karşılama, ayarlar ve JSON dışa aktarma. Fişteki tutar yalnızca öneridir; para birimi ve kayıt kullanıcı tarafından onaylanır. Farklı para birimleri toplanmaz.

Adapty ile Pro satın alma/geri yükleme ve CSV kilidi, Amplitude olayları ve Firebase Crashlytics kodu uygulama hedefine bağlandı. Servislerin açılması ve doğrulanması için [üretim yapılandırması](SERVIS_KURULUMU.md) gerekir. Servisleri kapalı tutan ilk TestFlight denemesinde imzalama ve App Store Connect uygulama kaydı yeterli başlangıç adımlarıdır. Pro'yu deneyeceğin build için gerçek mağaza ürünü ve yapılandırma, App Store gönderimi için yayın URL'leri de gerekir. Gizlilik metnini ve App Store Connect yanıtlarını arşivdeki uygulama ve SDK'lara göre doğrula.

Arayüz; standart TabView, NavigationStack, List, Form, Menu ve araç çubuklarını kullanır. Özet kartı ve rengi iExpense'e özgüdür; sistem yazı boyutu, açık/koyu görünüm ve erişilebilirlik kontrolleri cihaz doğrulama listesinde yer alır. [Apple HIG — Layout](https://developer.apple.com/design/human-interface-guidelines/layout).

## App Store Connect metin taslağı

- **Görünen ad:** iExpense (uygunluğu App Store Connect'te kontrol et)
- **Alt başlık:** Monthly Expense Tracker
- **Kategori önerisi:** Finance
- **Açıklama:** Track everyday expenses without creating an account. Browse your spending month by month, keep totals separate by currency, and use on-device text recognition to read a receipt photo. Export your expense history as a JSON file when you need a copy.
- **Anahtar kelime önerisi:** expenses,spending,receipt,finance,currency,monthly,offline
- **Review notu:** No login is required. On first launch tap Get Started. Tap + to add an expense, tap a row to edit, and swipe a row to delete. Use the month arrows to browse history. Receipt recognition is optional and uses a photo you select. Search within the current month and advanced settings are available. JSON export and privacy information are under Settings. If a Pro product is included with this submission, test buying and restoring the one-time CSV export unlock from Settings.

## Asıl teslimden önce

- [ ] Xcode'da Apple Developer Team seç; bundle kimliğinin takıma kayıtlı olduğunu doğrula.
- [ ] İmzalı arşiv oluştur. Organizer'da Validate App çalıştır ve TestFlight'a yükle.
- [ ] Fiziksel cihazda ilk açılış, ekleme, düzenleme, ay geçişi, filtrede silme, fotoğraf seçimi ve dışa aktarmayı dene.
- [ ] Fiş için okunur ve okunamayan örnek fotoğraf dene; işlem iptalinde formun çalıştığını kontrol et.
- [ ] iPhone ve iPad'de açık/koyu tema, büyük yazı ve VoiceOver ile ana akışı kontrol et. Mevcut hedef ikisini de destekliyor.
- [ ] Gerçek ekran görüntülerini örnek harcamalarla çek. Desteklenen cihaz sınıfları için güncel [Apple ekran görüntüsü gereksinimlerini](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications) uygula.
- [ ] Gizlilik ve destek sayfalarını herkese açık URL'lerde yayınla; destek sayfasında gerçek bir iletişim adresi olsun. Gizlilik metni [repo kökündeki taslakta](../PRIVACY.md). Uygulama içinde gizlilik metni de var. [Apple App Review](https://developer.apple.com/app-store/review/) ve [App Privacy](https://developer.apple.com/app-store/app-privacy-details/) gereksinimlerini son build'e göre doldur.
- [ ] App Store Connect'te yaş derecelendirmesi, gizlilik yanıtları, ihracat uygunluğu soruları, fiyat/dağıtım ve inceleme bilgilerini gerçek build ile eşleştir.
- [ ] TestFlight geri bildirimlerinden sonra doğru build ve ekran görüntüleriyle incelemeye gönder.

`PrivacyInfo.xcprivacy`, uygulamanın kendi yerel saklama alanı için UserDefaults kullanımını bildirir. Bu manifest, App Store Connect'teki gizlilik yanıtlarından ve herkese açık gizlilik politikasından ayrı bir dosyadır. [Apple — Privacy manifest](https://developer.apple.com/documentation/bundleresources/privacy-manifest-files).

İlk telefon denemesinden gönderime kadar menü adları ve ekran turu: [Uygulama ve yayın rehberi](IEXPENSE_YAYIN_REHBERI.md).

## Önceki yerel adayın doğrulaması — 15 Kasım 2026

- Xcode ile iOS cihaz hedefinde **Release derlemesi geçti**, kod imzalama kapalıydı.
- Oluşan uygulama paketinde AppIcon ve geçerli `PrivacyInfo.xcprivacy` doğrulandı.
- Projedeki yedi test, aynı model ve test kaynaklarıyla oluşturulan geçici macOS Swift paketinde geçti. Buna farklı yıl filtresi, kimlikle silme, para birimlerinin ayrılması, bozuk verinin korunması ve fiş tutarı ayrıştırması dahil.
- Xcode, bu Mac'teki CoreSimulator bileşenini eski bulduğu için iOS Simulator testleri ve ekran görüntüleri doğrulanamadı. Vision'ın fotoğraftan metin okuması ve dışa aktarma arayüzü cihazda denenmeli.
- Bir App Store arşivi imzalanmadı; TestFlight veya App Store'a yükleme yapılmadı.

## Son sürüm adayının doğrulaması — 15 Kasım 2026

- Üç SDK, sabitlenmiş paket sürümleriyle iOS cihaz hedefinde imzasız Release derlemesine dahil edildi. Derleme başarılı.
- Son uygulama paketindeki tüm gizlilik plist'leri sözdizimi denetiminden geçti. Crashlytics otomatik toplama anahtarının paket içinde Boolean `false` olduğu doğrulandı. Bu kontroller, App Store Connect'in arşivi kabul edeceğini veya tüm gizlilik beyanlarının hazır olduğunu göstermez.
- Aynı model ve test kaynaklarıyla geçici macOS Swift paketinde dokuz test geçti. Yeni testler yerel ondalık girişini ve CSV hücre kaçışını da kapsıyor.
- Bu Mac'te Xcode ve CoreSimulator sürümleri uyumsuz; ekranlar iOS'ta görüntülenip görsel olarak doğrulanmadı. Fiziksel cihaz/TestFlight kontrolü, gerçek test satın alması, servis panelleri ve mağaza ekran görüntüleri açık.
- İmzalama takımı, canlı servis yapılandırması ve yayın adresleri girilmedi. Yükleme yapılmadı.

## 16 Kasım 2026 eki

Önceki Simulator engeli bu turda tekrarlanmadı. Güncel uygulama iPhone 18 Pro / iOS 27 Simulator için derlendi, açıldı ve ayrı demo cihazında sentetik verilerle karşılama ile açık/koyu Spending ekranları kaydedildi. iOS test hedefinde dokuz birim testi geçti. [Demo ve yayın rehberi](IEXPENSE_YAYIN_REHBERI.md). Fiziksel cihaz, uçtan uca arayüz, canlı SDK ve mağaza teslimi kontrolleri açık.
