# iExpense — Üretim servislerini bağlama

SDK'lar Xcode uygulama hedefinde sabitlenmiştir: **Adapty 4.4.0**, **Amplitude Swift 1.20.0**, **Firebase 13.2.0** (Core ve Crashlytics). Hizmet ayarları bulunmayan kopyada temel uygulama çalışır; satın alma, telemetri ve ilgili ayarlar gösterilmez. Gerçek proje ve cihaz olmadan bir servis paneline veri gittiği veya satın almanın çalıştığı varsayılmaz.

## Yapılandırma dosyaları

1. [Örnek plist'i](config/iExpenseServices.example.plist) `iExpense/iExpenseServices.plist` olarak kopyala. Boş değerler ilgili servisleri devre dışı bırakır. Xcode uygulama hedefindeki klasör senkronizedir; arşivde plist'in uygulama kaynaklarına kopyalandığını kontrol et.
2. Herkese açık gerçek HTTPS destek, gizlilik ve kullanım koşulları adreslerini gir. Pro, gizlilik ve koşullar adresleri olmadan açılmaz.
3. Firebase'in ilgili iOS uygulamasından indirdiğin `GoogleService-Info.plist` dosyasını `iExpense/` içine koy. Uygulama paket kimliği Firebase kaydıyla aynı olmalı. `iExpenseServices.plist` ve `GoogleService-Info.plist` Git'ten hariç bırakılmıştır. İstemci yapılandırmaları uygulama paketine girer; **Adapty Secret Key, App Store Connect özel anahtarı veya Firebase servis hesabı anahtarı** buraya konmaz.

## Adapty ve App Store Connect

- İlk Pro ürününün türü **Non-Consumable**: bir defalık satın alma. Pro, CSV dışa aktarmayı açar; JSON her zaman ücretsizdir.
- App Store Connect'teki ürünü Adapty'ye bağla. Erişim seviyesinin adı `pro` olmalı. Ürünü Adapty'deki bir Flow'a ekle, yayına al ve Settings için bir placement oluştur. Placement kimliğini `AdaptyPlacementID`, SDK anahtarını `AdaptyPublicSDKKey` olarak gir. Kod yalnızca mağazanın non-consumable olarak döndürdüğü ürünleri gösterir ve fiyatı StoreKit'ten alır.
- Sandbox/TestFlight'ta fiyat, iptal, bekleyen işlem, başarılı satın alma ve yeniden kurulumdan sonra geri yüklemeyi dene. CSV açılmadan önce `pro` erişiminin etkin olduğunu, başarısız veya iptal edilen işlemde açılmadığını doğrula.
- [Adapty iOS kurulumu](https://adapty.io/docs/sdk-installation-ios), [özel paywall ve ürünler](https://adapty.io/docs/fetch-paywalls-and-products) ve [geri yükleme](https://adapty.io/docs/restore-purchase).

## Amplitude

- Amplitude istemci proje anahtarını `AmplitudeAPIKey` olarak gir. Bu yapılandırma SDK'nın varsayılan US sunucusunu kullanır; anahtar o bölgedeki projeye ait olmalı.
- Ayarlar → Improve iExpense → Share Usage Analytics ile açıkça katıl. Otomatik yakalama ve SDK diagnostics kapalıdır. Event'lere ad, tutar, para birimi, kayıt kimliği, fotoğraf veya fiş metni eklenmez.
- Test projesinde `expense_created`, `expense_edited`, başarılı `receipt_scan_completed` ve yapılandırıldıktan sonra `paywall_viewed` ile `purchase_completed` olaylarını kontrol et. `onboarding_completed` yalnızca olay anında analitik zaten etkinse gönderilir; daha önceki olaylar sonradan üretilmez. İzni kapatınca yeni olay gitmediğini doğrula. [Amplitude iOS SDK](https://www.amplitude.com/docs/sdks/analytics/ios/ios-swift-sdk/reference).

## Firebase Crashlytics

- Firebase'de aynı bundle ID ile iOS uygulamasını kaydet. Google Analytics bu entegrasyonun parçası değildir.
- İlk durumda otomatik rapor toplama kapalıdır. Ayarlar → Share Crash Reports ile isteğe bağlı açılır. Opt-out'un tamamlanması için uygulamayı yeniden aç. Cihazda fiş okumayı başarısız kılan bir örnekte Crashlytics'e yalnız sabit kategori ve kodla rapor gidip gitmediğini kontrol et.
- Release arşivindeki dSYM'i Firebase'in [sembol yükleme talimatlarıyla](https://firebase.google.com/docs/crashlytics/ios/get-deobfuscated-reports) yükle. Sandbox cihazda [Firebase'in test crash akışını](https://firebase.google.com/docs/crashlytics/ios/test-implementation) doğrula. Üretim uygulamasında test crash butonu yok.
- App Store Connect gizlilik yanıtlarını ve yayınlanacak politikayı **imzalı son arşivdeki SDK'lar ve etkin servis ayarlarına göre** tamamla. Firebase plist'ini eklememek tek başına SDK'yı arşivden çıkarmaz; Xcode'dan Privacy Report üretip bileşen manifestlerini kontrol et.
