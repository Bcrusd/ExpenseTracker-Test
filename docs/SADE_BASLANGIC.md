# GitHub Project 7 temeli

Kullanıcının gönderdiği kaynak doğrudan indirildi:
https://github.com/twostraws/HackingWithSwift/tree/main/SwiftUI/project7

İndirilen kaynak dizinin Git tree kimliği: `5fe743ea9348d1d11499734675fec2e2d0666f49`.

## Dosyalar

- `iExpense/ContentView.swift`: ExpenseItem modeli, Expenses sınıfı ve liste ekranı.
- `iExpense/AddView.swift`: Business/Personal seçimi, isim ve USD tutarı, Save.
- `iExpense/iExpenseApp.swift`: uygulamanın giriş noktası.

AddView ve iExpenseApp kaynakla birebir aynıdır. ContentView'da tek değişiklik, UserDefaults anahtarının iki yerde `Items` yerine `Project7Items` olmasıdır. Böylece tarih içeren önceki kayıtlar yeni model tarafından okunup eksik alanlarla tekrar yazılmaz. Uygulama ilk açılışta boş görünür; önceki `Items` alanı silinmedi veya değiştirilmedi. Eski kayıtları yeni sürüme taşıma henüz uygulanmadı.

Ayrı ExpenseItems.swift ve Expenses.swift kaldırıldı; kaynak projede bu tipler ContentView içinde ve model adı tekil `ExpenseItem`. Mevcut Xcode proje ayarları, asset'ler ve bundle identifier korundu. Kaynak lisansı THIRD_PARTY_NOTICES.md içinde.

Önceki kod yedeği: `docs/backups/github-project7-oncesi.zip`. ZIP içinde gerçek cihaz UserDefaults verisi bulunmaz; eski kayıtlar cihazdaki `Items` alanında kalır.

## Öğrenme ve task

IEXP-001 önceki kodun incelemesidir ve tarihsel kayıt olarak tutulur. IEXP-002A, kısa bir kaynak kod okuma adımından sonra devam eder: önce ContentView'daki ExpenseItem/Expenses ve AddView'daki Save'i bul. Bu sürümde tarih, OCR, aylık toplam, para birimi seçimi ve doğrulama yok; bunları öğrenerek geliştireceğiz.

IEXP-002A artık `ExpenseItems` yerine `ExpenseItem` üzerinde yapılacak. `Codable` otomatik üretiliyor; eski currencyCode içermeyen kayıtları desteklemek için custom decoding konusunu bu taskta öğreneceğiz. İlk küçük adım: currencyCode alanı; sonraki adımlar default değeri, decoder ve Picker.

## Doğrulama

Xcode 27 / iPhone 18 Pro iOS 27 simulator hedefinde derleme ve yalnızca iExpenseTests testleri başarılı. Modelin JSON encode/decode sonrasında id/ad/kategori/tutarı koruduğu doğrulandı. UI etkileşimleri ve eski cihaz kayıtlarının taşınması test edilmedi. Kaynak dosyalarla birebir karşılaştırma (saklama anahtarı hariç), git diff --check ve yedek ZIP bütünlük kontrolü başarılı.
