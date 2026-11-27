# iExpense — Proje simülasyonu

## Ekip ve çalışma anlaşması

- Bora: iOS geliştiricisi. Teknik araştırma, uygulama, test ve teslimden sorumlu.
- Codex / Product Manager: ürün kapsamı, öncelik, backlog, task brief’i ve kabul kontrolünden sorumlu.
- Codex / Tasarım sorumlusu: kullanıcı akışları, ekran brief’leri ve tasarım tutarlılığından sorumlu. Gerektiğinde designer subagent’ına belirli bir tasarım işi delege edilir; sonuç geliştiriciye uygulanabilir bir brief olarak teslim edilir.
- Codex / Senior iOS geliştiricisi: mimari danışmanlık, hata ayıklama desteği ve kod review sağlar.

Öğrenme amacı nedeniyle Codex, Bora açıkça istemedikçe uygulama kodunu onun yerine yazmaz. Önce yönlendirme ve ipucu verir; gerektiğinde küçük örnekle açıklar. Proje yönetimi belgeleri ve tasarım brief’leri Codex tarafından güncellenebilir.

## Süreç

1. Günlük plan yol haritasıdır; bu dosyadaki aktif task mevcut önceliktir.
2. Aynı anda bir ana task aktiftir. Tasklarda amaç, kapsam, kabul kriterleri ve teslim formatı bulunur.
3. Bora taskı tamamlayınca task kimliğiyle teslim eder. Dosyalar, doğrulama adımları ve açık sorular belirtilir. Commit tercih edilir; teslim için zorunlu değildir.
4. Codex ilgili kodu/dokümanı inceleyip kabul eder veya somut düzeltmeler ister. Kanıtlanmamış davranış tamamlanmış sayılmaz.
5. Kabul sonrası sıradaki task atanır. Takvim tahminleri öğrenme hızına göre güncellenir.
6. Takılınca Bora beklenen davranışı, gerçekleşeni, hata mesajını ve denediği çözümü paylaşır. Senior desteği taskı bitirmeyi ve konuyu anlamayı hedefler.

Durumlar: Backlog → Aktif → Review → Düzeltme gerekiyor / Tamamlandı.

Teknoloji kararları: SwiftUI, SwiftData değerlendirmesi, Adapty, Amplitude, Firebase Crashlytics. İlk sürüm yerel veriyle çalışır. Bulut senkronizasyonu ve kur API’si sonraki sürüme kalır.

## Sprint 1 — Temeli anla ve güvenilir harcama kaydı oluştur

Hedef: Mevcut veri akışını anlamak; para birimi ve doğrulama problemlerini kullanıcı verisini koruyarak çözmek.

| Kimlik | Task | Durum |
|---|---|---|
| IEXP-001 | Mevcut uygulamayı incele ve veri akışını açıkla | Tamamlandı |
| IEXP-002A | Para birimini modele ve kaydetme akışına ekle | Tamamlandı |
| IEXP-002B | Toplamlar ve Decimal geçişi (gösterim 002A ile tamamlandı) | Backlog |
| IEXP-003 | Harcama formu doğrulaması ve kullanıcı hata mesajları | Tamamlandı |
| IEXP-004A | Harcamaya tarih ekleme ve eski kayıt uyumluluğu | Tamamlandı |
| IEXP-004B | Mevcut harcamayı düzenleme | Tamamlandı |
| IEXP-005 | Yükleme hatası koruması ve izole saklama testleri | Tamamlandı |
| IEXP-005B | Encode hatası ve kurtarma akışı | Backlog |
| IEXP-006 | Aylık filtre ve filtrede güvenli silme | Tamamlandı — model testleri geçti |

Sonraki taskların ayrıntıları, önceki teslimler incelendikten sonra yazılır. Tasarım işi gerektiğinde ayrı brief hazırlanır; geliştiriciye belirsiz ekran talebi gönderilmez.

## IEXP-001 — Mevcut uygulamayı incele ve veri akışını açıkla

**Durum:** Tamamlandı — 8 Ekim 2026

**Tahmin:** 60–90 dakika. Öğrenme ihtiyacına göre uzayabilir.

**Amaç:** Projeyi devralan bir geliştirici gibi mevcut davranışı anlamak ve hataları yeniden üretilebilir biçimde belgelemek.

**Kapsam:** Bu taskta uygulama kodunu değiştirme. `ContentView.swift`, `AddView.swift`, `iExpenseApp.swift` ve mevcut testleri incele. Uygulamayı mevcut haliyle çalıştır. Var olan yerel değişikliklerini koru.

**Öğrenilecekler:** `@State`, `@Observable`, sheet, `Codable`, `UserDefaults`, model/view ayrımı.

**Yapılacaklar:**

1. Uygulamayı çalıştır; harcama ekleme ve silmeyi dene, kapatıp tekrar aç.
2. `ExpenseItems`, `Expenses`, `ContentView`, `AddView` sorumluluklarını kendi cümlelerinle yaz.
3. Save’e basılmasından verinin saklanmasına ve listenin yenilenmesine kadar akışı açıkla.
4. Para birimini değiştirip kayıt ekle; boş isim, sıfır/negatif tutar ve fotoğraf seçimi davranışlarını dene.
5. Bulguları `docs/IEXP-001-INCELEME.md` dosyasına yaz. Her hata için adımlar, beklenen sonuç ve gerçekleşen sonucu belirt.

**Kabul kriterleri:**

- [ ] Çalıştırma sonucu ve kullanılan simulator/cihaz kaydedilmiş; çalışmadıysa tam hata ve engel belirtilmiş.
- [ ] Dört ana tipin sorumluluğu ve Save veri akışı doğru açıklanmış.
- [ ] En az üç mevcut problem somut yeniden üretme adımlarıyla belgelenmiş.
- [ ] `@State` ile `@Observable` ilişkisinin bu uygulamadaki rolü açıklanmış.
- [ ] Anlaşılmayan noktalar açık sorular olarak yazılmış; denenmeyen davranışlar denenmiş gibi sunulmamış.

**Teslim mesajı:**

```text
IEXP-001 review’a hazır.
Dosya: docs/IEXP-001-INCELEME.md
Doğruladığım senaryolar:
Takıldığım / emin olmadığım noktalar:
Commit (varsa):
```

**Review — 7 Ekim 2026:** İlk teslim incelendi. Uygulamanın çalıştırılması, üç problem için gerçekleşen sonuçların yazılması ve fotoğraf testinin denenmediğinin açıkça belirtilmesi olumlu. Aşağıdaki düzeltmeler sonrası yeniden review yapılacak. Uygulama bu review sırasında çalıştırılmadı; davranış gözlemleri geliştirici teslimine dayanıyor.

1. Save açıklamasını düzelt: `ExpenseItems`, `ContentView` içinde değil, `AddView` içindeki Save işleminde oluşturuluyor. Mevcut OCR yalnızca konsola metin yazıyor; form state alanlarını doldurmuyor. UserDefaults'a ayrı bir JSON dosyası değil, JSON olarak kodlanmış `Data` yazılıyor.
2. `Identifiable` açıklamasını düzelt: Protocol kimlik üretmez, `id` özelliğini gerektirir. Bu modelde yeni kimliği `UUID()` oluşturur.
3. Observation açıklamasını somutlaştır: `@State` view'ın state'ini ve burada `Expenses` örneğini korur; `@Observable`, okunan model özelliklerinin değişimini SwiftUI'ın takip edebilmesini sağlar. Yeni `Expenses()` ayrı bir nesne ve bellekte ayrı bir liste olur; mevcut ana ekran nesnesi değişmez. İki nesnenin aynı UserDefaults anahtarına yazması veri çakışmasına yol açabilir. Bunu kendi cümlelerinle açıkla.
4. BUG-001/002/003 için kaynak ve doğrulama durumlarını gerçek denemelerinle uyumlu yap. Simulator mu gerçek cihaz mı olduğunu, iOS sürümünü ve aylık toplamda beklenen/görülen sayıları belirt.
5. “Silinen veri bazen geri geliyor” gözlemini ayrı problem adayı olarak belgeleyip tekrar dene: benzersiz isimli test kaydı ekle → sil → uygulamayı sonlandır → aynı kurulumu tekrar aç. Sonucu, tekrar sayısını ve ortamı yaz. Tekrar üretilemiyorsa açıkça belirt; sebebini kanıt olmadan tahmin etme. İlk tutarın 0 görünmesi için de girilen metin, seçilen para birimi ve Save öncesi alanın görünümünü kaydet; para birimi probleminden ayrı gözlem olarak tut.

**Sonraki teslim:** İnceleme dosyasını düzelt ve “IEXP-001 düzeltmeleri review’a hazır” diye bildir. Henüz IEXP-002’ye geçilmiyor. Fotoğraf testi için simulator'a kişisel bilgi içermeyen örnek bir görsel sürükleyip Photos'a eklemeyi deneyebilirsin; çalışmazsa engeli belgelemek yeterli.

**İkinci review — 7 Ekim 2026:** Simulator bilgisi ve silme sorunu için ayrı rapor eklenmiş. Task henüz kabul edilmedi: kişisel Save açıklamasında hâlâ modelin ContentView'da oluşturulduğu ve OCR sonucunun state'e aktarıldığı yazıyor; Observation açıklaması değişmemiş. BUG-001/002 durumları hâlâ “Denenmedi”, ortam alanında 18 Pro ve raporlarda 17 Pro yazıyor. Sonraki düzeltmeyi küçük tut: önce kişisel Save açıklamasını doğru yaz, ardından paylaşılan nesne ile yeni nesne farkını kendi cümlelerinle açıkla, son olarak ortam ve doğrulama alanlarını tutarlı yap. Aylık toplamın beklenen/görülen sayıları ve silme denemesinin tekrar sayısı da eklenmeli. Yeni test sonucu veya kök neden bu review sırasında doğrulanmadı.

**Üçüncü review — 7 Ekim 2026:** Paylaşılan `Expenses` nesnesi ile yeni nesne ayrımı doğru açıklanmış; bu bölüm kabul. Cihaz adı ve BUG-001/002 doğrulama durumları tutarlı hale gelmiş. Ana kalan kabul engeli kişisel Save açıklaması: hâlâ state alanlarının ve model oluşturmanın ContentView'da olduğu yazıyor. Sonraki adım: `AddView.swift` içindeki `@State` alanlarını ve Save butonunu açıp yalnızca kişisel Save paragrafını bu kodu izleyerek yeniden yaz. OCR formu doldurmuyor; saklanan veri ayrı bir JSON dosyası değil, UserDefaults içindeki Data. Aylık toplamın sayısal sonucu ve silme tekrar sayısı hâlâ eksik doğrulama olarak duruyor; kullanıcı adına sonuç eklenmedi. Task durumu düzeltme gerekiyor olarak korunuyor.


**Son review — 8 Ekim 2026:** IEXP-001 kabul edildi. Geliştiricinin doğru veri akışı açıklaması yanlış başlığa yazılmıştı; reviewer bunu doğru başlığa taşıdı ve çelişen eski paragrafı kaldırdı. Sohbette append/dismiss ayrımı doğru açıklanmıştı. Aylık toplamın sayısal doğrulaması ve fotoğraf testi açık takiplerdir; silme problemi geliştiricinin iki denemesinden birinde gözlenmiş, kök nedeni doğrulanmamıştır. Bu kabul uygulamanın hatasız olduğunu veya tüm senaryoların doğrulandığını ifade etmez.

## IEXP-002A — Para birimini modele ve kaydetme akışına ekle

**Durum:** Tamamlandı — 12 Ekim 2026

**Tahmin:** 45–90 dakika; gerekirse iki oturum.

**Amaç:** AddView'da seçilen para biriminin harcama kaydında kaybolmasını önlemek. Büyük model değişikliğini öğrenilebilir küçük parçalara böldük.

**Öğrenilecekler:** Stored property, initializer parametresi, `self`, `Codable`, `decodeIfPresent`, varsayılan değer.

**Kapsam:** Bu taskta yalnızca model ve Save veri akışı değişecek. `Double` → `Decimal`, SwiftData, liste gösterimi ve toplamların para birimine göre düzenlenmesi IEXP-002B'ye kalır. Bu ara teslim yayınlanabilir sürüm değildir; ana ekran henüz USD gösterebilir.

**Yapılacaklar:**

1. `ExpenseItems` modeline para birimi kodunu tutan `currencyCode: String` alanı ekle.
2. Normal initializer'ın bu değeri alıp model alanına atamasını sağla. Mevcut test/preview çağrılarını korumak için varsayılan değer kullanıp kullanmayacağına karar ver; kararını açıkla.
3. Custom decoder'a yeni alanın okunmasını ekle. Alan bulunmayan eski JSON kayıtları için geçici `USD` fallback kullan. Eski para birimi kaydedilmediği için gerçek para birimini geri çıkaramayız; USD burada bir varsayımdır, dönüşüm değildir. Kullanıcı doğrulaması yayın öncesi ayrıca ele alınacak.
4. AddView’a `@State` ile para birimi seçimi ve basit bir Picker ekle (USD, TRY, EUR yeterli). Save işleminde seçili değeri yeni kayda aktar.
5. Küçük, izole bir testte para birimi içeren kaydı encode → decode yaparak kodun korunduğunu doğrula. İkinci testte currencyCode içermeyen eski JSON'un kayıt kaybı olmadan USD fallback ile çözüldüğünü doğrula. Testlerde `Expenses()` üzerinden gerçek UserDefaults'a yazma; doğrudan modeli test et.

**Kabul kriterleri:**

- [ ] Proje derleniyor; mevcut initializer çağrıları bozulmamış.
- [ ] Save içinde seçili para birimi modele aktarılıyor.
- [ ] TRY içeren model encode/decode sonrası TRY olarak kalıyor.
- [ ] Eski JSON kaydı id/ad/tutar/tarihini koruyarak decode ediliyor; eksik currencyCode için USD kullanılıyor.
- [ ] Görüntülenen USD etiketiyle modelde saklanan para biriminin bu ara aşamada farklı olabileceği teslimde belirtiliyor.
- [ ] `self.currencyCode = currencyCode` satırındaki iki ismin farkını ve `decodeIfPresent` seçiminin nedenini açıklayabiliyorsun.

**İlk adım:** Önce modelde alanı ve initializer parametresini ekle. Derleyici hatasını okuyarak ilerle. Takılırsan yazdığın kod ve tam hata mesajıyla gel; çözümü senin yerine uygulamadan birlikte inceleyeceğiz.

**Teslim:** “IEXP-002A review'a hazır” mesajı, değişen dosyalar, test sonucu ve yukarıdaki iki teknik soruya kısa cevap. Commit isteğe bağlı.


## Başlangıç sadeleştirmesi — 11 Ekim 2026

Bora'nın açık isteğiyle uygulama kodu Hacking with Swift Project 7 düzeyine sadeleştirildi. IEXP-001 kabulü korunuyor; eski inceleme dosyası sadeleştirmeden önceki sürüme aittir. OCR, aylık özet ve özel stiller şimdilik kaldırıldı. Tek harcama ve liste/depolama ayrı dosyalara taşındı. Önceki kod `docs/backups/2026-10-11-temizlik-oncesi.zip` içinde saklandı. Ayrıntılar: `docs/SADE_BASLANGIC.md`.

**Aktif task hâlâ IEXP-002A.** Para birimi seçicisi artık başlangıç sürümünde bulunmadığından taska basit bir USD/TRY/EUR Picker ekleme adımı dahil edildi. CurrencyCode ve para birimi özelliği geliştiriciye bırakıldı; bu sadeleştirmede uygulanmadı. Form doğrulaması, fiş tarama, aylık özet ve ileri mimari sonraki tasklarda öğrenilerek eklenecek.


## Güncel temel — GitHub Project 7

Kullanıcının gönderdiği twostraws/HackingWithSwift / SwiftUI/project7 kaynakları indirildi ve temel olarak yerleştirildi. Bu karar önceki sadeleştirme notlarının yerine geçer. Model `ExpenseItem` adını kullanır ve ContentView.swift içindedir; ayrı ExpenseItems.swift/Expenses.swift bulunmaz. `date` alanı kaynakta yoktur. Eski kayıtların üzerine tarih bilgisi kaybedilerek yazılmaması için yeni temel `Project7Items` anahtarını kullanır; eski `Items` korunur. Başlangıçta liste boştur. Önceki kaynakların yedeği docs/backups/github-project7-oncesi.zip içindedir.

IEXP-002A aktif hedeftir; task metnindeki `ExpenseItems` referansları bundan sonra `ExpenseItem` olarak okunmalı. Kaynakta custom decoder olmadığı için ilk kez eklenecek. Tarih testi kriteri uygulanmaz; eski kaydın id/ad/kategori/tutarı korunmalı. SDK'lar, tasarım ve App Store hedefi değişmedi. Kullanıcı bundan sonraki kodu öğrenerek yazacak.


## IEXP-002A kabulü — 12 Ekim 2026

Modelin currencyCode alanı, normal initializer, custom decoder, Picker Binding'i ve Save bağlantısı incelendi. Kullanıcı TRY giriş sorununu `.number` ile çözüp çalıştığını bildirdi; reviewer UI etkileşimi çalıştırmadı. Liste artık item.currencyCode kullanıyor; gösterim işi bu taskla tamamlandı. Xcode 27 / iPhone 18 Pro iOS 27 simulator'da iki model testi geçti: TRY encode/decode ve currencyCode bulunmayan eski JSON'da USD fallback ile id/ad/kategori/tutar korunması. Testler UserDefaults'a dokunmuyor. Kullanıcı kasıtlı yanlış beklentiyle testin başarısız olmasını da gözlemledi. IEXP-002A kabul edildi.

**Yeni aktif task: IEXP-003.** Ayrıntılı brief: `docs/IEXP-003-FORM-DOGRULAMA.md`. İlk küçük adım isNameValid computed property. Decimal ve toplamlar daha sonra ele alınacak; bu, IEXP-002B'nin önüne alınan öğrenme önceliğidir. USD fallback gerçek kur dönüşümü değildir. Önceki tarih/ara gösterim kriterlerinin yerine güncel GitHub tabanına uygun değerlendirme yapılmıştır.


## IEXP-003 ilk review — 12 Ekim 2026

AddView incelendi: isNameValid boşluk temizleyerek kontrol ediyor, isAmountValid pozitif/sonlu tutar gerektiriyor, isFormValid iki koşulu birleştiriyor. Save'de guard ve disabled aynı kuralı kullanıyor; kaydedilen isim temizleniyor ve para birimi aktarılıyor. Kod akışı uygun.

Kalan küçük düzeltme: “Tutar giriniz.” açıklaması sıfır/negatif tutarın neden geçersiz olduğunu belirtmiyor; “Sıfırdan büyük bir tutar giriniz.” olarak değiştirilmeli.

Kullanıcı önceki üç manuel senaryonun beklendiği gibi çalıştığını bildirdi. Son kabul için yalnızca boşluk içeren isim, negatif tutar ve baş/son boşlukları olan geçerli isim + TRY kaydının sonucu isteniyor. Bu review sırasında UI etkileşimi çalıştırılmadı; sayı alanının geçersiz metinde önceki Double değerini tutması kapsam dışı açık takip olarak kalıyor.

Derleme doğrulaması: Bu review için başlatılan xcodebuild, build ayarlarını yazdıktan sonra ilerlemedi ve yalnızca ilgili işlem durduruldu. Yeni derleme başarısı doğrulanamadı; kodda derleyici hatası raporlanmadı fakat bu başarı sayılmadı. Kullanıcı son değişiklikleri kendi Xcode ortamında derleyerek kontrol etmeli.


## IEXP-003 kabulü — 12 Ekim 2026

Kullanıcı son mesajında istenen manuel kontrolleri tamamladığını bildirdi. Önceki kod review'unda doğrulama, guard, disabled ve isim temizliği uygun bulunmuştu. Kabul bu kod incelemesi ve kullanıcının manuel kontrol bildirimine dayanır; reviewer başarılı yeni derleme veya UI otomasyonu çalıştırmış değildir. Formun Double'a bağlı sayı ayrıştırma sınırı açık takip olarak kalır.

## IEXP-004A — Harcamaya tarih ekle

**Durum:** Tamamlandı — 14 Ekim 2026

**Amaç:** Harcama yalnızca kayıt anına bağlı kalmasın; kullanıcı geçmiş bir günün harcamasını da girebilsin. Düzenleme akışı IEXP-004B'ye ayrıldı.

**Öğrenecekler:** Date, initializer varsayılan parametresi, DatePicker, Binding, eski JSON'da decodeIfPresent.

**Adımlar:**

1. ExpenseItem'a `let date: Date` ekle. Normal initializer'a `date: Date = Date()` parametresi ekleyip `self.date = date` ile ata.
2. CodingKeys'e date ekle. Decoder'da alan varsa oku, yoksa geçici olarak Date() kullan. Eski kaydın gerçek harcama tarihini bilemeyiz; bu varsayımı belgelemek gerekir. Aylık raporlar için eski kayıtların tarih doğruluğu ayrıca ele alınmalı.
3. AddView'a seçili tarih state'i ve yalnızca gün seçtiren DatePicker ekle. İlk sürümde gelecek tarih seçimini engelle.
4. Save sırasında seçili tarihi modele aktar; listede yerelleştirilmiş, kısa tarih göster.
5. Encode/decode testine sabit bir tarih ekleyerek korunduğunu doğrula. Eski JSON testinde eksik tarihin decode'u bozmadığını ve fallback'in decode anına yakın olduğunu kontrol et.

**Kabul kriterleri:**

- Kullanıcı bugünü veya geçmiş bir günü seçebiliyor; gelecek tarih seçilemiyor.
- Seçilen tarih kayda geçiyor, listede gösteriliyor ve uygulama yeniden açılınca korunuyor.
- Mevcut test/preview çağrıları varsayılan parametre sayesinde çalışıyor.
- Tarihi olmayan eski kayıtlar okunabiliyor; fallback gerçek tarih gibi iddia edilmiyor.
- Model testleri geçiyor ve uygulama verisine dokunmuyor.

**İlk küçük adım:** Yalnızca model alanını, normal initializer parametresini ve atamasını ekle. Decoder bu yeni alanı henüz atamadığı için çıkacak başlatma hatasını birlikte okuyacağız. CodingKeys/decoder ve UI sonraki adımlar.


## IEXP-004A kabulü — 14 Ekim 2026

Tarih alanı, initializer, CodingKeys ve eksik tarihte Date() fallback'i incelendi. AddView'da gün seçimi, gelecek tarih sınırı ve Save aktarımı; listede tarih gösterimi mevcut. İki model testinde sabit tarihin korunması ve eksik tarihin decode öncesi/sonrası zaman aralığında olması kontrol ediliyor. Kullanıcı manuel kontrollerin ve son testlerin geçtiğini bildirdi. Reviewer kodu okudu; bu kabulde testleri yeniden çalıştırmadı. Tarihsiz eski kayıtlara gerçek harcama tarihi yerine decode anının atanması bilinen sınırdır; raporlama öncesinde yeniden değerlendirilecek.

## IEXP-004B — Mevcut harcamayı düzenle

**Durum:** Tamamlandı — 27 Ekim 2026

**Amaç:** Listedeki bir harcamayı seçip aynı kaydı güncellemek; ikinci bir harcama oluşturmamak.

**Öğrenecekler:** Optional, sheet(item:), form state'ini initializer'da hazırlama, firstIndex(where:), kayıt kimliğini koruma, ekleme/düzenleme ayrımı.

**Adımlar:**

1. ContentView'da seçilen kaydı tutan `@State private var selectedExpense: ExpenseItem?` tanımla. Optional ile seçim yok durumunu öğren.
2. Satır seçimini ve sheet(item:) üzerinden düzenleme ekranını bağla. Ekleme butonunun ayrı akışı çalışmaya devam etsin.
3. AddView'ı yeni kayıt veya mevcut kayıt alabilecek şekilde genişlet. Düzenlemede form alanları mevcut kayıttan dolsun. Kod adım adım birlikte kurulacak.
4. Save'de yeni kayıtsa append; mevcut kayıtsa id üzerinden listedeki index'i bulup kaydı değiştir. Mevcut id korunmalı. İlk sürümde kayıt artık listede yoksa açıklayıcı hata ver; yeni kayıt olarak ekleme.
5. İptal ile formu kapatınca listeye yazma. Taslak alanlar Save'e kadar yalnızca formda kalsın. Ekleme ve düzenleme başlıklarını ayır.

**Kabul kriterleri:**

- Seçilen harcamanın adı, kategorisi, tutarı, para birimi ve tarihi forma doğru geliyor.
- Save sonrası aynı id güncelleniyor; liste sayısı artmıyor ve değişiklik yeniden açılışta korunuyor.
- İptal/kaydırarak kapatma eski kaydı değiştirmiyor.
- Yeni harcama ekleme ve doğrulama davranışı korunuyor.
- Düzenleme sırasında kaydın silinmesi durumunda yanlış kayda yazılmıyor veya kopya oluşturulmuyor.

**İlk küçük adım:** selectedExpense optional state alanı. Model alanlarını let'ten var'a çevirmek gerekli değil; güncellenmiş değer aynı id ile oluşturulup listedeki eski değerin yerine konabilir. Kullanıcı bu kodları kendisi yazacak.


## Öğrenme tekrarı — 16 Ekim 2026

Kullanıcının isteğiyle mevcut kaynak kodu baştan sona açıklayan `docs/PROJEYI_ANLAMA_REHBERI.md` oluşturuldu. Model/state/Binding, initializer'lar, form/Save, UserDefaults/JSON, tarih/para birimi, testler ve düzenlemenin mevcut sınırı örneklerle anlatılıyor. IEXP-004B tamamlanmadı: seçim ve formun mevcut verilerle açılması var, Save hâlâ append yapıyor. Yeni teknik adım atamadan önce kullanıcı rehberi inceleyecek; aktif task kimliği korunuyor. Bu dokümantasyon çalışmasında uygulama kodu değiştirilmedi veya testler yeniden çalıştırılmadı.


## IEXP-004B kabulü — 27 Ekim 2026

Ekleme/düzenleme ayrımı, mevcut id ile dizideki kaydın değiştirilmesi, formTitle ve taslak form başlangıcı tamamlandı. Kullanıcı düzenlemenin kayıt sayısını artırmadan çalıştığını bildirdi. Son açık müdahalede reviewer Save bloğunu düzenledi ve kaydın bulunamadığı durumda alert ekledi. Xcode simulator derlemesi başarılıydı; kullanıcı sonrasında hata olmadığını bildirdi. Kabul kod incelemesi, derleme ve kullanıcı denemelerine dayanıyor. Kayıt form açıkken dışarıdan silinmesi senaryosu için ayrı UI testi yapılmadı.

## IEXP-005 — Saklama hataları ve izole doğrulama

**Durum:** Veri koruma paketi tamamlandı; geniş kapsamın kalan kısmı IEXP-005B

**Amaç:** Kayıtlar okunamadığında bunu kullanıcıya anlatmak ve bozuk/eski verinin boş listeyle üzerine yazılmasını önlemek. Model testleri zaten gerçek UserDefaults'a yazmıyor; depolama testleri de ayrı bir alan kullanmalı.

**Öğrenilecekler:** try?/try ayrımı, do/catch, hata durumu, yazmayı engelleme, UserDefaults test alanı.

**İlk küçük adım:** ContentView.swift içindeki Expenses initializer'ını oku. “Hiç veri yok” ile “veri var ama decode edilemiyor” durumlarının şu anda ikisinin de boş listeye dönüştüğünü anla. Önce bu ayrımı konuşacağız; sonraki adımlarda kodu kullanıcı yazacak. Yeni veri deposu veya kapsamlı mimari bu ilk adıma dahil değil.

**Sonraki hedefler:** Yükleme hatasını ayırt etmek, anlaşılır hata sunmak, yükleme başarısızken veri yazılmasını engellemek ve ham veriyi korumak; yalnızca kullanıcının açık tercihiyle kurtarma/sıfırlama akışı; eksik/veri bozuk/geçerli veri senaryolarını gerçek kayıtlara dokunmadan doğrulamak. try? kaynaklı encode hatalarının görünür yönetimi de kapsamda. Ayrıntılar öğrenme adımlarıyla açılacak.


## Swift temellerini pekiştirme — 1 Kasım 2026

Kullanıcı yazarak öğrenmek için Hacking with Swift ve Apple kaynaklarına dayalı ayrı ders notu istedi. `docs/SWIFT_TEMELLERI_YAZARAK_OGRENME.md` oluşturuldu: temel türlerden scope/fonksiyon/closure/Optional/init'e, hata/JSON/test ve SwiftUI bağlantısına kadar kavramlar küçük örnekler, kelime çözüm tabloları ve yazma görevleriyle açıklandı. Kaynak bağlantıları bölümlere eklendi; gelecek konular ayrı öncelik tablosunda tutuldu. Önceki proje rehberinin tarihsel sürüm olduğu belirtildi.

Mevcut loadErrorMessage optional var başlangıcı ve do/catch kodu incelendi. Hâlâ didSet yazma koruması ve ekranda yükleme hatası gösterimi yok; IEXP-005 tamamlanmadı. Bu turda uygulama kodu değiştirilmedi, derleme/test çalıştırılmadı. Öğretimde küçük hedef ve ipucu yaklaşımı korunacak.


## İletişim tercihi — 1 Kasım 2026

Kullanıcının isteğiyle geliştirme adımları dışındaki teori/özet/alıştırmalar `docs/SWIFT_TEMELLERI_YAZARAK_OGRENME.md` dosyasında ve ayrı editör sekmesinde tutulacak. Sohbet aktif taskın küçük uygulama adımlarına ve review'a odaklanacak. Açıklama gerektiğinde ilgili ders notu güncellenecek. Kullanıcı kodu kendi yazacak; doğrudan müdahale ancak açık istekle yapılacak. IEXP-005'in mevcut adımı didSet başında yükleme hatası yok koşuluyla yazmayı sınırlandırmak.


## IEXP-005 paket kabulü — 6 Kasım 2026

UserDefaults initializer parametresiyle seçilebilir hale geldi; normal uygulamada standard varsayılanı korunuyor. Yükleme do/catch ile hata mesajını dolduruyor, didSet yükleme hatası varken saklanan veriye yazmıyor. Hata mesajı ana ekranda gösteriliyor ve ekleme butonu kapatılıyor. Reviewer test kodunu okudu: normal kayıt/yeniden yükleme/silme testi ve bozuk Data'nın belleğe ekleme denemesi sonrası birebir korunduğu testi mevcut. Kullanıcı testin tamamlandığını bildirdi; bu kabul turunda reviewer testleri kendisi çalıştırmadı. İlk iki model testi de korunuyor.

Başlangıçtaki geniş IEXP-005 kapsamının encode hatası yönetimi ve açık tercihli kurtarma/sıfırlama kısmı henüz uygulanmadı; IEXP-005B olarak backlog'a ayrıldı. Bu paket bunların tamamlandığını ifade etmez.

## IEXP-006 — Ay filtresi ve filtrede güvenli silme

**Durum:** Aktif

**Amaç:** Harcamaları seçilen takvim ayına göre görüntülemek. Bu taskta toplam ve kur dönüşümü yok.

**İş paketi:**

1. ContentView'da selectedMonth adlı Date state'i tanımla; başlangıçta Date() kullan.
2. displayedItems adlı computed property ile expenses.items listesinden Calendar.current.isDate(_:equalTo:toGranularity:) kullanarak seçili ayı filtrele. Yıl da takvim ayı karşılaştırmasına dahil edilmeli; farklı yıllardaki aynı ay eşleşmemeli.
3. Listede ForEach displayedItems kullansın; kullanıcı tarih kontrolünden ayı değiştirebilsin. Gün seçimi olsa bile filtre ay granülerliğinde çalışsın. Boş sonuç için kısa açıklama göster.
4. Silmeyi filtrelenmiş listenin IndexSet konumları üzerinden doğrudan ana listeye uygulama. Önce gösterilen kayıtlardan silinecek id'leri al, sonra ana listeden o id'leri kaldır. Aksi halde yanlış kayıt silinebilir.
5. Seçilen ay yeni harcama eklenmesi/düzenlenmesi sonrası listeyle tutarlı kalsın. Farklı ay ve yıl, boş sonuç ve filtrede silme senaryolarını doğrula.

**Kısa araç açıklamaları:** Calendar tarih karşılaştırması yapar; filter koşula uyan elemanlardan yeni bir dizi üretir; computed property mevcut listeden hesaplanan görünüm verisidir. Ayrıntılı kavramlar öğrenme sekmesinde; kodu kullanıcı yazacak.

**Teslim:** Kod review'u, farklı ay/yıl örnekleri ve filtrede doğru kaydın silindiğinin sonucu. İlk adım selectedMonth ve displayedItems; liste bağlantısı ile silme birlikte ele alınmadan filtrelenmiş listede silme denenmeyecek.


## İlk mağaza adayı — 15 Kasım 2026

Bu sohbet uygulama geliştirme, kısa teknik açıklamalar ve yayın hazırlığına ayrıldı. Uygulama kodunu Codex ilerletiyor; ayrıntılı Swift öğrenimi kullanıcının sabitlediği ayrı sohbette devam ediyor.

Ay filtresi, kaydı kimlikle silme, ayrı para birimi toplamları, cihazda fiş fotoğrafı okuma, karşılama, ayarlar ve dışa aktarma eklendi. İmzasız cihaz Release derlemesi ve macOS üzerinde yedi birim testi geçti. Cihaz QA, imzalama, canlı destek/gizlilik URL'leri, ekran görüntüleri ve yükleme işleri [App Store teslim listesinde](docs/APP_STORE_TESLIM.md). Adapty, Amplitude ve Crashlytics sonraki entegrasyon ve yayın doğrulaması için açık.

## Son sürüm adayı — 15 Kasım 2026

Sistem sekmeleri ve kontrolleri, özgün özet kartı, günlük grafik, aylık arama, erişilebilir satırlar, bütçe, yenilenen karşılama/ayarlar ve doğrulanmış yerel tutar girişi eklendi. Adapty ile bir defalık Pro ve CSV, Amplitude olayları ve isteğe bağlı Crashlytics gerçek SDK'larla derleniyor. Dokuz model birim testi macOS'ta geçti ve imzasız iOS Release paketi üretildi. Cihaz görünümü ve canlı SDK akışları doğrulanmadı. Yayın için imzalama, servis yapılandırması, canlı URL'ler, cihaz testi ve App Store Connect adımları açık; `docs/APP_STORE_TESLIM.md` ve `docs/SERVIS_KURULUMU.md` güncel başvuru noktaları.
