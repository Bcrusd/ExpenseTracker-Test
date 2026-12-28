# iExpense ile 30 günlük GitHub çalışma programı

Amaç, iExpense'i geliştirirken çalışmanı GitHub'da anlaşılır biçimde göstermek ve SwiftUI bilgini yeniden toplamak. Günde 45–60 dakika ayır. Mağaza yayını, ücretli hesap veya canlı satın alma bu programın koşulu değil. Başladığın gün 1. gündür; bir günü kaçırırsan kaldığın görevden devam et.

Profildeki kareler yerine tamamladığın işleri ölç. İnceleme yaptığın gün de değerlidir. Değişiklik yoksa commit oluşturma; boş veya geçmiş tarihli commit kullanma. Bugünkü program kurulumu tamamlandı; aşağıdaki görevler sen yaptıkça işaretlenecek. Bu plan zamanlanmış bildirim veya otomatik kod gönderimi oluşturmaz.

## Rollerimiz

- Sen mobil geliştiricisin: denersin, kendi çözümünü yazarsın, anlamadığın noktayı sorarsın.
- Ben ürün yöneticisi olarak işi ve bitiş koşulunu belirlerim; tasarımda yönlendirir, kodunu kıdemli iOS geliştiricisi gibi incelerim.
- Görev ağır gelirse küçültürüz. Sen açıkça devretmedikçe öğrenme görevinin tamamını senin yerine yazmam.

## Günlük düzen

| Süre | İş |
| --- | --- |
| 5 dakika | Son değişikliği oku, bugünün görevini ve bitiş koşulunu seç. |
| 10 dakika | İlgili kodu incele; bilmediğin en fazla üç terimi not al. |
| 25–35 dakika | Tek küçük değişikliği yap veya incelemeyi tamamla. |
| 10 dakika | Sonucu kontrol et; değişen satırları oku, GitHub'a gönder ve kısa not bırak. |

Yalnızca 15 dakikan varsa bir davranışı dene, sonucu ve sıradaki adımı yaz. Yarım işi ertesi gün sürdür; tamamlanmış gibi işaretleme.

## GitHub terimleri

- **Repository / depo:** Kod ve değişiklik geçmişinin bulunduğu proje.
- **Issue / görev:** Sorunu, yapılacak işi ve bitiş koşulunu anlatan kayıt.
- **Branch / dal:** Ana sürümü değiştirmeden çalıştığın geliştirme alanı.
- **Diff:** Önceki ve sonraki satırlar arasındaki fark.
- **Commit:** Birbiriyle ilgili değişikliklerin açıklamalı kaydı.
- **Push:** Yerel kayıtlarını GitHub'a gönderme.
- **Pull request / PR:** Değişikliği incelemeye ve ana sürüme katmaya açan kayıt.
- **Merge:** İncelenen değişikliği ana sürüme birleştirme.
- **Regression / gerileme:** Önceden çalışan davranışın yeni değişiklikle bozulması.

## Görevi nasıl yürüteceğiz

İlk hafta için gerçek GitHub görevleri açıldı ve Bcrusd hesabına atandı. [Ana takip kaydı #6](https://github.com/Bcrusd/ExpenseTracker-Test/issues/6) üzerinden ilerle. Aynı görevleri yeniden açma:

| Plan günü | GitHub görevi |
| --- | --- |
| D01 | [#7 — Uygulamayı incele](https://github.com/Bcrusd/ExpenseTracker-Test/issues/7) |
| D02 | [#8 — İlk dal ve PR](https://github.com/Bcrusd/ExpenseTracker-Test/issues/8) |
| D03 | [#9 — Veri akışı](https://github.com/Bcrusd/ExpenseTracker-Test/issues/9) |
| D04 | [#10 — Para girişi kontrolü](https://github.com/Bcrusd/ExpenseTracker-Test/issues/10) |
| D05 | [#11 — Sınır testi](https://github.com/Bcrusd/ExpenseTracker-Test/issues/11) |
| D06 | [#12 — Erişilebilirlik incelemesi](https://github.com/Bcrusd/ExpenseTracker-Test/issues/12) |
| D07 | [#13 — Haftalık değerlendirme](https://github.com/Bcrusd/ExpenseTracker-Test/issues/13) |

1. Tek iş seç. İlk hafta yukarıdaki mevcut görevi kullan. Yeni bir iş gerekiyorsa GitHub'da **Issues → New issue → Çalışma görevi** şablonuyla hedef ve bitiş koşulunu yaz.
2. GitHub Desktop'ta doğru depoyu aç, **Fetch origin** yap. Gelen değişiklik varsa ve yerel çalışman temizse **Pull origin** ile al.
3. **Current Branch → New Branch** ile örneğin `codex/d01-app-review` dalını aç. Başka görevin yarım değişikliklerini ekleme.
4. Tek işi yap. Davranış değiştiyse ilgili testi veya kullanım senaryosunu kontrol et; yalnızca belge değiştiyse yazım ve bağlantı kontrolü yeterli.
5. GitHub Desktop'ta değişen satırları oku. Yalnızca bu işe ait dosyaları seç; açıklayıcı bir commit yaz, **Push origin** veya ilk sefer **Publish branch** yap.
6. **Create Pull Request** ile inceleme kaydı aç. Şablonda problemi, sonucu ve doğrulamayı yaz. Gerçek issue numaranı `Closes #NUMARA` ile bağla; `NUMARA` metnini aynen bırakma.
7. Bana PR bağlantısını gönder. Gerekli düzeltmeleri aynı dalda yaparız. Hazır olduğunda birleştiririz; başka bir kişiden onay alınmış gibi göstermeyiz.

Her gün ayrı PR gerekmez. Bir özelliğin uygulama ve test günleri aynı PR'da ilerleyebilir. İlgisiz işe yeni dal aç. Örnek anlamlı commit: `docs: record expense editing behavior`.

## Günlük görevler

Kodlar plan kimliğidir; gerçek GitHub issue numarası değildir. Görevler henüz yapılmadı. Bir iş uzun sürerse sonraki güne taşırız; bitiş koşulu takvimden önemlidir.

| Bitti | Gün | Görev | Tamamlanma koşulu |
| --- | --- | --- | --- |
| [ ] | 01 | Uygulamayı yeniden tanı | Üç kurgu harcama ekle, birini düzenle, uygulamayı yeniden aç; gerçek sonuçları günlüğe yaz. |
| [ ] | 02 | İlk dal ve PR akışını tamamla | 1. günün notunu ayrı dalda gönder; PR'da denediğin işlemler belli olsun. |
| [ ] | 03 | Veri akışını anlat | `AddView` girdisinden `Expenses.items` güncellemesine ve diske kayda kadar akışı kendi cümlelerinle yaz. |
| [ ] | 04 | Para girişi sınırlarını incele | Boşluk, sıfır, negatif, yanlış ayırıcı ve üç ondalık basamağı dene; beklenen ve gerçek sonuçları yaz. |
| [ ] | 05 | Eksik bir para girişi testi ekle | Var olanları tekrarlamayan bir senaryo seç, beklenen sonucu açıkla; testi çalıştır. |
| [ ] | 06 | Büyük yazı ve koyu görünümü incele | Ana ve ekleme ekranında kesilen metin varsa kurgu verili ekran görüntüsüyle kaydet. |
| [ ] | 07 | Haftayı değerlendir | Gerçek üç bulgu ve bir sonraki düzeltmeyi seç. Sorun yoksa bunu açıkça yaz. |
| [ ] | 08 | Modeli ayrı dosyaya taşı | `ExpenseItem` ayrı dosyada olsun; alanlar ve kayıt biçimi değişmesin, proje derlensin. |
| [ ] | 09 | Depolama sınıfını ayır | `Expenses` ayrı dosyada olsun; kayıt anahtarı ve davranış değişmesin, depolama testleri geçsin. |
| [ ] | 10 | Aylık hesaplamayı ayır | `ExpenseMonth` ayrı dosyada olsun; mevcut testler geçsin, README dosya haritası güncellensin. |
| [ ] | 11 | Yıl geçişini doğrula | Aralık–ocak için mevcut testin kapsamadığı sınır senaryosu ekle; farklı yıl kayıtları karışmasın. |
| [ ] | 12 | Bir erişilebilirlik bulgusunu çöz | 6. gün bulgusundan tek düzeltme yap. Bulgu yoksa VoiceOver düğme adlarını incele ve gerçek ihtiyaç seç. |
| [ ] | 13 | Tasarım değişikliğini karşılaştır | Önce ve sonra görüntülerinde standart ve büyük yazıdaki sonucu kontrol et. |
| [ ] | 14 | İkinci haftayı teslim et | Hazır işleri birleştir, açıkları listele, yeni özellik eklemeden uygulamayı çalıştır. |
| [ ] | 15 | Bütçe davranışını incele | Bütçe yok, altında, tam sınırda ve üstünde durumlarını para birimi etiketiyle kontrol et. |
| [ ] | 16 | Bütçede küçük bir iyileştirme yap | Gerçek bulguya göre işi ve bitiş koşulunu yaz, sonra uygula. |
| [ ] | 17 | Bütçe değişikliğini doğrula | Hesaplama değiştiyse sınır testi; yalnızca metin veya düzen değiştiyse ekran kontrolü yap. |
| [ ] | 18 | JSON dışa aktarımını kontrol et | Kurgu kaydın ad, tarih, tutar ve para birimi dosyada bulunsun; kişisel veri paylaşma. |
| [ ] | 19 | CSV korumasını öğren | Çift tırnak, virgül ve formül öneki davranışını yardımcı kod üzerinden kendi örneklerinle açıkla; satın alma gerekmez. |
| [ ] | 20 | Fiş toplamına sınır testi ekle | Kurgu metinde indirim veya belirsiz toplam senaryosunu gerekçesiyle doğrula. |
| [ ] | 21 | Üçüncü haftayı teslim et | Testleri çalıştır; değişen davranışları ve açık kalanları kısa teslim notunda topla. |
| [ ] | 22 | UI testini planla | Açılış → ekleme → listede görme kontrollerini ve kişisel veriden yalıtım yöntemini yaz. |
| [ ] | 23 | Test verisi yalıtımını hazırla | Yalnızca test başlatma koşulunda ayrı depolama kullan; normal açılışın kayıtlarını etkilemediğini kontrol et. |
| [ ] | 24 | İlk anlamlı UI testini yaz | Boş örnek test yerine eklenen kurgu harcamanın listede göründüğünü doğrula; gerekirse iki güne böl. |
| [ ] | 25 | Testin tekrarlanabilirliğini kontrol et | Yeniden çalıştır; önceki koşudan kalan kayıt sonucu etkilemesin. |
| [ ] | 26 | Yapılandırmasız çalışmayı doğrula | Servis anahtarı olmadan temel özellikleri dene; SDK kodu ile canlı servis doğrulamasını ayrı belirt. |
| [ ] | 27 | Güncel ekranları hazırla | Kurgu verili açık ve koyu görünüm görüntülerini al; çalışmayan özellik tanıtma. |
| [ ] | 28 | README'yi kodla eşleştir | Dosya haritası, test sayısı, ekranlar ve eksikler güncel olsun. |
| [ ] | 29 | Projeni kendi cümlelerinle anlat | Durum yönetimi, kayıt, para birimi ayrımı, test ve fiş okumayı birer paragrafla açıkla. |
| [ ] | 30 | Portfolyo değerlendirmesi yap | Birleştirilen işleri, açık sorunları, sonraki üç hedefi ve doğrulanan özelliklerle kısa demo hazırla. |

## Bugünkü ilk görevin

**D01 — Mevcut davranışı incele.** Bugün uygulama kodunu değiştirme.

1. Xcode'da projeyi uygun bir simülatörde çalıştır.
2. Aynı ayda iki TRY ve bir USD kurgu harcama ekle. Toplamlarını kendin hesapla; uygulamada para birimlerinin ayrı gösterildiğini kontrol et.
3. TRY kaydının adını ve tutarını değiştir. Yeni kayıt oluşmadan mevcut kaydın güncellendiğini kontrol et.
4. Uygulamayı kapatıp aç; kayıtların korunup korunmadığına bak.
5. Aramayla bir kaydı bul. Silmeyi yalnızca kurgu kayıtta dene; doğru kaydın silindiğini kontrol et.
6. [Çalışma günlüğüne](CALISMA_GUNLUGU.md) tarih, denediğin işlemler, gerçek sonuç ve takıldığın noktayı yaz. Görev kutusunu ancak bitince işaretle.

Teslim: 5–10 satırlık gerçek kullanım notu. Notunu bana gönder; ikinci gün onu ilk PR'ına dönüştürürüz. Çalıştırmadıysan “çalıştı” yazma.

## Haftalık teslim

- Tamamlanan kullanıcı davranışı ne?
- Otomatik testle mi, elle mi kontrol edildi?
- Açık kalan iş ne?
- Sonraki haftanın tek önceliği ne?

Sırf aktivite için görünümü değiştirme veya dosya bölme. Yukarıdaki dosya ayırma görevleri, mevcut `ContentView.swift` içindeki model ve depolama sorumluluklarını anlamayı kolaylaştırmak içindir.

## Kaynaklar

- [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow): dal, değişiklik, PR, inceleme ve birleştirme akışı.
- [GitHub PR şablonları](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/creating-a-pull-request-template-for-your-repository): depodaki şablonun kullanımı.

Swift ve SwiftUI konularını çalışırken ilgili güncel Apple dokümanını birlikte seçeriz. Eski öğrenme notları mevcut kodun birebir açıklaması olmayabilir.
