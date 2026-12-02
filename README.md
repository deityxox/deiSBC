# deity's SBC Solver for FC Web App

EA SPORTS FC Ultimate Team Web App için Chrome eklentisi: açık SBC'yi kulübündeki oyunculardan **en ucuz şekilde** çözer,
One-Click SBC'lerde en ucuz kartları seçer, FUT.GG çözümünü aktarır.

Son sürüm: **2.0.0** · [Sürüm notları](CHANGELOG.md) · [Tüm sürümler](https://github.com/deityxox/deiSBC/releases)

## Kurulum (Windows, bir kez)
1. **PowerShell**'i açın (Başlat → "PowerShell") ve şu satırı yapıştırıp Enter'a basın:
   ```powershell
   irm https://github.com/deityxox/deiSBC/releases/latest/download/install.ps1 | iex
   ```
   Eklenti `%LOCALAPPDATA%\deiSBC` klasörüne kurulur, `chrome://extensions` sayfası açılır ve klasör yolu panoya kopyalanır.
2. Açılan sayfada sağ üstten **Geliştirici modu**'nu açın.
3. **Paketlenmemiş öğe yükle** → pencerenin adres çubuğuna **Ctrl+V** → **Klasör seç**.
4. Araç çubuğundaki 🧩 menüsünden **deity's SBC Solver**'ı sabitleyin. FC Web App'i açın ve simgeye tıklayın.

> Chrome, mağaza dışı eklentileri güvenlik gereği otomatik ekletmez; 2. ve 3. adımlar yalnızca ilk kurulumda gerekir.

## Güncelleme
Yeni sürüm çıkınca eklenti panelinin üstünde **⬇ Güncelle** düğmesi görünür. Tıklayın: yeni sürüm indirilir, eklenti ve
Web App sekmesi kendiliğinden yenilenir. Ayarlarınız ve geçmişiniz korunur.

Düğme "Güncelleyici kurulu değil" derse kurulum komutunu (1. adım) bir kez daha çalıştırın.

## Kullanım
- **Alt+S**: açık SBC'yi çözer · **Alt+X**: paneli açar · **Alt+G**: FUT Galeri (galeri setleri, notlar, token planlayıcı)
- **Ayarlar**: korunacak oyuncular/ligler, kart türleri, fiyat platformu (PC/konsol) ve daha fazlası
- Fiyatlar FUT.GG'den okunur; EA transfer pazarına hiçbir istek gönderilmez.

## Kaldırma
`chrome://extensions` → deity's SBC Solver → **Kaldır**, ardından `%LOCALAPPDATA%\deiSBC` klasörünü silin.

## Uyarı
EA'nın kullanım koşulları otomasyonu yasaklar. Toplu çözüm ve otomatik gönderimi ölçülü kullanın; risk size aittir.
