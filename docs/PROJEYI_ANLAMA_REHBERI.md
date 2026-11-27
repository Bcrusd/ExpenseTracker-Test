# iExpense’i baştan sona anlama rehberi

**Kodun incelendiği tarih: 16 Ekim 2026**

Bu rehber, şu anda projende bulunan kodu anlatıyor. Örnekleri ezberlemen gerekmiyor. Her bölümde “Bu kod hangi problemi çözüyor?” sorusunu cevaplamaya çalış.

Bu dosyadaki örnekler açıklama içindir; hepsini projeye yeniden yapıştırma. Uygulama kodun bu rehber hazırlanırken değiştirilmedi. Yeni bir derleme veya test çalıştırılmadı; anlatım mevcut kaynak dosyaları okunarak hazırlandı.

**Mevcut durumun önemli ayrıntısı:** Harcamaya basınca bilgileri dolu form açılıyor. Ancak düzenleme Save’i henüz yazılmadı. Şu an bu formda Save’e basmak eski kaydı değiştirmek yerine yeni harcama ekler. Bu, IEXP-004B’nin henüz tamamlanmayan kısmı.

## Okuma yolu

Tek oturuşta bitirmeye çalışma. Üç parçaya bölebilirsin:

1. **Büyük resim:** 1–6. bölümler. Dosyalar, model ve ortak liste.
2. **Ekran ve veri akışı:** 7–15. bölümler. State, Binding, form, Save, saklama ve yükleme.
3. **Düzenleme ve test:** 16–22. bölümler. Şu anki geliştirme, testler, hata örnekleri ve tekrar.

Okurken yanında Xcode açık olabilir. İlgili kodu bulman yeterli; yeni özellik eklemene gerek yok.

## 1. Uygulama şu anda ne yapıyor?

Bir harcamanın adını, kategorisini, tutarını, para birimini ve tarihini giriyorsun. Save’e basınca harcama listeye ekleniyor. Liste cihazda saklanıyor. Uygulamayı tekrar açınca kayıtlar geri okunuyor. Listeden harcama silebiliyorsun.

Örnek harcama:

| Bilgi | Değer |
|---|---|
| Kimlik | UUID ile oluşturulan bir değer |
| Ad | Kahve |
| Kategori | Personal |
| Tutar | 120 |
| Para birimi | TRY |
| Tarih | Seçtiğin gün |

Bu bilgiler tek bir **`ExpenseItem`** değerinde bir arada tutuluyor.

**Şu anda bulunanlar:**

- Yeni harcama formu ve liste.
- Kategori, para birimi ve tarih seçimi.
- Boş isim ve sıfır/negatif tutar kontrolü.
- UserDefaults ile saklama ve yeniden yükleme.
- Eski kayıtlarda eksik para birimi/tarih için varsayılan değer.
- Harcama seçimi ve bilgileri dolu form açma.
- Modelin JSON’a dönüşümünü kontrol eden iki test.

**Henüz bulunmayanlar:**

- Mevcut kaydı gerçekten güncelleyen Save işlemi.
- Aylık raporlar, bütçe, fiş tarama.
- Onboarding, paywall, settings ve tamamlanmış tasarım.
- Adapty, Amplitude, Firebase Crashlytics entegrasyonları.
- SwiftData geçişi, TestFlight ve App Store yayını.

Bu gelecek işler planımızda duruyor. Temel davranışları anlayarak ilerliyoruz.

## 2. Hangi dosya hangi işi yapıyor?

| Dosya | İçindekiler | Ne zaman bakmalısın? |
|---|---|---|
| `iExpense/iExpenseApp.swift` | Uygulamanın giriş noktası | İlk açılan ekranı anlamak için |
| `iExpense/ContentView.swift` | `ExpenseItem`, `Expenses`, `ContentView` | Modeli, saklamayı ve ana listeyi anlamak için |
| `iExpense/AddView.swift` | Form ve Save işlemi | Kullanıcı girişini ve doğrulamayı anlamak için |
| `iExpenseTests/iExpenseTests.swift` | İki model testi | Encode/decode davranışını doğrulamak için |
| `iExpenseUITests/` | Başlangıç UI test şablonları | Ekran testleriyle daha sonra ilgileneceğiz |
| `PROJE_YONETIMI.md` | Aktif task ve kabul kayıtları | Sıradaki işimizi görmek için |
| `CALISMA_PLANI.md` | Uzun vadeli yol haritası | App Store’a giden aşamaları görmek için |

`ContentView.swift` dosyasının adı, içinde yalnızca ContentView bulunması gerektiği anlamına gelmez. Şimdilik dersin yapısına yakın kalmak için model ve liste sınıfı da orada. Daha sonra gerekirse ayırabiliriz.

## 3. Uygulama nereden başlıyor?

```swift
@main
struct iExpenseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

- `@main`: Uygulamanın giriş noktası.
- `App`: SwiftUI uygulamasının temel yapısını tanımlayan protokol.
- `WindowGroup`: Uygulama penceresinin içeriğini tanımlar.
- `ContentView()`: Başlangıç ekranını oluşturur.

Burada henüz harcama kaydetmiyoruz. Sadece uygulamanın ilk ekranını belirliyoruz.

```text
Uygulama açılır
    ↓
iExpenseApp
    ↓
ContentView
    ↓
Expenses nesnesi hazırlanır; kayıtlar okunur
    ↓
Liste gösterilir
```

## 4. Model: ExpenseItem

Model, ekranın görüntüsünü değil, bir harcamanın verilerini tanımlar.

```swift
struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
    let currencyCode: String
    let date: Date
    // Initializer ve decoder da bu struct'ın içinde.
}
```

| İfade | Anlamı |
|---|---|
| `struct` | Bir değer türü tanımlıyoruz. |
| `String` | Metin: `"Kahve"`, `"TRY"`. |
| `Double` | Ondalıklı sayı: `120.5`. |
| `Date` | Bir zaman noktası. Ekranda gün olarak biçimlendirebiliriz. |
| `UUID` | Kayıtları birbirinden ayırt etmek için kullanılan kimlik türü. |
| `let` | Oluşturulduktan sonra bu özelliğe yeniden değer atanamaz. |
| `var` | Değiştirilebilir bir özellik. |

`Identifiable`, kaydın `id` ile tanımlanabilmesini ister. Kimliği üreten şey protokol değil, burada kullandığımız **`UUID()`** çağrısıdır.

İki harcamanın adı aynı olabilir:

```text
id: A…  name: Kahve  amount: 120
id: B…  name: Kahve  amount: 120
```

Bunlar aynı bilgilerle oluşturulmuş iki farklı kayıttır. Silme ve düzenlemede ad yerine kimliği kullanmamızın nedeni bu.

`Codable`, modelin encode/decode edilebilmesini sağlar. Ayrıntısını 13. bölümde göreceğiz.

## 5. Normal initializer: Yeni harcamayı oluşturmak

Initializer, modelin başlangıç değerlerini hazırlayan koddur.

Projendeki initializer’ın okunması kolay biçimi:

```swift
init(
    id: UUID = UUID(),
    name: String,
    type: String,
    amount: Double,
    currencyCode: String,
    date: Date = Date()
) {
    self.id = id
    self.name = name
    self.type = type
    self.amount = amount
    self.currencyCode = currencyCode
    self.date = date
}
```

Örnek kullanım:

```swift
let item = ExpenseItem(
    name: "Kahve",
    type: "Personal",
    amount: 120,
    currencyCode: "TRY"
)
```

Bu çağrıdan sonra:

```swift
item.name         // "Kahve"
item.amount       // 120
item.currencyCode // "TRY"
```

Çağrıda `id` ve `date` vermedik. Varsayılan parametreler kullanılır:

- `id: UUID = UUID()`: Kimlik verilmezse yeni UUID oluşturulur.
- `date: Date = Date()`: Tarih verilmezse çağrının yapıldığı an kullanılır.

### self ne demek?

```swift
self.name = name
```

- Soldaki `self.name`: Oluşturulan harcamanın özelliği.
- Sağdaki `name`: Initializer’a gelen parametre.

Türkçesi: “Dışarıdan gelen adı bu harcamanın adı olarak sakla.”

### İki farklı init neden var?

| Initializer | Kim kullanıyor? | Girdi |
|---|---|---|
| `init(id:name:type:amount:currencyCode:date:)` | Save kodumuz ve testler | Swift değerleri |
| `init(from:)` | JSONDecoder | Kodlanmış kayıttan okunacak alanlar |

Normal init ile yeni kayıt oluştururuz. Decoder initializer’ı ile saklanmış kaydı yeniden oluştururuz.

## 6. Ortak liste: Expenses

```swift
@Observable
class Expenses {
    var items = [ExpenseItem]() {
        didSet {
            // Listeyi saklama kodu.
        }
    }

    init() {
        // Kaydedilmiş listeyi okuma kodu.
    }
}
```

**`ExpenseItem` tek bir harcama; `Expenses` bütün harcamaları taşıyan nesne.**

```swift
var items = [ExpenseItem]()
```

“İçinde ExpenseItem değerleri bulunacak boş bir dizi oluştur” demek.

```text
Expenses nesnesi
└── items dizisi
    ├── Kahve harcaması
    ├── Market harcaması
    └── Ulaşım harcaması
```

### struct ve class neden farklı?

`ExpenseItem` bir struct: bir harcamanın değerlerini temsil ediyor. Form için bir kaydı aldığımızda, form alanlarını değiştirmek kendiliğinden ana listedeki struct'ı değiştirmez.

`Expenses` bir class: ekranlar aynı nesneye referans verebiliyor. ContentView ve AddView aynı nesneyi kullanınca aynı `items` listesini değiştiriyorlar.

```swift
AddView(expenses: expenses)
```

Burada ana ekrandaki nesneyi forma veriyoruz.

```swift
AddView(expenses: Expenses())
```

Bu çağrı ise yeni bir nesne oluşturur. Uygulamanın gerçek ekleme akışında bunu kullanmıyoruz. Preview’da var; preview hakkında 20. bölümdeki notu oku.

## 7. State, Observable ve Binding birbirinden nasıl ayrılıyor?

Üçü ilişkili ama aynı görevi yapmıyor.

| Araç | Bu projedeki görevi |
|---|---|
| `@State` | View'ın kimliği boyunca yerel durumunu korur. |
| `@Observable` | Model özelliklerinin değişiminin SwiftUI tarafından takip edilebilmesini sağlar. |
| `Binding` | Bir kontrolün başka yerde tutulan değeri okuyup değiştirmesini sağlar. |

### Ana ekrandaki State

```swift
@State private var expenses = Expenses()
@State private var showingAddExpense = false
@State private var selectedExpense: ExpenseItem?
```

- `expenses`: Ortak liste nesnesini tutar.
- `showingAddExpense`: Ekleme formu açık mı?
- `selectedExpense`: Hangi kayıt seçildi? Seçim yoksa `nil`.

SwiftUI, view değerlerini gerektiğinde yeniden oluşturabilir. State, bu yeniden oluşturmalarda ilgili view kimliği için durumu korur. `@State`, veriyi cihazda kalıcı olarak saklayan mekanizma değildir.

### Formdaki State

```swift
@State private var name = ""
@State private var amount = 0.0
```

Bunlar kullanıcının formdaki **taslak girişleri**. İsmi yazarken henüz listeye kaydetmiyoruz.

### Observable

ContentView, `expenses.items` değerini okuyarak listeyi gösterir. `@Observable`, bu okunan özelliğin değişiminin izlenmesini sağlar; SwiftUI gerektiğinde ilgili görünümü günceller.

`@Observable` tek başına kalıcı kayıt yapmaz. Kalıcı kayıt işini bizim `didSet` içindeki kodumuz yapıyor.

### Binding ve dolar işareti

```swift
TextField("Name", text: $name)
```

`name`, metnin mevcut değeridir. `$name`, TextField’ın bu değeri okuyup değiştirebilmesi için Binding sağlar.

```text
State: name = "Kahve"
        ↕ Binding
TextField: ekranda Kahve yazıyor
```

Kullanıcı “Market” yazınca TextField Binding üzerinden state’i günceller.

Binding kendiliğinden UserDefaults’a yazmaz. Yalnızca bağlandığı değere erişim sağlar.

## 8. Optional, nil, ? ve ??

```swift
let expense: ExpenseItem?
```

Bu alan ya bir harcama taşır ya da **`nil`**, yani değer yok durumundadır.

| Değer | Formdaki anlamı |
|---|---|
| `nil` | Yeni harcama ekliyoruz. |
| Bir ExpenseItem | Seçilen harcamayı düzenlemeye hazırlanıyoruz. |

```swift
expense?.name
```

“Harcama varsa adını al; harcama yoksa sonuç nil olsun.” Bu kullanıma optional chaining denir.

```swift
expense?.name ?? ""
```

“Adı alabildiysen kullan; sonuç nil ise boş metin kullan.”

`??` yalnızca nil durumunda sağındaki değeri kullanır. Boş metin veya sıfır otomatik olarak nil değildir.

```text
expense var, adı Kahve → Kahve
expense yok           → ""
expense var, adı ""   → "" (özellik mevcut; sadece metin boş)
```

## 9. Ana liste nasıl çiziliyor?

```swift
ForEach(expenses.items) { item in
    // Bir satırın görünümü.
}
```

Her harcama için satır içeriği oluşturuyoruz. `item`, o satırdaki harcamanın adı olarak seçtiğimiz yerel parametre.

```swift
HStack {
    VStack(alignment: .leading) {
        Text(item.name)
        Text(item.type)
    }
    Spacer()
    Text(item.amount, format: .currency(code: item.currencyCode))
}
```

- `HStack`: İçeriği yatay yerleştirir.
- `VStack`: İçeriği dikey yerleştirir.
- `Spacer`: Kalan alanı kullanarak soldaki bilgiler ile sağdaki tutarı ayırır.
- `.font`, `.foregroundStyle`: Görünümü değiştirir; kaydedilen veriyi değiştirmez.

`body: some View`, ekrandaki görünümün tarifidir. `body` içine kalıcı veri yazma gibi yan etkiler koymuyoruz. Save ve dokunma işlemleri kendi closure'larında çalışıyor.

Tutarı gösterme:

```swift
Text(item.amount, format: .currency(code: item.currencyCode))
```

`120` ile `"TRY"` bilgisi para biçiminde gösterilir. Tam sembol, ayraç ve sıralama cihazın dil/bölge ayarına bağlıdır. Bu satır kur dönüşümü yapmaz.

Tarihi gösterme:

```swift
Text(item.date, format: .dateTime.day().month().year())
```

Date değerini gün/ay/yıl olarak biçimlendirir. Modelde metin değil, Date saklanır. Tarihin takvim günü olarak yorumlanması cihazın takvim/saat dilimiyle ilişkilidir.

## 10. İki sheet neden var?

### Yeni harcama

```swift
showingAddExpense = true
```

Artı butonu bu değeri değiştirir. Şu sheet bunu izler:

```swift
.sheet(isPresented: $showingAddExpense) {
    AddView(expenses: expenses)
}
```

Bu, Bool ile yönetilen açılıştır: true ise göster, false ise gösterme.

### Seçilen harcama

Satıra basınca:

```swift
selectedExpense = item
```

Şu sheet seçilen kaydı kullanır:

```swift
.sheet(item: $selectedExpense) { expense in
    AddView(expenses: expenses, expense: expense)
}
```

Bu, seçim değeriyle yönetilen açılıştır: nil ise seçim yok; bir kayıt varsa onun için form göster. SwiftUI sheet kapatılınca binding üzerinden seçimi nil yapar.

`.contentShape(Rectangle())`, satırın boşluklarını da dokunma alanına katıyor. `.onTapGesture`, dokunulunca ne yapılacağını belirtiyor.

Her iki yol aynı AddView ekranını kullanır. Fark, birinde mevcut kayıt verilmesi, diğerinde verilmemesidir.

## 11. Form başlangıç değerlerini nasıl alıyor?

```swift
init(expenses: Expenses, expense: ExpenseItem? = nil) {
    self.expenses = expenses
    self.expense = expense

    _name = State(initialValue: expense?.name ?? "")
    _type = State(initialValue: expense?.type ?? "Personal")
    _amount = State(initialValue: expense?.amount ?? 0)
    _currencyCode = State(initialValue: expense?.currencyCode ?? "USD")
    _date = State(initialValue: expense?.date ?? Date())
}
```

Örneğin mevcut kaydın adı “Kahve” ise form o adla başlar. Kayıt verilmediyse form boş isimle başlar.

### name, $name ve _name farkı

| Yazım | Ne için kullanıyoruz? |
|---|---|
| `name` | Formdaki mevcut String değerini okumak/yazmak için |
| `$name` | TextField'a Binding vermek için |
| `_name` | Initializer içinde State yapısının başlangıcını hazırlamak için |

`_name = State(initialValue: ...)`, “Bu formun isim state’ini şu başlangıç değeriyle hazırla” der.

Bu sürekli bir bağlantı değildir. Seçilen harcamanın verileri taslak state'e başlangıç olarak alınır. Kullanıcı formda yazarken ana listedeki kayıt otomatik değişmez.

SwiftUI State başlangıç değeri ilgili view kimliğinin ilk state kurulumu içindir; initializer'ın her değerlendirilmesinde mevcut kullanıcı girdisini sıfırlamak için kullanılmaz.

Bu ayrıntının sonucu: Kaydetmeden formu kapatınca yapılan taslak değişiklikler ana listeye yazılmaz.

## 12. Form kontrolleri ve doğrulama

### TextField

```swift
TextField("Amount", value: $amount, format: .number)
    .keyboardType(.decimalPad)
```

Burada sayısal giriş alıyoruz. Para birimi ayrı Picker’dan geliyor. Daha önce `.currency(...)` biçimlendirilmiş girişte TRY seçince tutarın 0 kalması gözlendi; `.number` kullanınca senin denemende düzeldi.

Klavyeyi decimalPad yapmak, bütün geçersiz girişleri engellemez. Yapıştırma veya sayı olarak ayrıştırılamayan metin gibi durumlar ayrıca ele alınmalı. Mevcut kontrol Double değerini doğruluyor; ekrandaki ham metin için eksiksiz doğrulama henüz yok.

### Picker

```swift
Picker("Currency", selection: $currencyCode) {
    ForEach(currencies, id: \.self) { code in
        Text(code)
    }
}
```

- `currencies`: `USD`, `TRY`, `EUR` seçenekleri.
- `selection`: Seçili değerin Binding’i.
- `code`: O sıradaki seçeneğe verdiğimiz isim.
- `id: \.self`: Burada her String değerini kendi kimliği olarak kullanır. Seçenekler bu dizide benzersizdir.

Şu iki closure aynı işi yapar:

```swift
{ code in Text(code) }
{ Text($0) }
```

`$0`, closure’ın ilk parametresidir. **`$0` bir Binding değildir.** `$currencyCode` ise State'in Binding erişimidir. Aynı sembolü içermeleri aynı anlamı taşıdıkları anlamına gelmez.

### DatePicker

```swift
DatePicker(
    "Date",
    selection: $date,
    in: ...Date(),
    displayedComponents: .date
)
```

Seçim state’e yazılır. `...Date()` üst sınırı şu an yapar; `.date` yalnızca tarih bileşenlerini gösterir. Saat alanı görünmese de Date bir zaman noktası olarak saklanır.

### Computed property

```swift
var isNameValid: Bool {
    !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
}
```

Bu özellik ayrı bir doğru/yanlış değer saklamıyor. Okunduğunda mevcut `name` üzerinden hesaplıyor.

İşlem sırası:

```text
"   " → kenar boşluklarını temizle → "" → isEmpty: true → ! ile false
" Kahve " → temizle → "Kahve" → isEmpty: false → ! ile true
```

Bu kontrol `name` değerini değiştirmez. Sadece temizlenmiş halini kontrol eder.

```swift
var isAmountValid: Bool {
    amount > 0 && amount.isFinite
}

var isFormValid: Bool {
    isNameValid && isAmountValid
}
```

`&&`, iki koşulun da doğru olmasını ister. `isFinite`, sonsuz ve NaN değerlerini dışarıda bırakır.

| İsim | Tutar | Form geçerli mi? |
|---|---:|---|
| Boş | 12 | Hayır |
| Yalnızca boşluk | 12 | Hayır |
| Kahve | 0 | Hayır |
| Kahve | -5 | Hayır |
| Kahve | 12 | Evet |

### disabled, guard ve hata açıklaması

```swift
.disabled(!isFormValid)
```

Form geçersizken Save butonunu kapatır.

```swift
guard isFormValid else { return }
```

Save kodunun içine ulaşılırsa kuralı yeniden kontrol eder. Geçersizse closure'dan çıkar; kayıt veya dismiss çalışmaz.

```swift
if !isAmountValid {
    Text("Sıfırdan büyük bir tutar giriniz.")
}
```

Bu ise kullanıcıya sebebini anlatır. `if` burada koşula göre görünüm ekler. Hata açıklamaları şu an form ilk açıldığında da görünür; etkileşim sonrası gösterim daha sonra düşünülebilir.

## 13. Save'e basınca tam olarak ne oluyor?

Mevcut Save kodunun satırlara ayrılmış hali:

```swift
guard isFormValid else { return }

let item = ExpenseItem(
    name: name.trimmingCharacters(in: .whitespacesAndNewlines),
    type: type,
    amount: amount,
    currencyCode: currencyCode,
    date: date
)

expenses.items.append(item)
dismiss()
```

“  Kahve  ”, 120 TRY, dün örneğini izleyelim:

1. Formdaki state değerleri kontrol edilir.
2. İsim temizlenir; “Kahve” olur.
3. Normal initializer ile tek ExpenseItem oluşturulur.
4. `id` verilmediği için yeni UUID kullanılır.
5. `append`, bu değeri ortak listenin sonuna ekler.
6. `items` değiştiği için `didSet` içindeki saklama kodu çalışır.
7. `dismiss()` formu kapatır.
8. SwiftUI, gözlemlediği liste değişikliğini kullanarak listeyi günceller.

```text
AddView state'i
    ↓ doğrulama
ExpenseItem oluştur
    ↓ append
Expenses.items değişir
    ├── didSet → JSONEncoder → UserDefaults
    └── Observation → SwiftUI ilgili görünümü günceller

dismiss → form kapanır
```

`dismiss`, `@Environment(\.dismiss)` üzerinden bulunduğu sunumu kapatma eylemidir. Veriyi kaydetmez.

### Bir satır kaldırılırsa ne olur?

| Kaldırılan | Sonuç |
|---|---|
| `append(item)` | Model oluşturulur ama listeye eklenmez; dismiss ekranı kapatır. |
| `dismiss()` | Kayıt eklenir, form otomatik kapanmaz. |
| UserDefaults'a yazma | Liste bellekte değişir; kalıcı saklama yapılmaz. |

**Şu an düzenleme formunun Save'i de aynı kodu kullanıyor.** Dolayısıyla yeni UUID ile yeni kayıt ekliyor. Sonraki işimiz bu ayrımı yazmak.

## 14. JSON, Data, Codable ve UserDefaults

Bu dört kavramı birbirinden ayıralım:

| Kavram | Görevi |
|---|---|
| JSON | Verinin anahtar/değerlerle temsil edildiği biçim. |
| Data | Kodlanmış baytları taşıyan Swift türü. |
| Codable | Modelin encode/decode edilebilmesini tanımlayan protokoller bütünü. |
| UserDefaults | Anahtarlarla değer sakladığımız cihazdaki sistem. |

Encode:

```swift
let encoded = try? JSONEncoder().encode(items)
```

Swift harcama listesini JSON biçiminde Data’ya çevirir. Sonra:

```swift
UserDefaults.standard.set(encoded, forKey: "Project7Items")
```

Bu Data'yı `Project7Items` anahtarıyla saklar. Her harcamayı ayrı ayrı eklemiyoruz; her değişiklikte **bütün listenin** kodlanmış hali yazılıyor.

```text
Swift dizisi → JSONEncoder → Data → UserDefaults["Project7Items"]
```

Bu işlem `didSet` içindedir. Listeye ekleme, listeden silme veya listedeki değeri değiştirme sonrasında saklama yapılır. Ekrandaki metin rengi değişince yapılmaz.

Örnek bir kaydın JSON temsili:

```json
{
  "id": "D5C4C1D2-6C0C-4B1F-9A2E-000000000001",
  "name": "Kahve",
  "type": "Personal",
  "amount": 120,
  "currencyCode": "TRY",
  "date": 721692800
}
```

Tarih burada örnek sayısal JSON değeridir. Projede özel tarih stratejisi ayarlamadık; varsayılan JSONEncoder Date’i 1 Ocak 2001 referansına göre saniye olarak kodlar. Bunu testte kullandığımız **1970 referanslı oluşturma yöntemiyle karıştırma**. İkisi aynı Date değerini farklı referanslarla ifade edebilir. Tarihi kullanıcıya göstermek için bu sayıyı elle işlemiyoruz.

`Project7Items`, bütün listenin UserDefaults anahtarı. JSON içindeki `name`, `amount`, `date` ise tek kaydın alan anahtarlarıdır.

Önceki proje sürümünün `Items` anahtarı ayrı tutuluyor. Mevcut kod onu yüklemiyor veya değiştirmiyor. O eski verileri taşıma işlemi henüz yazılmadı.

## 15. Yeniden açılış, decoder ve eski kayıtlar

Uygulama yeniden açıldığında bellekteki eski nesneye devam etmiyoruz. Yeni Expenses nesnesi oluşturulurken initializer kayıtları okuyor:

```swift
init() {
    if let savedItems = UserDefaults.standard.data(forKey: "Project7Items") {
        if let decodedItems = try? JSONDecoder().decode(
            [ExpenseItem].self,
            from: savedItems
        ) {
            items = decodedItems
            return
        }
    }

    items = []
}
```

- İlk `if let`: Bu anahtarda Data varsa devam et.
- `[ExpenseItem].self`: Decoder'dan tek harcama değil, harcama dizisi istiyoruz. `.self` burada türü ifade eder.
- İkinci `if let`: Decode başarılıysa elde edilen diziyi kullan.
- `return`: Initializer’dan çık; en alttaki boş liste atamasına geçme.
- Veri bulunamaz veya okunamazsa bellek listesi boş olur.

Initializer içinde doğrudan `items` başlangıç değerini hazırlamak normal ekleme gibi `didSet` kaydını tetiklemez. Yükleme ile kullanıcı değişikliği ayrı akışlardır.

```text
UserDefaults → Data → JSONDecoder → [ExpenseItem] → items → ekran
```

### CodingKeys

```swift
enum CodingKeys: String, CodingKey {
    case id, name, type, amount, currencyCode, date
}
```

JSON ile model arasındaki alan anahtarlarını tanımlar. `case name`, `"name"` anahtarıdır. Modelle isimler aynı; burada özel decoder'da anahtarları açıkça kullanıyoruz.

### Decoder initializer

```swift
init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    // Alanların okunması.
}
```

`container`, kaydın anahtarlı alanlarına erişim sağlar. JSONDecoder bu initializer’ı çağırır; Save çağırmaz.

```swift
name = try container.decode(String.self, forKey: .name)
```

“name alanını String olarak oku.” Alan yoksa veya yanlış türdeyse hata verebilir.

```swift
currencyCode = try container.decodeIfPresent(
    String.self,
    forKey: .currencyCode
) ?? "USD"
```

Alan yoksa/null ise nil; sonra USD varsayımı. TRY varsa TRY korunur. Alan varsa ama yanlış türdeyse decodeIfPresent de hata verebilir.

```swift
date = try container.decodeIfPresent(Date.self, forKey: .date) ?? Date()
```

Eksik tarih için okuma anını kullanır. Eski harcamanın gerçek tarihini geri bulmaz. Tarihsiz veri yeniden okunursa yeni bir fallback zamanı oluşabilir; aylık raporlar öncesi bu sınırı tekrar değerlendireceğiz.

### try, throws ve try?

| İfade | Anlamı |
|---|---|
| `throws` | Fonksiyon/initializer hata ile sonlanabilir. |
| `try` | Hata verebilen işlemi çağırır; oluşan hatayı üst çağrıya iletebilir. |
| `try?` | Başarı sonucunu optional yapar; hata durumunda nil döndürür. |

Mevcut Expenses yüklemesinde `try?` kullanıldığı için hata detayını kullanıcıya göstermiyoruz. Decode başarısız olunca ekran boş olabilir; bu tek başına saklanan verinin silindiği anlamına gelmez. Ancak boş listeyi daha sonra kaydetmek eski verinin üzerine yazabilir. Daha sağlam hata/kurtarma davranışı IEXP-005 konusu.

**Özel decoder yazdık diye encoder'ı da elle yazmak zorunda değiliz.** Mevcut özellikler ve CodingKeys sayesinde encode tarafını Swift otomatik üretebiliyor.

## 16. Silme nasıl çalışıyor?

```swift
.onDelete(perform: removeItems)
```

Liste, silinen satırların konumlarını `removeItems` fonksiyonuna verir:

```swift
func removeItems(at offsets: IndexSet) {
    expenses.items.remove(atOffsets: offsets)
}
```

`IndexSet`, silinecek dizi konumlarını taşır. Örneğin ilk satırın konumu 0’dır.

Liste değişince `didSet` yeni listeyi saklar. Burada ayrı bir “UserDefaults’tan bu satırı sil” işlemi yapmıyoruz; listenin güncel halini yazıyoruz.

Mevcut liste doğrudan `expenses.items` sırasını gösterdiği için konumlar uyuşuyor. İleride listeyi filtreler veya farklı sıralarsak, gösterilen konum ile ana dizinin konumu farklı olabilir; silmeyi kimlik üzerinden ele almamız gerekebilir.

## 17. Düzenleme neden henüz bitmedi?

Şu ana kadar şu bağlantıyı kurduk:

```text
Satıra bas
    ↓
selectedExpense = item
    ↓
sheet(item:) açılır
    ↓
AddView mevcut kaydı alır
    ↓
State alanları kayıttan hazırlanır
    ↓
Kullanıcı taslağı değiştirir
```

**Formu doldurmak ile kaydı güncellemek farklı işlerdir.**

Şu anda Save, her durumda append yapar. Düzenlemenin tamamlanmış halinde ihtiyaç duyacağımız kural:

```text
expense nil ise:
    Yeni kayıt oluştur → listeye ekle

expense mevcutsa:
    Aynı id'li kaydı bul → güncellenmiş değerle yer değiştir
```

Bu bölüm hedef davranışı anlatır; henüz mevcut kod değildir.

Örnek:

```text
Önce: id=A, ad=Kahve, tutar=120 TRY
Sonra: id=A, ad=Kahve, tutar=150 TRY
```

Doğru düzenlemede kimlik A kalır ve liste sayısı artmaz. Yeni UUID ile append yaparsak iki ayrı harcama olur.

Model özellikleri let diye hepsini var yapmak zorunda değiliz. Aynı id’yi vererek yeni bir ExpenseItem değeri oluşturabilir ve dizideki eski değerin yerine koyabiliriz.

Henüz yazmadığımız `firstIndex(where:)`, belirli koşulu karşılayan ilk elemanın konumunu bulmamıza yarayacak. Arama adı değil id’yi karşılaştırmalı. Kayıt artık bulunamıyorsa yanlış satıra yazmak veya yeni kayıt eklemek yerine kullanıcıya durumu anlatacağız.

Formun başlığı şu an düzenlemede de “Add new expense”. Düzenleme Save’iyle birlikte başlığı ve iptal davranışını da tamamlayacağız.

## 18. Testler neyi kontrol ediyor?

Test, belirli koşulu kodla çalıştırıp beklenen sonucu kontrol eder. “Uygulamadaki her şey doğru” garantisi vermez; yazdığımız senaryoyu denetler.

Genel düzen:

```text
Hazırla → İşlemi çalıştır → Sonucu kontrol et
```

### Test 1: Yeni kayıt round trip

`expenseRoundTripPreservesFields()`:

1. Sabit bir Date oluşturur.
2. TRY para birimli harcama oluşturur.
3. Encode eder.
4. Decode eder.
5. id/ad/kategori/tutar/para birimi/tarihi karşılaştırır.

```swift
let fixedDate = Date(timeIntervalSince1970: 1_700_000_000)
```

Bu, 1970’ten itibaren verilen saniyeye karşılık gelen sabit bir zaman noktası. Her testte aynı değeri elde ediyoruz. Bu sayı kur veya tutar değildir.

```swift
#expect(decoded.date == fixedDate)
```

“JSON’dan geri gelen tarih, verdiğim tarihle aynı olmalı.”

### Test 2: Eski kayıt

`oldExpenseWithoutCurrencyUsesUSD()` içinde para birimi ve tarihi olmayan JSON var.

Beklentiler:

- Para birimi USD olur.
- Eksik tarih nedeniyle decode başarısız olmaz.
- id/ad/kategori/tutar korunur.
- Verilen tarih, decode öncesi ve sonrası aldığımız zamanların arasında kalır.

```swift
let beforeDecoding = Date()
let decoded = try JSONDecoder().decode(ExpenseItem.self, from: data)
let afterDecoding = Date()

#expect(decoded.date >= beforeDecoding)
#expect(decoded.date <= afterDecoding)
```

Yeni `Date()` çağrılarını eşitlik için karşılaştırmıyoruz. Her çağrı farklı bir anda çalışır. Test normal ilerleyen sistem saati varsayımıyla bu aralığı kontrol eder; ileride zaman bağımlılığını daha kontrollü test etmeyi öğrenebiliriz.

### Testte gördüğün araçlar

| Kod | Görevi |
|---|---|
| `import Testing` | Swift Testing araçlarını kullanmak. |
| `@testable import iExpense` | Uygulama modülündeki internal tiplere testten erişmek. |
| `@Test` | Fonksiyonu test olarak tanımlamak. |
| `#expect(koşul)` | Koşul yanlışsa test başarısızlığı bildirmek. |
| `""" ... """` | Çok satırlı metin oluşturmak. |
| `Data(json.utf8)` | JSON metnini UTF-8 baytlarına çevirmek. |

`#expect(decoded.amount == 12)` koşulunu geçici olarak 13 yaptığında testin başarısız olduğunu gördün. Bu, kontrolün gerçekten devreye girdiğini anlamanın küçük bir yoluydu.

### MainActor neden testte var?

Projende uygulama hedefinin varsayılan actor izolasyonu MainActor. Test struct'ına `@MainActor` ekleyerek modelin actor'a bağlı işlemlerini uygun bağlamdan çağırdık. Actor izolasyonu erişim ve eşzamanlı çalışma kurallarıyla ilgili; JSON’a yeni alan ekleyen bir özellik değildir.

Bu konu şimdilik ayrıntılı concurrency öğrenmeni gerektirmiyor. Modelin ileride UI’dan bağımsızlığı ele alınırken bu kararı tekrar değerlendireceğiz.

### Bu iki test neyi kontrol etmiyor?

- Kullanıcının Picker’a dokunmasını.
- Save butonunun ekranda kapanmasını.
- UserDefaults’a gerçekten yazmayı.
- Uygulama kapatılıp açılınca kayıtları yüklemeyi.
- Düzenlemenin kayıt sayısını korumasını.

İki test doğrudan modelle çalışıyor, `Expenses()` oluşturmuyor. Bu yüzden gerçek uygulama kayıtlarına dokunmuyorlar. UI kontrollerini sen manuel denedin; depolama ve düzenleme için ileride uygun ayrı kontroller yazılabilir.

## 19. Daha önce karşılaştığımız hatalar ne anlatıyordu?

### Missing argument for parameter 'currencyCode'

Modele zorunlu parametre ekledin ama bir oluşturma çağrısı henüz vermiyordu. Çözüm ilgili çağrıya para birimini aktarmaktı.

### Return from initializer without initializing all stored properties

Modele `date` ekledin. Normal initializer dolduruyordu ama decoder initializer'ı doldurmuyordu. Her initializer bitmeden gerekli bütün özellikler hazır olmalı.

### fixedDate tanımlanmadan kullanıldı

Yerel değişkeni önce oluşturmak gerekir:

```swift
let fixedDate = Date(timeIntervalSince1970: 1_700_000_000)
let item = ExpenseItem(
    name: "Kahve",
    type: "Personal",
    amount: 12,
    currencyCode: "TRY",
    date: fixedDate
)
```

### TRY tutarı 0 kaldı

Para birimiyle biçimlendirilmiş düzenlenebilir alan yerine `.number` kullandık; para birimini ayrı seçime bıraktık. Sayıyı girmek ile parayı göstermek farklı ihtiyaçlar.

### Actor izolasyonu hatası

Model işlemleri ile testin çalışma bağlamı uyuşmuyordu. `@MainActor` ekleyince model testleri çalıştı. Sonraki görünen hata aynı metin olmayabilir; güncel hata çıktısını okumak gerekir.

Hata okuma alışkanlığı: Önce dosya/satır → sonra mesaj → sonra o satırın hangi veriyi beklediği. Rastgele kod eklemek yerine en küçük eksik bağlantıyı bul.

## 20. Preview ve şu anki sınırlar

```swift
#Preview {
    AddView(expenses: Expenses())
}
```

Preview, Xcode’da ekranı önizlemeye yarar. `Expenses()` constructor'ı burada da aynı saklama kodunu kullanır. Preview'ın uygulamadan ayrı bir çalıştırma ortamı olabilir; onu izole test verisi olarak kabul etme. Preview içinden Save’e basmak o ortamın UserDefaults alanına yazabilir. Daha sonra örnek verili, saklamadan çalışan preview düzeni kurabiliriz.

Şimdiki teknik sınırlarımız:

- Tutar Double; Decimal değerlendirmesi sonraki iş.
- Kur dönüşümü yok; farklı para birimlerini doğrudan toplamayacağız.
- Eksik eski tarih için “şimdi” varsayımı var.
- UserDefaults okuma/yazma hataları kullanıcıya sunulmuyor.
- Formdaki ham sayı metninin bütün geçersiz durumları ele alınmış değil.
- Düzenleme kaydı güncelleme aşamasına gelmedi.
- İleri tasarım ve SDK'lar henüz eklenmedi.

Bunlar öğrenme sürümünün mevcut sınırları. Yayın öncesinde ilgili tasklarda ele alınacak.

## 21. App Store hedefiyle bu temel nasıl birleşiyor?

Şimdiki çalışma ürünün en temel halkasını kuruyor: güvenilir harcama kaydı.

| Aşama | Şimdiki durum / sonraki iş |
|---|---|
| Veri ve form | Ekleme, silme, doğrulama, para birimi ve tarih var. Düzenleme aktif. |
| Kalıcılık | UserDefaults var; hata/kurtarma ve veri yapısı geliştirilecek. |
| Ürün özellikleri | Bütçe, raporlar, fişten öneri eklenecek. |
| Tasarım | Ekran akışları ve ortak tasarım dili hazırlanacak. |
| Ortak uygulama akışları | Launch screen, onboarding, settings, paywall tamamlanacak. |
| Adapty | Satın alma, restore ve Pro erişimi kurulacak. |
| Amplitude | Anlamlı event'ler ve kullanıcı hunisi doğrulanacak. |
| Firebase Crashlytics | Crash ve yakalanan hata raporları doğrulanacak. |
| Teslim | GitHub sunumu, TestFlight testleri ve App Store başvurusu. |

Sen mobil geliştirici olarak kodu yazıyorsun. Ben taskları ve kabul kriterlerini yönetiyor, gerektiğinde senior desteği veriyorum. Tasarım ihtiyacında designer'a somut brief hazırlanacak. Şu an öğrenme tekrarındayız; bu rehberi sindirmeden yeni kod eklemene gerek yok.

## 22. Kendini kontrol etme: örnek senaryolar

Önce cevabı okumadan akışı kendin anlatmayı dene. Bunlar sınav değil; hangi bağlantının eksik olduğunu görme aracı.

### A. Yeni kayıt

“İsim Kahve, tutar 120, para birimi TRY, tarih dün. Save'e bastım.”

Beklenen açıklama: Form state'i → doğrulama → normal initializer → ExpenseItem → ortak listeye append → didSet ile encode/saklama → dismiss → listenin güncellenmesi.

### B. Kaydetmeden kapatma

“Bir harcamaya bastım, adını değiştirdim, formu kaydırarak kapattım.”

Beklenen açıklama: Taslak state değişti, Save çalışmadı. Listedeki orijinal kayıt aynı kalır.

### C. Yeniden açılış

“Uygulamayı sonlandırıp tekrar açtım.”

Beklenen açıklama: Expenses.init → Project7Items verisini okuma → decoder → items'a yükleme. Kayıtları yükleyen bölüm didSet değildir.

### D. Eski kayıt

“JSON'da currencyCode ve date yok.”

Beklenen açıklama: Custom decoder diğer zorunlu alanları okur; eksik para birimine USD, eksik tarihe okuma anını atar. Gerçek eski tarihi veya kuru hesaplamaz.

### E. Mevcut formda düzenleyip Save

“Listeden Kahve'yi seçip tutarını değiştirdim ve mevcut kodla Save'e bastım.”

Mevcut sonuç: Yeni UUID ile ikinci kayıt eklenir. Hedef sonuç: Aynı id'li kayıt değişir, sayı artmaz. Sonraki geliştirmemiz bu.

### F. Sayı girişi ve para gösterimi

“Formda 120 girdim, TRY seçtim.”

Beklenen açıklama: Modelde sayı 120 ve kod TRY ayrı saklanır; Text bunları para biçiminde gösterir. Döviz dönüşümü yapılmaz.

## Kısa başvuru tablosu

| Görünce | Aklına gelsin |
|---|---|
| `ExpenseItem` | Tek harcama verisi |
| `Expenses` | Ekranların paylaştığı liste nesnesi |
| `items` | Harcamaların dizisi |
| `@State` | View'ın yerel durumu |
| `$name` | İsme Binding erişimi |
| `_name` | State başlangıcını initializer'da hazırlama |
| `@Observable` | Modelde okunan özelliklerin değişimini takip edebilme |
| `ExpenseItem?` | Harcama olabilir veya nil olabilir |
| `??` | nil durumunda yedek değer |
| `$0` | Closure'ın ilk parametresi; Binding değil |
| `append` | Diziye yeni eleman ekleme |
| `didSet` | Özellik değiştikten sonraki işlem |
| `dismiss` | Formu/sunumu kapatma |
| `init` | Başlangıç değerlerini hazırlama |
| `init(from:)` | Kodlanmış veriden modeli hazırlama |
| `CodingKeys` | JSON alan anahtarları |
| `encode` | Swift değerlerinden kodlanmış veri |
| `decode` | Kodlanmış veriden Swift değerleri |
| `guard` | Koşul sağlanmıyorsa işlemden erken çıkış |
| `#expect` | Testte beklenen koşulu kontrol etme |

## Okuma notlarım

```text
Okuduğum bölüm:
Kendi cümlemle ne anladım:
Kodda bulduğum örnek:
Karıştırdığım iki kavram:
Sormak istediğim soru:
```

Rehberi bitirdiğinde bütün syntax'ı hatırlamak zorunda değilsin. Şu üç ayrımı anlatabilmen yeterli bir ilk hedef:

1. Tek harcama ile ortak liste arasındaki fark.
2. Form taslağı ile kalıcı kayıt arasındaki fark.
3. Yeni kayıt eklemek ile mevcut kaydı aynı id ile güncellemek arasındaki fark.
