# iExpense — Uygulama turu ve ilk yayın

**16 Kasım 2026 · Sürüm 1.0 · Build 1 · iOS/iPadOS 26.5 ve sonrası**

Uygulama kodu ve üç SDK ile alınan imzasız iOS Release derlemesi doğrulandı. Model, saklama, ay filtresi, tutar girişi, fiş tutarı ayrıştırma ve CSV için dokuz birim testi hem macOS üzerinde hem de iPhone 18 Pro / iOS 27 Simulator üzerinde projenin iOS test hedefinde geçti. Ekran görüntüleri Simulator’dan alındı. Uçtan uca arayüz testi, fiziksel cihaz testi ve canlı servis doğrulaması ayrı işlerdir. Yükleme yapılmadı.

## 1. Ekran turu

![iPhone Simulator: karşılama, Spending açık ve koyu tema](demo/ekran-turu.png)

Görüntüler iPhone 18 Pro / iOS 27 Simulator üzerinde uygulamadan alındı. Harcamalar ve bütçe sentetik demo verileridir. [Karşılama](demo/01-welcome.png) · [Spending](demo/02-spending.png) · [Koyu tema](demo/03-spending-dark.png). Bunlar demo ekranları; mağaza yüklemesinde Apple’ın istediği cihaz boyutlarını ayrıca kontrol et.

| Ekran | Nereden açılır? | Ne yapabilirsin? |
|---|---|---|
| Karşılama | İlk açılışta, ya da Settings → Show Welcome Guide | Üç temel özelliği gör; Get Started ile geç. Tercih sonraki açılışa saklanır. |
| Spending | Ana sekme | Önceki/sonraki aya geç, toplamı ve günlük grafiği gör. Birden çok para birimi varsa kartın para birimini değiştir. Arama yalnızca o ayın listesini süzer; ay toplamını değiştirmez. |
| Yeni harcama | Spending → `+` | Ad, kategori, tutar, döviz ve gün seç. Boş veya geçersiz girişte Save çalışmaz; formda görünen sayı doğrulanır. |
| Fiş fotoğrafı | Harcama formu → Read Receipt Photo | Galeriden örnek fiş seç. Metin cihazda okunur; tek bir belirgin toplam bulunursa öneri gösterilir. Öneriyi kabul etsen de para birimini kontrol edip Save'e ayrıca basarsın. |
| Düzenle veya sil | Spending → satıra dokun veya satırı kaydır | Düzenleme aynı kaydı değiştirir. Silme kayıt kimliğini kullanır; arama açıkken başka bir kayıt silinmemeli. |
| Bütçe | Settings → Monthly Budget | Bir para birimi ve pozitif limit seç. Spending, bu ay için yalnız seçilen para biriminin bütçesini gösterir. |
| Veri ve gizlilik | Settings | Bütün ayları ücretsiz JSON olarak dışa aktar. Gizlilik bilgisine ve karşılama ekranına dön. |
| Pro ve isteğe bağlı raporlama | Settings, servisler yapılandırıldıktan sonra | Pro tek seferlik satın alma ile CSV açar. Analytics ve Crash Reports ayrı izinlerle etkinleştirilir. Ayar yoksa ilgili kontroller gizli kalır. |

## 2. Kodda ne değişti?

- `SpendingView.swift`: sistem sekmeleri, özet kartı, Swift Charts, arama, bütçe, tarih aralığı ve kayıt kimliğiyle silme. Ay hesabı Foundation `Calendar` ile yapılır; aynı ay adı farklı yılları birbirine karıştırmaz. Toplamlar para birimine göre ayrıdır; kur dönüşümü yoktur.
- `AddView.swift`, `MoneyInput.swift`: formda tutarın ham metnini kontrol ediyoruz. Örneğin geçerli `12,50`yi geçersiz bir metne çevirirsen eski `12,50` sessizce kaydedilmez. Ondalık ayırıcı cihazın bölge ayarına göre yorumlanır.
- `ReceiptReader.swift`, `ReceiptTotal.swift`: Vision fotoğraftan metin okur. Ayrı bir kod, `TOPLAM` veya `TOTAL` gibi etiketli satırları yorumlar. Belirsizse uygulama tutarı tahmin etmek zorunda değildir; fotoğraf ve ham metin forma bağlıdır.
- `ContentView.swift`: `ExpenseItem` tek kaydı, `Expenses` ortak listeyi taşır. Eski JSON alanları için uyumluluk kuralları korunur. UserDefaults verisi okunamazsa hata gösterilir ve veri üzerine yazılmaz. Uygulama hesabı ve bulut senkronizasyonu yoktur.
- `SettingsView.swift`, `ExpenseCSV.swift`: bütçe, JSON/CSV dışa aktarma, gizlilik ve onboarding. CSV'de girilen isimler, tablo uygulamalarının bunları yanlışlıkla formül gibi çalıştırmaması için özel işlenir.
- `AppServices.swift`, `ProView.swift`: Adapty ürün akışı ve erişim kontrolü, mağazadan gelen gerçek fiyat ve restore; Amplitude olayları ve Crashlytics. Olaylara harcama açıklaması, tutar veya fiş içeriği gönderilmez. Otomatik crash raporu başlangıçta kapalıdır.
- Xcode yapılandırması: özgün AppIcon, sistem renkleri, SDK sürüm kilidi ve `PrivacyInfo.xcprivacy`. Gizlilik manifesti, uygulama paketindeki teknik beyandır; herkese açık gizlilik politikası veya mağazadaki gizlilik yanıtları yerine geçmez.

## 3. İlk yapacağın iş: iPhone'da çalıştır

1. `iExpense.xcodeproj` dosyasını Xcode'da aç. Swift Package Manager paketleri çözümleyene kadar bekle.
2. **Xcode → Settings → Accounts** içinden Apple hesabını ekle. Projede **TARGETS → iExpense → Signing & Capabilities** altında **Automatically manage signing** seçili olsun ve **Team** alanında kendi takımını seç. Takım seçmek, Xcode'un uygulamayı senin geliştirici kimliğinle imzalamasını sağlar.
3. Mevcut Bundle ID **`borakulak.iExpense`**. Team bu kimliği kullanabiliyorsa olduğu gibi bırak. Değişmesi gerekirse App Store Connect, Firebase ve Adapty tarafında da aynı yeni kimliği kullan. Bundle ID değişirse iOS bunu ayrı uygulama sayar; mevcut kurulumun yerel kayıtları otomatik taşınmaz.
4. iPhone'u bağla, gerekirse iki cihazı eşleştir ve telefon isterse Developer Mode'u aç. Xcode'un üst çubuğunda **iExpense** şemasıyla iPhone'u seç; **⌘R**'ye bas. Telefon iOS 26.5 veya daha yeni olmalı. [Apple — dağıtıma hazırlık](https://developer.apple.com/documentation/xcode/preparing-your-app-for-distribution) · [Bağlı cihazlarda çalıştırma](https://developer.apple.com/documentation/xcode/distributing-your-app-to-registered-devices/).

**Bu aşamada servis anahtarı gerekmiyor.** Önce gerçek ekranda yerel özelliklerin doğru çalıştığını gör.

## 4. On dakikalık cihaz demosu

Örnek verileri kendi kayıtlarınla karıştırmamak için boş bir test kurulumunu veya ayrı test cihazını tercih et. Mevcut kayıtları silerek başlamak zorunda değilsin.

- [ ] Get Started ile geç ve Spending/Settings sekmeleri arasında dolaş.
- [ ] `Coffee`, `120 TRY` ekle. Sonra aynı aya `Lunch`, `12 USD` ekle. Kartta TRY ve USD'yi ayrı ayrı gör.
- [ ] Önceki aya `Metro`, `25 TRY` ekle. Bu aya dön ve `Coffee` ara. Bunu örnek olarak silersen önceki aydaki `Metro` yerinde kalmalı.
- [ ] Bir kaydı düzenle ve aynı satırın güncellendiğini, çoğalmadığını doğrula. Formu Cancel ile kapatıp kaydın değişmediğini kontrol et.
- [ ] Örnek bir fiş fotoğrafı seç. Metni, öneriyi ve elle girişin hâlâ mümkün olduğunu kontrol et.
- [ ] Settings'te TRY bütçesi gir; USD kayıtlarının o bütçeyi etkilemediğini gör. JSON dışa aktarmayı dene.
- [ ] Uygulamayı kapatıp aç. Kayıtlar ve bütçe durmalı. Ana ekranı açık/koyu görünümde, büyük yazıyla ve desteklenen iPad'de kontrol et.

## 5. App Store Connect ve son sürüm ayarları

1. Apple Developer Program takımında [App Store Connect](https://appstoreconnect.apple.com/)'e gir. **Apps → `+` → New App**: iOS, mağaza adı uygunsa iExpense, İngilizce arayüz için birincil dil English, Xcode ile aynı Bundle ID ve bir iç SKU (ör. `iexpense-ios-001`). Hesap sahibi için bekleyen sözleşme varsa önce o tamamlanmalı. [Apple — yeni uygulama kaydı](https://developer.apple.com/help/app-store-connect/create-an-app-record/add-a-new-app).
2. İlk yerel TestFlight denemesi için SDK yapılandırması zorunlu değildir. **Pro dahil son sürüm** için App Store Connect'te `Non-Consumable` ürünü aç, Adapty panelinde `pro` erişim seviyesine ve bir placement'a bağla. Ardından [servis rehberindeki](SERVIS_KURULUMU.md) örnek plist ile Adapty ve Amplitude değerlerini, Firebase için indirilen `GoogleService-Info.plist` dosyasını ekle. Secret key ve servis hesabı anahtarlarını projeye koyma.
3. Gerçek destek, gizlilik ve Pro için kullanım koşulları URL'lerini tamamla. Gizlilik taslağı `PRIVACY.md` içinde. Yayınlanan metni ve App Store Connect yanıtlarını imzalı son derlemenin etkin servislerine ve SDK'larına göre kontrol et.

## 6. Arşiv → TestFlight → App Review

1. Xcode'da fiziksel/arm64 iOS cihaz hedefini seç; **Product → Archive** çalıştır. Organizer'dan oluşturulan arşivi aç. İlk yükleme için `1.0 (1)` boşsa kullanılabilir; aynı sürüme yeni yüklemede build numarasını artır.
2. Organizer → **Distribute App → TestFlight & App Store** ile doğrula/yükle. Aynı derlemeyi mağazada kullanmak istiyorsan **TestFlight Internal Only** seçme. App Store Connect → TestFlight'ta Apple derlemeyi işleyince kendi hesabını iç test grubuna ekle ve TestFlight uygulamasından kur. [Apple — dağıtım](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases/).
3. Yapılandırılmış build'de satın alma/restore ile CSV erişimini, Amplitude olaylarını ve Crashlytics raporu ile sembolleri doğrula. Son politika, destek adresi, ekran görüntüleri, yaş derecelendirmesi, ihracat uygunluğu ve mağaza metinlerini ekle. Uygulama iPad'i de hedeflediği için [Apple'ın gerekli iPhone ve iPad görüntü boyutlarına](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications) göre gerçek uygulama görüntüsü kullan.
4. Review için son build'i seç. Pro dahilse ilk non-consumable ürünü yeni app sürümüyle **aynı inceleme gönderimine** ekle. Ekranların nasıl açıldığını review notuna yaz. Ayrıntılar: [teslim kontrol listesi](APP_STORE_TESLIM.md) ve [Apple — ilk uygulama içi satın alma gönderimi](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-in-app-purchase).
