# Swift temelleri — Yazarak öğrenme ve başvuru notları

**Hazırlanma: 1 Kasım 2026 · Seviye: Swift temellerini yeniden kurma → mevcut iExpense kodunu okuyabilme**

Bu not, 100 Days of SwiftUI konularıyla karşılaşmış ama Swift dilini tek başına yazarken zorlanan geliştirici için hazırlandı. Kursu görmüş olmakla her konuyu bağımsız uygulayabilmek aynı şey değil. Burada UI'dan önce dilin parçalarını açıklıyoruz.

Bu, 100 günlük kursun birebir özeti veya bütün derslerin yerine geçen bir kitap değil. Geldiğimiz seviyede gereken konuları ayrıntılandıran, ileri konular için de yer bırakan kişisel çalışma defterin. Anlatım ve alıştırmalar bu proje için özgün hazırlanmıştır; Hacking with Swift, Apple Developer ve resmi Swift dil kitabı bölüm sonlarında kaynak olarak verilmiştir.

**Önceki dosyayla farkı:** `PROJEYI_ANLAMA_REHBERI.md` uygulamanın nasıl çalıştığını anlatıyor. Bu dosya, o uygulamadaki Swift ifadelerini nasıl okuyup yazacağını öğretiyor. Önceki rehber 16 Ekim kodunun fotoğrafıdır; düzenlemenin hâlâ append yaptığına dair eski notları güncel durum sanma. Düzenleme artık aynı kimlikli kaydı güncelliyor.

## Bu defteri nasıl kullanacaksın?

**Çalışma düzeni:** Teorik açıklamalar, kavram notları ve tekrar alıştırmaları bu ayrı öğrenme sekmesinde tutulacak. Sohbette aktif taskın küçük uygulama adımı, kod incelemesi ve doğrulama sonucu yer alacak. Projenin genel anlatımı için [proje rehberi](PROJEYI_ANLAMA_REHBERI.md) de kullanılabilir; onun tarihsel sürüm notuna dikkat et.

Her çalışma oturumunda yalnızca bir ana bölüm seç:

1. Örneği oku; sonucunu çalıştırmadan önce kağıda yaz.
2. Her satırı Türkçeye çevir: “Burada bir metin saklıyorum”, “Burada koşulu kontrol ediyorum” gibi.
3. Örneği kapatıp yeniden yaz. Sadece kopyalamak yerine girdiyi veya ismi değiştir.
4. İlgili küçük alıştırmayı yap. Sonucu, beklediğin sonuçla karşılaştır.
5. Ertesi gün bakmadan aynı fikri tekrar yaz. Unuttuğun yeri yeniden aç.

Bu tekrar yöntemi çalışma önerimizdir; kaynakların zorunlu kıldığı bir yöntem değildir. Mini Swift örneklerini ayrı bir Playground'da veya geçici çalışma dosyasında dene. Uygulama dosyasına rastgele üst seviye örnekler ekleme. SwiftUI örnekleri View bağlamı, model örnekleri ilgili tipler gerektirir.

### Okuma sırası

| Tur | Bölümler | Amaç |
|---|---|---|
| 1 | A1–A5 | Değer, tür, koşul, dizi ve döngü |
| 2 | B1–B5 | Fonksiyon, scope, closure, Optional, guard |
| 3 | C1–C5 | Model, init, enum/protocol ve özellikler |
| 4 | D1–D4 | Hata, JSON, kalıcılık, test |
| 5 | E1–E4 | SwiftUI ile bağlantı ve bütün akış |
| Tekrar | F1–F4 | Hata okuma, alıştırma, ilerisi ve not şablonu |

Bir bölümü bitirmek için bütün terimleri ezberlemeye çalışma. “Hangi girdiyi alıyor, ne yapıyor, ne üretiyor?” sorularını cevapla.

---

# A. Dilin ilk parçaları

## A1. Swift, SwiftUI ve Foundation farklı şeylerdir

| İsim | Görevi | Örnek |
|---|---|---|
| Swift | Programlama dili | `let`, `if`, `func`, `struct` |
| SwiftUI | Ekran ve veri akışı framework'ü | `Text`, `Button`, `List`, `@State` |
| Foundation | Veri, tarih ve sistem yardımcıları | `Date`, `UUID`, `Data`, `JSONDecoder` |

```swift
import SwiftUI
```

- `import`: Bir modülün erişilebilir tanımlarını bu dosyada kullanmak istiyoruz.
- `SwiftUI`: Modül adı.

`Text("Kahve")` bir SwiftUI görünümüdür. `let name = "Kahve"` ise ekran olmadan da çalışan Swift kodudur. Test dosyasında `import Foundation` ve `import Testing` kullanmamızın nedeni orada ekran değil veri ve test araçlarıyla çalışmamız.

**Yazma görevi:** Projeden üç Swift anahtar kelimesi ve üç SwiftUI tipi bul. Yanlarına dil mi, framework aracı mı olduğunu yaz.

Kaynak: [Hacking with Swift — 100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui), [Apple — SwiftUI essentials](https://developer.apple.com/videos/play/wwdc2024/10150/).

## A2. Bir satırı kelime kelime okumak

```swift
var amount: Double = 120.5
```

| Parça | Anlamı |
|---|---|
| `var` | Daha sonra başka değer atanabilir. |
| `amount` | Bizim seçtiğimiz isim. Swift'in zorunlu kelimesi değil. |
| `:` | İsimden sonra tür açıklaması geliyor. |
| `Double` | Değerin türü; ondalıklı sayı. |
| `=` | Sağdaki değeri soldaki değişkene ata. |
| `120.5` | Başlangıç değeri. |

```swift
amount = 150
```

Burada yeni değişken oluşturmadık; mevcut değişkenin değerini değiştirdik.

```swift
let currencyCode = "TRY"
```

`let` bir kez başlatılan sabit tanımlar. Swift sağdaki metinden türü `String` olarak çıkarır. Bu çıkarıma type inference denir. Türü yazmamak, türsüz değişken kullanmak değildir.

| Tür | Örnek değer | Dikkat |
|---|---|---|
| `String` | `"120"`, `"Kahve"` | Tırnak içi metin. |
| `Int` | `120` | Tam sayı. |
| `Double` | `120.5` | İkili kayan noktalı ondalık sayı. |
| `Bool` | `true`, `false` | Doğru/yanlış. |

`"12"` ile `12` aynı tür değildir. Metinden sayıya dönüşüm de başarısız olabilir: `Double("abc")` nil döndürür. Optional'ı B4'te göreceğiz.

**Yazma görevi:** Ad, tutar, kayıt sayısı ve “form açık mı?” için dört değer tanımla. Her satırda türü önce açıkça yaz, sonra Swift'in çıkarabildiği yerde kaldır.

Kaynak: [HWS — Variables and constants](https://www.hackingwithswift.com/read/0/2/variables-and-constants), [Swift — The Basics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics/).

## A3. Operatörler: aynı sembol, farklı kullanım

| Sembol | Örnek | Okunuşu |
|---|---|---|
| `=` | `amount = 12` | Değer ata. |
| `==` | `amount == 12` | Eşit mi? Sonuç Bool. |
| `!=` | `name != ""` | Farklı mı? |
| `>` / `>=` | `amount > 0` | Büyük mü / büyük veya eşit mi? |
| `&&` | `nameValid && amountValid` | İkisi de doğru mu? |
| `||` | `isEmpty || hasError` | En az biri doğru mu? |
| `!` | `!isEmpty` | Bool sonucunu tersine çevir. |
| `??` | `code ?? "USD"` | Optional nil ise yedek değer. |

`!flag` bir Bool tersine çevirmedir. `optionalValue!` ise farklı bir kullanım: zorla Optional açar; nil ise program çöker. Projede bu kaçış yoluna ihtiyacımız yok.

```swift
let nameValid = true
let amountValid = false
let formValid = nameValid && amountValid
```

Sonuç false. `&&` soldan sağa çalışır; sol taraf false ise sağ tarafı değerlendirmeye gerek kalmaz.

**Yazma görevi:** true/false değerlerinin dört kombinasyonu için `&&` ve `||` sonuçlarını tabloya yaz.

Kaynak: [Swift — Basic Operators](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/basicoperators/).

## A4. if/else: koşula göre yol seçmek

```swift
let amount = 0.0

if amount > 0 {
    print("Tutar geçerli")
} else {
    print("Pozitif tutar gerekiyor")
}
```

| Parça | Görev |
|---|---|
| `if` | Koşulu kontrol et. |
| `amount > 0` | Bool üreten koşul. |
| `{ ... }` | Bu yola ait kod bloğu. |
| `else` | Koşul false ise diğer yol. |
| `print(...)` | Çıktıyı konsola yaz; ekranda Text oluşturmaz. |

Birden çok ihtimal için `else if` kullanabilirsin. Belirli seçenekleri karşılaştırmak için `switch` de var; her yeni koşulu öğrenirken aynı anda iki yöntem kullanmak zorunda değilsin.

Projede `expense == nil` koşulu ekleme ve düzenleme başlığını ayırıyor. “Şu an hangi durumda olduğumu hangi veri söylüyor?” sorusu koşulun temelidir.

**Yazma görevi:** Sıfır, negatif ve pozitif tutar için farklı mesajlar üreten koşulu kendin yaz.

Kaynak: [Swift — Control Flow](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow/).

## A5. Array, Dictionary, Set ve döngü

### Array: sıralı liste

```swift
var amounts: [Double] = [12, 25, 40]
amounts.append(8)
amounts[1] = 30
```

- `[Double]`: Double elemanlarından oluşan dizi türü.
- `[12, 25, 40]`: Başlangıç dizisi.
- `append(8)`: Sona yeni eleman ekler; sayı artar.
- `[1]`: İkinci elemanın konumu. Dizi sıfırdan başlar.
- `amounts[1] = 30`: Elemanın yerine başka değer koyar; sayı artmaz.

Var olmayan bir konuma erişmek runtime hatasıdır. Optional arama sonuçlarını kontrol etmemizin nedenlerinden biri bu.

### Dictionary ve Set: şimdilik tanıman yeterli

```swift
let categoryNames = ["food": "Yemek", "travel": "Ulaşım"]
let uniqueCurrencies: Set<String> = ["TRY", "USD", "TRY"]
```

Dictionary anahtar/değer eşleştirir. Set benzersiz değerleri taşır; dizi konumlarına göre bir sıra vaat etmez. uniqueCurrencies içinde TRY bir kez bulunur.

### for döngüsü

```swift
for amount in amounts {
    print(amount)
}
```

`amount`, her turda sıradaki elemanın yerel adıdır. `ForEach` ise SwiftUI'da görünüm üreten bir tiptir; sıradan `for` ile aynı araç değildir.

**Yazma görevi:** Üç tutarı bir diziye koy, döngüyle toplamını hesapla. `append` ile eklemek ve `[index]` ile değiştirmek arasındaki farkı sonuçta göster.

Kaynak: [Swift — Collection Types](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/collectiontypes/), [Swift — Control Flow](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow/).

---

# B. Davranış yazmak

## B1. Fonksiyon: tanımlamak ve çağırmak

```swift
func isPositive(amount: Double) -> Bool {
    return amount > 0
}

let result = isPositive(amount: 12)
```

| Parça | Anlamı |
|---|---|
| `func` | Fonksiyon tanımla. |
| `isPositive` | Fonksiyonun seçtiğimiz adı. |
| `(amount: Double)` | Gelen parametrenin adı ve türü. |
| `-> Bool` | Fonksiyon bir Bool sonucu üretecek. |
| `return` | Sonucu çağıran yere ver ve fonksiyondan çık. |
| `isPositive(amount: 12)` | Fonksiyonu çağır; 12 argümanını gönder. |
| `result` | Dönen Bool değerini saklayan sabit. |

Tanımın bulunması fonksiyonun o anda çalıştığı anlamına gelmez. Çalışması için çağrı gerekir. Parametre tanımdaki giriş adıdır; argüman çağrıda gönderilen gerçek değerdir.

### Argüman etiketi ve parametre adı

```swift
func isPositive(_ value: Double) -> Bool {
    return value > 0
}
```

Baştaki `_`, çağrıda etiket yazılmayacağını belirtir: `isPositive(12)`. `value`, fonksiyon içindeki isimdir. Bu örnek önceki fonksiyonun alternatifidir; aynı örneği anlamak için tek biçimi seçebilirsin.

### Sonuç döndürmeyen fonksiyon

`func showMessage() { print("Merhaba") }` çağrıldığında konsola yazar. Yararlı bir değer döndürmez; dönüş türü Void'dur. `print` etmek ile `return` etmek farklıdır.

**Yazma görevi:** Bir isim alıp baş/son boşluklarını temizleyen ve String döndüren fonksiyon yaz. Sonucu başka bir değişkene ata.

Kaynak: [Swift — Functions](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/functions/), [Swift — Methods](https://docs.swift.org/swift-book/LanguageGuide/Methods.html).

## B2. Scope: bir isme nerede erişebilirim?

```swift
func describeAmount() {
    let amount = 12
    print(amount)
}
```

`amount` fonksiyonun yerel değişkenidir. Bu fonksiyonun dışından aynı isimle ona erişemezsin. Bir tipin gövdesindeki property ise o tipin örneğine aittir. İkisi aynı kapsamda değildir.

Projede:

```swift
class Expenses {
    var loadErrorMessage: String? = nil
    // init ve diğer üyeler burada.
}
```

Bu hata bilgisi nesneye aittir. `catch` içinde yalnızca `let message = ...` yazsaydın yerel bir değer olurdu; ekran model üzerinden ona erişemezdi.

Süslü parantezler kapsamı görmeyi kolaylaştırır. İsimler aynı olsa da her kapsamda aynı değişken olmak zorunda değildir. Önce türünü ve tanımlandığı yeri bul.

**Yazma görevi:** `fixedDate` değişkenini neden item oluşturma satırından önce tanımladığımızı iki cümleyle yaz. Sonra bir fonksiyon içi değer ile model özelliği çiz.

Kaynak: [Swift — The Basics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics/), [Swift — Functions](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/functions/).

## B3. Closure: davranışı değer olarak vermek

```swift
let positiveAmounts = amounts.filter { value in
    value > 0
}
```

Burada `filter`a yalnızca bir sayı değil, her sayıda uygulanacak bir karar veriyoruz.

| Parça | Görev |
|---|---|
| `{ ... }` | Closure gövdesi. |
| `value` | O sırada incelenen elemanın parametre adı. |
| `in` | Parametre açıklamasını gövdeden ayırır. |
| `value > 0` | Bu eleman kalsın mı? Bool sonucu. |

Tek ifadeli bu closure sonucunu örtük döndürür. Daha açık biçimde `{ value in return value > 0 }` da yazılabilir.

Kısa sürüm: `amounts.filter { $0 > 0 }`. `$0`, ilk closure parametresi. İki parametre olsaydı `$1` ikinci parametre olurdu.

Projede `Button("Save") { ... }` içine verdiğimiz davranış, butona basılınca çalışır. `ForEach` içeriği ise bir eleman için görünüm tarif eder. Her closure aynı anda veya aynı amaçla çalışmaz; hangi API'ye verildiğine bak.

### Arama örneği

```swift
let index = expenses.items.firstIndex { candidate in
    candidate.id == existingExpense.id
}
```

Eşleşen ilk kaydın dizi konumunu arar. `candidate` geçici isimdir; gerçek harcama seçimi `existingExpense` ile karşılaştırılır. Sonuç `Int?` olur.

**Yazma görevi:** Pozitif tutarları bulan closure'ı önce açıklayıcı parametreyle, sonra `$0` ile yaz. İşlemin aynı kaldığını göster.

Kaynak: [HWS — Closures](https://www.hackingwithswift.com/read/0/21/closures), [Swift — Closures](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/closures/).

## B4. Optional: değer olmayabilir

```swift
var selectedName: String? = nil
```

- `String?`: String taşıyabilir veya hiç değer taşımayabilir.
- `nil`: Değer yok.
- `""`: Değer var; boş metin.
- `"nil"`: İçeriği n-i-l olan sıradan metin.

Projede `ExpenseItem?`, seçilmiş harcama olabilir veya seçim olmayabilir demek.

### if let: varsa güvenle kullan

```swift
if let name = selectedName {
    print(name)
} else {
    print("Seçim yok")
}
```

Blok içindeki `name` artık String; optional değil. `if let`, yeni kayıt yaratmaz; var olan optional değere güvenli erişim sağlar.

### ?. ve ??

`expense?.name`: Harcama varsa adını al; yoksa nil.

`expense?.name ?? ""`: Sonuç nil ise boş metin kullan.

```text
TRY içeren optional ?? USD → TRY
nil ?? USD                → USD
"" içeren optional ?? USD → boş metin
```

**Yazma görevi:** Bir `String?` için nil, boş metin ve "Kahve" durumlarını sırayla dene. `if let` ve `??` sonuçlarını yaz.

Kaynak: [HWS — Optionals](https://www.hackingwithswift.com/read/0/12/optionals), [Apple — Optional](https://developer.apple.com/documentation/swift/optional/).

## B5. guard: devam etme şartı

```swift
guard isFormValid else { return }
```

“Bu koşul doğruysa devam et; değilse bulunduğun fonksiyon/closure'dan çık.” `guard`'ın else yolu bulunduğu kapsamı terk etmelidir.

`guard let index = ... else { return }`, optional sonucu açar. Başarılıysa index, guard'dan sonra kullanılabilir.

`if let` ve `guard let` ikisi de optional açabilir. `if let` değerini kendi bloğunda kullanır. `guard let`, sonraki akışın bu değere ihtiyaç duyduğu durumlarda uygundur.

**Yazma görevi:** Bir fonksiyon içinde adı boşsa erken çıkan, değilse adı konsola yazan kontrol yaz. return'ün altındaki satırın hangi durumda çalışmadığını belirt.

Kaynak: [Swift — Control Flow / Early Exit](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow/).

---

# C. Kendi veri türünü kurmak

## C1. struct, instance ve property

```swift
struct Note {
    let title: String
    let priority: Int
}

let note = Note(title: "Tekrar yap", priority: 1)
```

| Terim | Buradaki karşılığı |
|---|---|
| Type / tür | `Note`: hangi alanların bulunacağını tanımlar. |
| Instance / örnek | `note`: o türe uygun oluşturulmuş değer. |
| Property / özellik | `title`, `priority`: örneğin bilgileri. |
| Member erişimi | `note.title`: bu örneğin title değerini al. |

`ExpenseItem`, bu fikrin harcama uygulamasındaki karşılığı. Kayıt adı tek başına yeterli olmadığı için tutar, kategori, para birimi, tarih ve kimliği aynı tipte topluyoruz.

Kaynak: [Swift — Structures and Classes](https://docs.swift.org/swift-book/LanguageGuide/ClassesAndStructures.html).

## C2. struct ve class: kopyalanan değer / paylaşılan nesne

Basit, bağımsız bir değer türünde kopyayı değiştirmek orijinali değiştirmez:

```swift
struct CounterValue {
    var count = 0
}

var first = CounterValue()
var second = first
second.count = 5
```

first.count hâlâ 0. Ayrı değerleri düzenliyoruz.

Class örneği:

```swift
class CounterObject {
    var count = 0
}

let first = CounterObject()
let second = first
second.count = 5
```

İki referans aynı nesneye bakıyor; first.count da 5. Burada `let second`, referansın başka nesneye atanmasını engeller; nesnenin var özelliğini otomatik sabit yapmaz.

Projede ExpenseItem bir struct; Expenses bir class. Ekranlar aynı Expenses nesnesini paylaşır. Form state'ine alınan metin ve sayılar ise kullanıcı taslağıdır. Bütün struct'lar derin kopya yapar gibi bir genelleme yapma: bir struct'ın içinde class referansı da bulunabilir.

**Yazma görevi:** Yukarıdaki iki örneği ayrı çalıştır. “Neden birinde orijinal değişti?” sorusuna kendi benzetmenle cevap ver.

Kaynak: [Swift.org — Value and Reference Types](https://www.swift.org/documentation/articles/value-and-reference-types.html), [Swift — Structures and Classes](https://docs.swift.org/swift-book/LanguageGuide/ClassesAndStructures.html).

## C3. init, self ve varsayılan parametre

Projeden sadeleştirilmiş imza:

```swift
init(name: String, amount: Double, date: Date = Date())
```

`init`, yeni örneği kullanıma hazırlar. Özellikleriniz gerekli başlangıç değerlerine sahip olmadan initializer normal biçimde bitemez.

`self.amount = amount` ifadesinde soldaki nesnenin özelliği, sağdaki giriş parametresidir.

`date: Date = Date()` parçaları:

| Parça | Görev |
|---|---|
| `date` | Parametre adı. |
| `Date` | Parametre türü. |
| `=` | Varsayılan parametre değeri tanımlar. |
| `Date()` | Çağrı sırasında varsayılan gerektiğinde kullanılacak zaman değeri. |

Normal oluşturma ve decode, aynı modele farklı giriş yollarıdır. Bir yolda date atayıp diğerinde atamazsan “all stored properties initialized” hatası alırsın.

### Son yaşadığın hata

`let loadErrorMessage: String?` deyip yalnız catch içinde atamak, başarılı okuma ve hiç veri yok yollarında bu let özelliğini hazırlamıyordu. `var loadErrorMessage: String? = nil` ile başlangıçta “hata yok” dedik; sonra metin atayabildik.

**Yazma görevi:** Initializer'ın üç olası bitiş yolunu çiz; her yolda hangi özelliklerin hazır olduğunu kontrol et.

Kaynak: [Swift — Initialization](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/initialization/).

## C4. Stored property, computed property ve didSet

| Tür | Örnek | Ne zaman çalışır? |
|---|---|---|
| Stored | `var name = ""` | Bir değeri saklar. |
| Computed | `var isNameValid: Bool { ... }` | Okununca başka değerlerden hesaplar. |
| Observer | `didSet { ... }` | Özellik ayarlandıktan sonra yan işlem yapar. |

Projede `formTitle` hesaplanan String, `isFormValid` hesaplanan Bool. Bunların yanında ayrıca güncel tutulması gereken ayrı bir sonuç saklamıyoruz.

```swift
var formTitle: String {
    if expense == nil {
        return "Add New Expense"
    } else {
        return "Edit Expense"
    }
}
```

Bu normal Swift kodudur; `navigationTitle` yalnızca sonucunu kullanır. `var` yazması mutlaka doğrudan değer atayabildiğin anlamına gelmez: bu örnekte setter yok, yalnızca okunan hesaplama var.

`items` dizisi değişince didSet içinde saklama kodumuz çalışıyor. Initializer'da o nesnenin başlangıç değerlerini doğrudan atamak ise normal bir sonradan değişiklik gibi observer çağırmaz.

**Yazma görevi:** Bir ismin boş olup olmadığını hesaplayan Bool property yaz. İsmi değiştirmeden kontrol ettiğini açıkla.

Kaynak: [Swift — Properties](https://docs.swift.org/swift-book/LanguageGuide/Properties.html).

## C5. enum, protocol, extension ve erişim düzeyi

### enum: belirli seçenekler

```swift
enum EntryMode {
    case adding
    case editing
}
```

EntryMode türünde yalnız tanımlı seçenekler bulunur. Buradaki örnek alıştırmadır; projeye eklemek zorunda değilsin. Projede CodingKeys bir enum.

### protocol: uyulacak sözleşme

`struct ExpenseItem: Identifiable, Codable` satırında iki protokole uyuyoruz:

- Identifiable: Bir id ile tanımlanabilme.
- Codable: Encode ve decode desteği. Bazı gerekli kodları Swift üretebilir.

Protokol class'tan miras almakla aynı şey değildir. `:` işaretinin anlamını bulunduğu bağlamdan çıkar: `name: String` tür belirtir; bu satırdaki `: Identifiable` uyumluluk belirtir.

### extension ve private

`extension`, var olan tipe yeni üyeler veya uygunluk eklemeyi sağlar. Testleri veya yardımcı davranışları düzenlerken ileride görebilirsin.

`private`, üyenin erişimini daraltır. View'ın kendi state'ini private tutmak, dışarıdan rastgele değiştirilebilen bir ayar gibi kullanılmasını önlemeye yardımcı olur. Dışarıya sunulacak girişlerle yerel durumu ayırırız.

**Yazma görevi:** “Kimliği UUID üretir; Identifiable üretmez” cümlesini bir örnekle açıkla.

Kaynak: [Swift — Enumerations](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/enumerations/), [Protocols](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/protocols/), [Access Control](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/accesscontrol/).

---

# D. Veriyi dönüştürmek, saklamak ve doğrulamak

## D1. throws, try, try?, do/catch

| İfade | Görevi | Yapmadığı şey |
|---|---|---|
| `throws` | İşlem hata ile bitebilir. | Tek başına hata üretmez. |
| `throw` | Belirli hatayı üretip normal akışı keser. | Kullanıcıya otomatik mesaj göstermez. |
| `try` | Hata verebilen işlemi çağırır. | Her hatayı otomatik çözmez. |
| `try?` | Hata olduğunda nil sonucu üretir. | Hatayı açıklayıp kullanıcıya sunmaz. |
| `do/catch` | Başarılı akış ile hata akışını ayırır. | Tek başına veriyi yedeklemez. |

`try` bir do/catch içinde yakalanabilir veya throws fonksiyon/initializer üzerinden üst çağrıya iletilebilir. Her try mutlaka hemen yanındaki catch ile kullanılmak zorunda değildir. `try!`, hata olursa çöker; burada kullanmıyoruz.

Mevcut initializer'ındaki yapı:

```swift
do {
    let decodedItems = try JSONDecoder().decode(
        [ExpenseItem].self,
        from: savedItems
    )
    items = decodedItems
    return
} catch {
    loadErrorMessage = "Kayıtlar okunamadı. Mevcut verilerin korunuyor."
    print("The records could not be read: \(error.localizedDescription)")
}
```

| Parça | Ne yapıyor? |
|---|---|
| `JSONDecoder()` | Decoder örneği oluşturur. |
| `.decode(...)` | Hedef türde veriyi okumayı dener. |
| `[ExpenseItem].self` | Hedefin harcama dizisi türü olduğunu belirtir. |
| `from:` | Decode metodunun argüman etiketi. |
| `savedItems` | Okunacak Data. |
| `error` | Catch'in yakaladığı hata değeri. |
| `localizedDescription` | Hatanın açıklaması. |
| `\(...)` | String interpolation; değeri metnin içine yerleştirir. |

Decode hata verirse `items = decodedItems` ve oradaki return çalışmaz; catch'e geçilir. Catch bitince devamındaki `items = []` çalışabilir.

**Yazma görevi:** Başarılı ve başarısız decode için çalışacak satırları iki ayrı okla çiz. Neden catch'ten sonra kod devam edebiliyor, anlat.

Kaynak: [HWS — Handling errors](https://www.hackingwithswift.com/quick-start/beginners/how-to-handle-errors-in-functions), [Swift — Error Handling](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/errorhandling/).

## D2. Codable, CodingKeys, JSON ve Data

**Model** Swift değeridir; **JSON** veri biçimidir; **Data** baytları taşır. Bunları aynı şey sayma.

```text
Swift dizisi → JSONEncoder → JSON baytları (Data)
JSON baytları → JSONDecoder → Swift dizisi
```

CodingKeys, JSON alanlarıyla model özelliklerinin anahtarlarını eşler. `case name` burada "name" anahtarını temsil eder.

`decode(String.self, forKey: .name)` zorunlu metin alanını okur. `decodeIfPresent(...) ?? "USD"`, alan yok/null ise USD seçer. Yanlış türde mevcut değer yine hata verebilir.

Projede encoder otomatik üretiliyor; eski kayıtlara özel kurallar için decoder'ı elle yazdık. Eski kayıtta para birimi eksikse USD, tarih eksikse okuma anı varsayılıyor. Bunlar gerçek eski bilgiyi geri getirmez.

Bir initializer'ın custom olması diğer bütün işlemleri elle yazma zorunluluğu getirmez. Ama aynı struct gövdesinde custom init tanımlayınca otomatik memberwise initializer'a güvenemeyiz; normal init'i de açık yazmamızın nedeni bu.

**Yazma görevi:** Üç alanlı örnek bir kaydı JSON olarak kağıda yaz. Anahtarları ve değerleri ayrı renklerle işaretle.

Kaynak: [Apple — Encoding and Decoding Custom Types](https://developer.apple.com/documentation/foundation/encoding-and-decoding-custom-types).

## D3. UserDefaults ve hata durumumuzun gerçek sınırı

`UserDefaults.standard`, uygulamanın normal saklama alanına erişir. `data(forKey:)` Data okumayı dener; `set(_:forKey:)` verilen değeri anahtarla yazar.

Projede anahtar **Project7Items**. Bu anahtar JSON içindeki name/amount anahtarlarıyla aynı seviyede değildir. Tüm listenin kodlanmış verisini saklar.

Mevcut üç durum:

| Durum | Bellekte liste | Hata alanı |
|---|---|---|
| Veri hiç yok | Boş | nil |
| Geçerli veri var | Decode edilen liste | nil |
| Data var, decode başarısız | Boş | Açıklama metni |

**Güncel kodda henüz eksik olan koruma:** loadErrorMessage yalnızca metin tutuyor. didSet içinde yazmayı engelleyen bir kontrol henüz yok. Bu nedenle “Mevcut verilerin korunuyor” metni, tek başına korumayı sağlamıyor. Boş listeye yeni kayıt eklenirse eski baytların üzerine yazılabilir. IEXP-005'in sonraki adımı bu yazma kilidi; ardından kullanıcıya hata gösterimi ve izole doğrulama.

UserDefaults ders için sade başlangıçtır. Finansal veri büyüdükçe saklama tercihini, hata/kurtarma davranışını ve veri geçişini ayrıca ele alacağız. Şu an eksiksiz bir veri deposu kurduğumuzu varsaymıyoruz.

**Yazma görevi:** “Ekranda boş liste”nin neden tek başına “cihazda kayıt yok” anlamına gelmediğini yaz.

Kaynak: [HWS — Making changes permanent](https://www.hackingwithswift.com/books/ios-swiftui/making-changes-permanent-with-userdefaults), [Apple — UserDefaults](https://developer.apple.com/documentation/foundation/userdefaults).

## D4. Test: beklediğin davranışı kodla belirtmek

Üç adım: hazırla → çalıştır → karşılaştır.

```swift
#expect(decoded.currencyCode == "TRY")
```

- `#expect`: Swift Testing kontrolü.
- Parantez içi ifade: Bool sonuç üretmeli.
- `==`: Eşitlik kontrolü.
- Yanlış sonuç: Test başarısızlığı kaydedilir.

Projede `@Test`, fonksiyonu test olarak tanımlar. `@testable import iExpense`, test derlemesinde uygulamanın internal üyelerine erişim sağlar. `@MainActor`, projedeki model izolasyonuyla testin bağlamını eşleştirmek için eklendi.

Round-trip testimiz tüm alanların encode/decode sonrasında korunduğunu; eski kayıt testi eksik para birimi/tarihin varsayımlarla tamamlandığını kontrol eder. Bunlar UI veya UserDefaults testleri değildir.

Sabit tarih kullanmak, aynı girdiyi tekrar oluşturmayı sağlar. Yeni Date() çağrılarının birebir eşit olmasını beklemeyiz. Eksik tarih testinde decode öncesi/sonrası aralık kontrolü kullanıyoruz.

**Yazma görevi:** Bir testi kapatıp kendi cümlelerinle üç adımını yaz. Sonra yeni bir örnek tutarla benzer kontrol kur. Hangi hatayı yakalayabileceğini ve neyi test etmediğini belirt.

Kaynak: [Apple — Defining test functions](https://developer.apple.com/documentation/testing/definingtests), [Adding tests to your Xcode project](https://developer.apple.com/documentation/xcode/adding-tests-to-your-xcode-project).

---

# E. Swift bilgisini SwiftUI'a bağlamak

## E1. View, body, some View ve modifier

```swift
struct SummaryView: View {
    var body: some View {
        Text("Harcamalar")
            .font(.headline)
    }
}
```

| Parça | Açıklama |
|---|---|
| `struct SummaryView` | Kendi görünüm türün. |
| `: View` | View protokolüne uyum. |
| `var body` | Hesaplanan görünüm içeriği. |
| `some View` | Gerçek türü derleyicinin bildiği, View'a uyan içerik. “Herhangi bir şey” değildir. |
| `Text(...)` | Metin görünümü oluşturur. |
| `.font(...)` | Görünümün sunumunu değiştiren modifier. |

SwiftUI görünümü verinin durumuna göre tarif eder. Body, gerektiğinde tekrar değerlendirilir; onu bir kez çalışan fonksiyon gibi düşünme. Kaydetme gibi yan etkiler body hesabına değil buton eylemi gibi uygun yerlere konur.

VStack/HStack yerleşim; List liste; Form giriş düzeni; NavigationStack gezinme bağlamı sağlar. `if` ve `ForEach` ile farklı içerik üretilebilmesi SwiftUI'ın view builder yapısıyla ilişkilidir. Her `{}` bloğunu aynı iş sanma: birinde görünüm, birinde buton eylemi tanımlanır.

**Yazma görevi:** AddView'da görünüm üreten bir closure ve eylem çalıştıran bir closure bul.

Kaynak: [Apple — SwiftUI essentials](https://developer.apple.com/videos/play/wwdc2024/10150/).

## E2. State, Binding, Observable: üç ayrı sorumluluk

```swift
@State private var name = ""
```

- `@State`: SwiftUI'ın yönettiği yerel durum bildirimi.
- `private`: View'ın kendi durumu; doğrudan dışarıdan ayarlanacak giriş değil.
- `var name`: Değişen String değeri.
- `""`: İlk değer.

State ilgili view kimliği boyunca korunur; UserDefaults gibi kalıcı kayıt yapmaz. `@State` uygulamada Observable nesnenin referansını tutmak için de kullanılıyor.

```swift
TextField("Name", text: $name)
```

`name` değeri okur; `$name` kontrole Binding verir. Binding başka yerde tutulan değere iki yönlü bağlantıdır; ayrı kalıcı depo değildir.

`@Observable` modelin okunan özelliklerinin değişiminin takip edilmesini sağlar. SwiftUI body içinde okunan model verisi değiştiğinde ilgili görünümü günceller. Saklama için ayrıca yazdığımız didSet kodu gerekir.

`_name = State(initialValue: ...)`, projedeki initializer'da State başlangıcını kuruyor. name değeri, $name Binding erişimi, _name alttaki State depolaması farklı erişimlerdir. State başlangıcı sürekli yeniden doldurma bağlantısı değildir; taslak kullanıcı girdisini her body değerlendirmesinde sıfırlamak istemiyoruz.

**Yazma görevi:** name, $name, _name için üç ayrı kullanım cümlesi yaz. `$0`'ın bu tabloda neden Binding sayılmadığını açıkla.

Kaynak: [Apple — State](https://developer.apple.com/documentation/swiftui/state), [Binding](https://developer.apple.com/documentation/swiftui/binding), [Managing model data](https://developer.apple.com/documentation/swiftui/managing-model-data-in-your-app).

## E3. Sheet, Environment, seçim ve kapatma

`sheet(isPresented:)` Bool ile açılır; `sheet(item:)` optional bir Identifiable seçimle açılır. Projede ekleme Bool, düzenleme selectedExpense üzerinden yönetiliyor.

```swift
@Environment(\.dismiss) var dismiss
```

- `@Environment`: View'ın bulunduğu ortamdan değer/eylem okur.
- `\.dismiss`: Ortamdaki ilgili üyeyi gösteren key path.
- `dismiss`: Aldığımız kapatma eyleminin yerel adı.
- `dismiss()`: Bu sunumu kapatmayı ister; veriyi kaydetmez.

`\.self` ile `\.dismiss` ikisi de key path yazımıdır; ilki bu değerin kendisini, ikincisi bir üyeyi gösterir. `_name` başındaki alt çizgi ile fonksiyon etiketini kaldıran `_` da farklı bağlamlardır.

Formun `expense` parametresi nil ise yeni kayıt; varsa mevcut kaydın değerleri taslağa alınır. Save'e kadar değişiklikler ana listeye aktarılmaz.

**Yazma görevi:** “Sheet açılınca bilgi nereden geliyor, kapatılınca ne kaydediliyor?” sorusunu Save'e basılan ve basılmayan iki senaryo için cevapla.

Kaynak: [Apple — Environment](https://developer.apple.com/documentation/swiftui/environment), [dismiss](https://developer.apple.com/documentation/swiftui/environmentvalues/dismiss), [HWS — Day 37](https://www.hackingwithswift.com/100/swiftui/37).

## E4. Mevcut iExpense'i uçtan uca okumak

### Oluşturma

```text
iExpenseApp → ContentView → ortak Expenses nesnesi
                         → init ile UserDefaults okuma
```

### Yeni harcama

```text
Artı → boş taslak form → State/Binding ile giriş
     → isFormValid → ExpenseItem oluştur
     → append → didSet ile sakla → dismiss
```

### Düzenleme

```text
Satır seç → selectedExpense → dolu taslak form
          → güncel değer + eski id ile ExpenseItem oluştur
          → id üzerinden firstIndex bul
          → items[index] = item → sakla → dismiss
```

Aynı id'yi koruyarak yeni bir struct değeri oluşturmak, yeni kayıt eklemek değildir. Append'de kayıt sayısı artar; konumdaki değeri değiştirmede artmaz. Kayıt bulunamazsa guard ile çıkılır ve mevcut kod alert gösterir.

### Silme

```text
onDelete → removeItems → dizi değişir → didSet → güncel liste yazılır
```

### Yükleme hatası — henüz bitmedi

```text
Data bulundu → decode başarısız → catch → loadErrorMessage metni
                                       → bellek listesi boş
```

Şu an hata metni modelde; ekran onu henüz göstermiyor, didSet yazmayı henüz durdurmuyor. Bir sonraki adım bunu tamamlamak. Veri koruması uygulandı diye varsayma.

**Yazma görevi:** Tek bir “Kahve 120 TRY” kaydını yukarıdaki dört akışta takip et. Her adımın yanına dosya/tip adını yaz.

Kaynak: Bu bölüm 1 Kasım 2026 tarihli yerel iExpense kaynak kodunun açıklamasıdır; bir kaynak dersin birebir kopyası değildir.

---

# F. Tekrar, alıştırma ve ilerisi

## F1. Bir hatayı okuma yöntemi

1. Hangi dosya ve satır? Hata ile işaretlenen satır, sebebin başladığı yerden farklı olabilir.
2. Beklenen tür ne, verdiğim tür ne?
3. Bu isim hangi kapsamda tanımlı?
4. Optional mı, normal değer mi?
5. Initializer'ın bütün yollarında alanlar hazır mı?
6. Derleme hatası mı, çalışan kodun yanlış davranışı mı?

| Karşılaştığın hata | Düşünmen gereken |
|---|---|
| Missing argument | Bir çağrı yeni zorunlu parametreyi vermiyor. |
| Not all stored properties initialized | Bir başlangıç yolu alanı boş bırakmış. |
| Cannot find in scope | İsim yanlış yerde, yanlış yazılmış veya henüz tanımlanmamış. |
| String? yerine String gerekiyor | Optional'ı nasıl güvenli açacağım? |
| Sayı 0 kaydediliyor | Formdaki metin gerçekten model sayısını güncelliyor mu? |
| Save hiçbir şey yapmıyor | guard erken mi çıkıyor; buton geçerli mi; arama kayıt buldu mu? |
| Main actor-isolated… | Çağıran bağlam ile tipin izolasyonu uyumlu mu? |

Actor hatasında her yere rastgele @MainActor eklemek yerine bağlamı okumalıyız. Bu projede test için yaptığımız seçim, bütün Swift projelerinin aynı ayarla kurulacağı anlamına gelmez.

## F2. Yazarak tekrar için görev kartları

Her kart ayrı küçük çalışma. Çözümü görmek için hemen uygulama kodunu açma; önce 5–10 dakika dene. İstersen bana kart numarasıyla sor, doğrudan çözüm yerine ipucu vereyim.

| Kart | Görev | Başarı ölçütü |
|---|---|---|
| 1 | Ad, tutar ve para birimi tanımla. | Her türün nedenini açıklayabiliyorsun. |
| 2 | Boşluklu ismi kontrol et. | Boşluklar temizlenince boş olup olmadığını buluyorsun. |
| 3 | Dizideki pozitif tutarları topla. | Dizi, döngü ve koşulu ayırıyorsun. |
| 4 | Geçerlilik döndüren fonksiyon yaz. | Girdi ve dönüş türünü açıklıyorsun. |
| 5 | Bir optional seçim oluştur, if let ile oku. | nil ile boş metni ayırıyorsun. |
| 6 | Aynı kontrolü guard let ile fonksiyonda yap. | Erken çıkış ve sonraki kapsamı biliyorsun. |
| 7 | Basit struct ve iki örnek oluştur. | Aynı türün iki farklı değerini ayırıyorsun. |
| 8 | Class paylaşımını küçük örnekle göster. | Aynı nesneye iki referansı açıklıyorsun. |
| 9 | Init'e varsayılan parametre ekle. | Parametre verilince ve verilmezse sonucu biliyorsun. |
| 10 | id'ye göre firstIndex bul. | Bulunamayan sonucu güvenle ele alıyorsun. |
| 11 | Modeli JSON'a çevirip geri oku. | Encode/decode ile UI'ı karıştırmıyorsun. |
| 12 | Bozuk JSON'u do/catch ile dene. | Hatayı yakalıyorsun; gerçek kayıt alanına yazmıyorsun. |
| 13 | Bir round-trip testi yaz. | Beklentiyi bozunca testin neden düştüğünü açıklıyorsun. |
| 14 | Taslak form ile ortak listeyi çiz. | Save ve iptal farkını açıklıyorsun. |

Mini deneyleri uygulamanın gerçek UserDefaults alanında yapma. Kart 12'de bellekte oluşturduğun JSON metnini kullan; cihaz kayıtlarını bozmaya gerek yok.

## F3. 100 günlük konular içinde bugün nereye odaklanıyoruz?

Bu tablo çalışma önerisidir; kursu tamamladığını doğrulayan bir değerlendirme değil.

| Öncelik | Konu | Bu projedeki anlamı |
|---|---|---|
| Şimdi | Türler, fonksiyonlar, Optional, closure, init, scope | Kodu bağımsız yazmanın temeli |
| Şimdi | Hata yönetimi, Codable, koleksiyonlar | Güvenilir yerel kayıt |
| Mevcut UI bağlantısı | State/Binding/Observable, sheet | Giriş ve liste senkronizasyonu |
| Sonra | Decimal, veri geçişi, SwiftData değerlendirmesi | Finansal veri ve saklama |
| Sonra | async/await, Task, MainActor, cancellation | Fiş işleme ve servis çağrıları |
| Sonra | URLSession, API ve ağ hataları | Üründe gerçek ihtiyaç oluşursa |
| Sonra | Service/protocol ve dependency injection | SDK'ları ve testleri yönetmek |
| Ürün aşaması | Tasarım, erişilebilirlik, dil/bölge, onboarding/settings | Kullanılabilir uygulama |
| Gelir/izleme | Adapty, Amplitude, Crashlytics | Satın alma ve üretim gözlemi |
| Teslim | GitHub, TestFlight, App Store | Kullanıcıya ulaştırma |

Generics, inheritance, ARC, advanced concurrency veya karmaşık mimariyi şimdi tam öğrenmiş olman beklenmiyor. Kodda karşılaştığımızda ön koşulunu kuracağız. Bunları bilmediğin için temel alıştırmaları atlamana gerek yok.

## F4. Kişisel sözlük ve boş not şablonu

### Tek bakışlık sözlük

| Kelime | Kısa anlam |
|---|---|
| declaration | Bir isim/tip/işlem tanımlama |
| assignment | Var olan yere değer atama |
| literal | Doğrudan yazılan değer: 12, "Kahve" |
| property | Tipe/örneğe ait özellik |
| method | Tipe bağlı fonksiyon |
| parameter | Tanımın beklediği giriş |
| argument | Çağrıda gönderilen değer |
| instance | Türden oluşturulan örnek |
| initializer | Örneği başlangıçta hazırlayan işlem |
| scope | İsme erişilebilen kapsam |
| closure | Davranış taşıyan kod değeri |
| optional | Değer taşıyabilir veya nil olabilir |
| binding | Başka yerde tutulan değere okuma/yazma bağlantısı |
| source of truth | Verinin asıl yönetildiği yer |
| persistence | Uygulama ömrünün ötesinde veriyi saklama |
| serialization | Değeri saklama/iletim biçimine dönüştürme |
| validation | Girdinin kurala uygunluğunu kontrol etme |
| side effect | Yalnız sonuç hesaplamak dışında dış durumu değiştirme |

### Kendi not sayfan

```text
Konu:
Çözdüğü problem:
En küçük kod örneğim:

Satırdaki kelimeler ve görevleri:
Girdisi:
Çıktısı:
Değiştirdiği veri:
Ne zaman çalışıyor:

Benzer görünen ama farklı olan kavram:
Projede bulunduğu dosya:
Bir hata örneği ve nedeni:
Ertesi gün bakmadan yeniden yazabildim mi:
Sorum:
```

### Bundan sonra birlikte ilerleme biçimimiz

Önce hedefi konuşacağız, sonra kullanacağın küçük dil parçasını açıklayacağım. Kodu sen yazacaksın. Takılırsan yazdığın kısmı okuyup ipucu vereceğim. Doğrudan müdahale veya tam kod ancak bunu istediğinde yapılacak.

Aktif task **IEXP-005**. `loadErrorMessage` başlangıcı düzeltildi. Sonraki teknik adım, yükleme hatası varken didSet'in saklanan veriyi değiştirmesini engellemek. Bu dosya o adımın hazır çözümünü eklemiyor; önce mantığını kuracağız.

---

# Kaynak haritası ve notun güncellenmesi

Kaynaklar 1 Kasım 2026 tarihinde kontrol edildi. Apple'ın State, Binding ve Observation sayfalarının resmi Markdown sürümleri de okundu. Öğretim örnekleri projeye uyarlanmış açıklamalardır; kaynak metinlerin çeviri kopyası değildir.

## Hacking with Swift

- [100 Days of SwiftUI — genel öğrenme sırası](https://www.hackingwithswift.com/100/swiftui)
- [Swift for Complete Beginners — konu haritası](https://www.hackingwithswift.com/read/0/overview)
- [Day 37 — iExpense temel veri akışı](https://www.hackingwithswift.com/100/swiftui/37)
- [Variables and constants](https://www.hackingwithswift.com/read/0/2/variables-and-constants)
- [Closures](https://www.hackingwithswift.com/read/0/21/closures)
- [Optionals](https://www.hackingwithswift.com/read/0/12/optionals)
- [Error handling](https://www.hackingwithswift.com/quick-start/beginners/how-to-handle-errors-in-functions)

## Apple ve resmi Swift dil kitabı

- [Swift dil kitabı](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)
- [State](https://developer.apple.com/documentation/swiftui/state), [Binding](https://developer.apple.com/documentation/swiftui/binding), [Observation ile model yönetimi](https://developer.apple.com/documentation/swiftui/managing-model-data-in-your-app)
- [Codable](https://developer.apple.com/documentation/foundation/encoding-and-decoding-custom-types), [UserDefaults](https://developer.apple.com/documentation/foundation/userdefaults), [Swift Testing](https://developer.apple.com/documentation/testing/definingtests)

Bu dosya ileride yeni konularla genişletilebilir. Bir kavram eklendiğinde: ön koşulu → küçük Swift örneği → kelime çözümü → projedeki kullanım → yazma alıştırması sırasını koruyacağız. Eski bölüme sessizce yeni davranış atfetmek yerine güncel kodla farkını belirteceğiz.


# Güncel ders — IEXP-005: yükleme hatasında yazma koruması

## Problem

Diskte veri var ama decoder okuyamıyor. Bellek listesi boş kalıyor. Bu listeye yeni kayıt eklenirse didSet bütün listeyi yeniden saklayabilir; eski verinin üzerine yazılır. Henüz okunamayan veri silinmiş değildir ve onu korumak istiyoruz.

## Koşulun anlamı

loadErrorMessage, hata yokken nil; yükleme başarısızsa açıklama metni taşıyor. Bu aşamada bu özelliği yalnızca yükleme hatası için kullanıyoruz. Mesajı sırf uyarıyı kapatmak için nil yapmak, korumayı da kaldırabileceğinden daha sonra dikkat gerektirir.

- nil: Yükleme hatası yok, saklamaya devam edilebilir.
- Hata metni: Yükleme başarısız, eski veriyi değiştirecek yazma yapılmamalı.

## guard neden didSet'in başında?

Önce devam etme koşulu kontrol edilir. Koşul sağlanmazsa return, yalnızca property observer'ın çalışmasını bitirir. Encoder ve UserDefaults.set çağrısına ulaşılmaz. return burada uygulamayı kapatmaz, önceki dizi değişikliğini geri almaz ve formun Save işlemini kendiliğinden iptal etmez.

Bu nedenle koruma iki aşamalı: önce saklanan veriyi korumak, sonra arayüzde hata durumunu gösterip ekleme/düzenleme/silmeyi engellemek. İlk değişiklik tek başına taskın tamamı değildir.

## Kendine sor

Hata metni varsa “hata yok” koşulu true mu false mu olur? Bu durumda encoder'a ulaşılmalı mı? İsmi farklı olsa bile aynı guard mantığını başka bir veri yazma işleminde kullanabilir misin?


## Eklediğimiz guard tam olarak neyi koruyor?

`guard loadErrorMessage == nil else { return }`, didSet'in başında bir yazma kontrolü yapar. Hata yoksa devam edilir; yükleme hatası varsa bu observer'dan çıkılır. Eski verinin üzerine yazacak JSONEncoder/UserDefaults.set satırlarına ulaşılmaz.

### Örnek: cihazda 20 kayıt var ama okunamıyor

1. UserDefaults içinde eski kayıtların Data değeri var.
2. Decoder bunları okuyamıyor. Bellekteki liste boş kalıyor; catch hata mesajını dolduruyor.
3. Kullanıcı yeni bir Kahve kaydı eklemeye çalışıyor. Bellekteki items değişiyor ve didSet çalışıyor.
4. Guard hata mesajının nil olmadığını görüyor; UserDefaults'a yeni liste yazılmıyor.

**Guard olmadan:** Bellekteki tek Kahve kaydı saklanabilir ve eski 20 kaydı taşıyan veri üzerine yazılabilir.

**Guard ile:** Bu didSet üzerinden saklama yapılmaz; eski baytlar yerinde kalır. Eski kayıtlar henüz okunmuş, onarılmış veya ekranda gösterilmiş olmaz.

### İki ayrı yer var

| Yer | Ne taşır? | Bu kontrol ne yapıyor? |
|---|---|---|
| Bellekteki items | Uygulama çalışırken kullanılan liste | Yapılmış değişikliği geri almıyor. |
| UserDefaults | Sonraki açılış için saklanan veri | Yükleme hatasında üstüne yazmayı engelliyor. |

### Yapmadıkları

Guard hatalı veriyi düzeltmez, eski kayıtları geri yüklemez, kendiliğinden yedek oluşturmaz. Save butonunu kapatmaz. Mevcut AddView kodunda append ve dismiss yine çalışabileceğinden kullanıcı kaydettiğini sanabilir; o yeni kayıt cihazda saklanmış olmaz. Sonraki geliştirme, hata mesajını ekranda göstermek ve bu durumda ekleme/düzenleme/silmeyi engellemek olacak. Hata alanını yalnız uyarıyı kapatmak için nil yapmamalıyız; o zaman yazma koruması da kalkar.

**Defter cümlesi:** Önceki veriyi okuyamadıysam, elimdeki eksik listeyi onun üzerine yazmıyorum.
