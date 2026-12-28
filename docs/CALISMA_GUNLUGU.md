# iExpense çalışma günlüğü

## 28 Aralık 2026 · [D01 — Uygulamayı yeniden tanı](https://github.com/Bcrusd/ExpenseTracker-Test/issues/7)

- iPhone simülatöründe örnek kayıtlarla elle kontrol yaptım.
- İlk açılışta beyaz ekranda kaldım. Xcode, aylık toplam hesaplanırken etkin bir durma noktasında bekliyordu.
- Kahve (100 TRY), Market (250 TRY) ve Kitap (20 USD) ekledim. Beklediğim gibi 350 TRY ve 20 USD ayrı göründü.
- Kahve’yi Starbucks olarak düzenledim ve tutarı 150 TRY yaptım. Kayıt sayısı üçte kaldı.
- Uygulamayı kapatıp açınca üç kayıt, 400 TRY ve 20 USD gördüm.
- Starbucks’ı sildikten sonra tekrar açtım. Beklediğim gibi iki kayıt, 250 TRY ve 20 USD kaldı.
- Aynı adlı harcamaları UUID ile ayırabiliyorum. Arama sonucu sıralamayı değiştirse bile kaydın kimliği aynı kalıyor.
- [D02’de](https://github.com/Bcrusd/ExpenseTracker-Test/issues/8) bu notun değişikliklerini inceleyip bir pull request açacağım.

## Günlük kayıt şablonu

```text
Tarih:
Plan görevi: D01 gibi
Bugünkü hedef:
Gerçekte yaptığım:
Beklediğim sonuç:
Gördüğüm sonuç:
Kontrol veya test:
Öğrendiğim bir şey:
Takıldığım nokta:
Issue / PR bağlantısı: varsa
Sıradaki adım:
```

İnceleme gününde de gerçek gözlemlerini yazabilirsin. Bitmeyen görevi “devam ediyor” olarak belirt; günlük kaydı var diye görev tamamlanmış sayılmaz.
