# IEXP-001 — Mevcut uygulama incelemesi

> IEXP-001 teslimi 8 Ekim 2026 tarihinde kabul edildi. Reviewer, geliştiricinin veri akışı açıklamasını doğru başlığa taşıdı. Davranış gözlemleri Bora’nın denemelerine dayanır; aylık toplamın sayısal kontrolü ve fotoğraf testi henüz tamamlanmadı.

## 1. Çalıştırma ortamı

- İnceleyen: Bora Kulak
- Tarih:  06/10/2026
- Xcode sürümü: Version 27.0
- Simulator / gerçek cihaz: 17 pro
- Çalıştırma sonucu: Başarılı
- Çalışmadıysa hata ve denediğim çözüm:

## 2. Kodun sorumlulukları

Aşağıdakiler mevcut koddan hazırlanmış örnek açıklamalardır. Kodu okuyarak doğrula ve kendi anlatımına çevir.

| Tip | Sorumluluğu | Kodda gördüğüm kanıt |
|---|---|---|
| `ExpenseItems` | Tek harcamanın kimliğini, adını, kategorisini, tutarını ve tarihini tutar.  identifiable sayesinde ID verilebilir, `Codable` sayesinde JSON olarak saklanabilir.       | `id`, `name`, `type`, `amount`, `date` alanları bulunuyor. |
| `Expenses` | Harcama listesini yönetir, kaydedilmiş veriyi yükler ve liste değişince saklar. Aylık toplamı ve kategori toplamlarını hesaplar. | `items`, `didSet`, `init()`, `currentMonthTotal` ve `currentMonthTotalsByCategory`. |
| `ContentView` | Harcama listesini ve özetleri gösterir. Ekleme ekranını açar, listeden silmeyi sağlar. | `List`, `.sheet` ve `removeItems`. |
| `AddView` | Form alanlarını tutar, yeni harcama oluşturur. Fotoğraf seçip Vision ile metin tanır. | Formdaki `@State` alanları, Save butonu ve `VNRecognizeTextRequest`. |

## 3. Save veri akışı

Koddan görülen akış örneği:

1. Kullanıcı formu doldurur; isim, kategori ve tutar `AddView` içindeki state alanlarında tutulur.
2. Save’e basınca bu alanlarla bir `ExpenseItems` oluşturulur. Tarih `Date()` ile o an belirlenir.
3. Yeni kayıt, `expenses.items.append(item)` ile paylaşılan listeye eklenir.
4. `items` değiştiği için `didSet` çalışır. Liste JSON’a çevrilebilirse `UserDefaults` içine `Items` anahtarıyla yazılır.
5. `dismiss()` ekleme ekranını kapatır. SwiftUI, gözlemlediği liste değişikliğini kullanarak ilgili ekran içeriğini günceller.
6. Uygulama yeniden açıldığında `Expenses.init()` saklanan JSON’u okuyup listeyi oluşturmayı dener.

**Kendi açıklamam (4. bölümden taşındı; yazım düzenlendi):** ExpenseItems tek harcamayı oluşturur. Sonrasında append ederek harcama listesine eklenir. didSet değişen listeyi saklar, dismiss ekleme ekranını kapatır. init sonraki açılışta saklanan listeyi yükler.

**Review açıklaması:** Form alanları AddView içindeki state değerleridir. Save, harcamayı oluşturup paylaşılan expenses.items listesine ekler. didSet değişiklik sırasında çalışır ve JSON olarak kodlanmış Data değerini UserDefaults’a yazar. OCR şu an yalnızca konsola metin yazıyor.

## 4. State ve Observation

Örnek açıklama: `ContentView` içindeki `@State private var expenses`, view güncellemeleri boyunca kullanılan `Expenses` örneğini korur. `Expenses` üzerindeki `@Observable`, SwiftUI’ın görünümde okunan özelliklerin değişikliklerini takip etmesini sağlar. `AddView` aynı class örneğini aldığı için eklediği kayıt ana ekrandaki listeye de yansır. `showingAddExpense` ise sheet’in açık olup olmadığını tutan yerel state’tir.

**Kendi açıklamam (önceki teslimden):** ContentView’da oluşturulan Expenses nesnesi AddView’a veriliyor. Burada nesnenin items listesi değiştiriliyor; bu değişiklikler Observable ile takip ediliyor.

**Kontrol sorusu:** `AddView` içinde mevcut örneği almak yerine yeni bir `Expenses()` oluştursaydım ne değişirdi?

**Cevabım:** Yeni bir expenses oluşturmak ana sayfadaki liste yerine başka bir nesnenin listesini değiştirirdi. ana listeye etkisi olmazdı.

## 5. Çalıştırarak denediğim senaryolar

| Senaryo | Yaptığım işlem | Gözlemim | Durum |
|---|---|---|---|
| Harcama ekleme | Kahve, Food, 50 tutarlı kayıt ekle. |  para birmi sorun çıkarıyor.| Denendi |
| Harcama silme | Eklediğin test kaydını listeden sil. |  silme işlemi başarılı| Denendi |
| Veri kalıcılığı | Test kaydı ekle, uygulamayı sonlandır ve tekrar aç. |  denendi hatalar var| Denendi |
| Aylık toplam | Bu ay tarihli 50 ve 25 tutarlı iki test kaydı ekle; mevcut kayıtların etkisini hesaba kat. |  eklendi| Denendi |
| Fotoğraf seçimi | Kişisel bilgi içermeyen, okunabilir bir örnek fiş seç; ekranı ve Xcode konsolunu gözlemle. |  simuletörde foto yok daha sonra denenecek| Denenmedi |

Durum alanına “Başarılı”, “Sorun gözlendi” veya “Denenmedi” yaz. Kalıcılık kontrolü için uygulamayı silip yeniden yükleme; bu farklı bir senaryodur.

## 6. Problem raporları

Beklenen sonuç, ürünün nasıl davranmasını istediğimizi anlatır. Gerçekleşen sonuç ise cihazda gördüğümüz davranıştır. Aşağıdaki problemler koddan çıkarılmış adaylardır; çalıştırmadan doğrulanmış hata olarak işaretleme.

### BUG-001 — Seçilen para birimi kayıtta korunmuyor

- **Kaynak:** Kod incelemesi; simü cihaz 17 pro sürüm 27
- **Adımlar:** Ekleme ekranını aç → Currency alanında TRY seç → isim gir → tutarı 100 yap → Save’e bas → listede kaydı kontrol et.
- **Beklenen:** Kayıt 100 TRY olarak saklanıp aynı para birimiyle gösterilmeli.
- **Gerçekleşen:** İlk kayıtta tutar 0 olarak geldi. ikincide tutar eklendi ancak para birimi korunmadı.
- **Kodda gördüğüm:** `ExpenseItems` modelinde para birimi alanı yok. `ContentView` tutarları sabit `USD` koduyla gösteriyor.
- **Kullanıcı etkisi:** Tutar yanlış para birimiyle yorumlanabilir.
- **Doğrulama durumu:** Denendi.

### BUG-002 — Boş isimli kayıt için doğrulama yok

- **Kaynak:** Kod incelemesi; simü cihaz 17 pro sürüm 27
- **Adımlar:** Ekleme ekranını aç → Name alanını boş bırak → tutarı 50 yap → Save’e bas.
- **Beklenen:** Kayıt engellenmeli ve isim girilmesi gerektiği açıklanmalı.
- **Gerçekleşen:** boş isim kaydı oluyor
- **Kodda gördüğüm:** Save işlemi, `name` için kontrol yapmadan modeli oluşturuyor.
- **Kullanıcı etkisi:** Listede tanımlanamayan harcamalar oluşabilir.
- **Doğrulama durumu:** Denendi.

### BUG-003 — Sıfır tutarlı kayıt için doğrulama yok

- **Kaynak:** Kod incelemesi; simü cihaz 17 pro sürüm 27
- **Adımlar:** Ekleme ekranını aç → isim gir → tutarı varsayılan 0 değerinde bırak → Save’e bas.
- **Beklenen:** Bu ürünün harcama akışında tutar sıfırdan büyük olmalı; geçersiz tutarda kayıt engellenmeli.
- **Gerçekleşen:** 0 tutarıyla kayıt oluyor
- **Kodda gördüğüm:** `amount` başlangıçta `0.0`; Save içinde pozitif tutar kontrolü yok.
- **Kullanıcı etkisi:** Harcama listesi geçersiz kayıtlarla dolabilir.
- **Doğrulama durumu:** Denendi

### Ek bulgum — Kayıt Silme

- Kaynak: Kod incelemesi; simü cihaz 17 pro sürüm 27
- Yeniden üretme adımları: Ana sayfada harcamalar listesinden silinip tekrar uyguşamayı başlat
- Beklenen: Silinen işlemlerin tekrar görünmemesi
- Gerçekleşen: Bazı verilerin yeniden ekranda oluşması
- Kullanıcı etkisi: Harcama listeinde karışıklık
- Doğrulama durumu: denendi, 2 denemeden 1 de hata oluştu

## 7. Öğrendiklerim ve sorularım

- Bugün öğrendiğim: İnit, self, observable
- Hâlâ anlamadığım konu: observable
- Araştırıp denediğim şey: observable
- Senior geliştiriciye sorum: bu kodu nasıl kendim oluştururum

## 8. Teslim kontrolü

- [ ] Çalıştırma ortamımı ve sonucu yazdım.
- [ ] Kod sorumluluklarını ve Save akışını kendi cümlelerimle açıklayabiliyorum.
- [ ] `@State` ve `@Observable` ilişkisinin bu projedeki rolünü açıklayabiliyorum.
- [ ] En az üç problemi cihazda denedim; gerçekleşen sonuçlarını ve doğrulama durumlarını güncelledim.
- [ ] Denemediğim senaryoları açıkça belirttim.
- [ ] Sorularımı yazdım; bu task için uygulama kodunu değiştirmedim.

Hazır olduğunda mesaj örneği:

```text
IEXP-001 review’a hazır.
Dosya: docs/IEXP-001-INCELEME.md
Doğruladığım senaryolar: fotoğraf seçme harici tamamı
Takıldığım / emin olmadığım noktalar: kodun mantığı
Commit (varsa):
```

## Review sonucu — 8 Ekim 2026

IEXP-001 kabul edildi. Sohbetteki append/dismiss sorularına verilen doğru cevaplar da değerlendirmeye dahil edildi. Aylık toplamın sayısal doğrulaması, fotoğraf testi, ilk tutarın 0 gelmesi ve silinen kaydın geri görünmesinin kök nedeni açık takiplerdir. Reviewer uygulamayı çalıştırmadı.
