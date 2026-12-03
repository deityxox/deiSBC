# Sürüm notları

## v2.0.4 — 2026-12-03

deity's SBC Solver for FC Web App — v2.0.4 · Düzeltme

## TOTW kartlar artık kendi fiyatlarıyla
- TOTW (ve diğer özel) kartlar artık normal altın sürümünün değil, kendi sürümlerinin FUT.GG fiyatıyla gösterilir.
- Çözücü önerisini de bu fiyata göre yapar.
- "TOTW: Min. 1" gibi şartlarda konsept kart aranırken yalnızca gerçek TOTW sürümü seçilir; aynı oyuncunun normal sürümü TOTW sanılmaz.
- FUT.GG'de fiyatı olmayan özel kartlar normal kart gibi değil, Ayarlar'daki özel kart çarpanıyla tahmin edilir.

## Panel
- Kadroda ve satın alma listesinde TOTW kartların yanında "TOTW" etiketi çıkar.
- Fiyatın üzerine gelince hangi sürümün fiyatı olduğu (ör. "TOTW sürümü") ya da fiyatın tahmin olduğu yazar.

## Önemli
- Bu sürüm yeni izin istemez; güncellemeden sonra Web App sekmesini bir kez yenile.

## v2.0.3 — 2026-12-03

deity's SBC Solver for FC Web App — v2.0.3 · Düzeltme

## Görev şartları Web App'teki gibi yazılıyor
- Paneldeki şart listesi artık Web App'in "Görev Şartları" bölümündeki yazıyı aynen kullanır.
  Örnek: "Haftanın Takımı (TOTW): Min. 1 Oyuncu".
- Önceden bazı şartlar "Nadirlik 3: Min. 1" gibi iç kodlarla görünüyordu. Çözücü doğru şarta göre çalışıyordu; yalnızca yazı farklıydı.
- Web App'in şart listesi okunamazsa panel yine anlaşılır adlar kullanır: Haftanın Takımı (TOTW), Nadir, Icon.

## Önemli
- Bu sürüm yeni izin istemez; güncellemeden sonra Web App sekmesini bir kez yenile.

## v2.0.2 — 2026-12-03

deity's SBC Solver for FC Web App — v2.0.1 · Çözücü güncellemesi

## Daha güçlü çözücü: karmaşık SBC'ler artık çok daha kararlı
Çok şartlı, zor kadro kurma görevlerinde "çözüm bulunamadı" hatası büyük ölçüde azaldı.
- Kesin şartlar (ör. "11 Gümüş", "en fazla 0 nadir") daha aramaya başlamadan uygulanır; çözücü imkânsız kartlarla vakit kaybetmez.
- Hedefli onarım: kimya, reyting, aynı lig / ulus / kulüp, farklı lig / kulüp sayısı ve "en az X oyuncu" şartlarından hangisi eksikse çözücü doğrudan onu düzeltecek kartı arar.
- Aynı lig, ulus ya da kulüpten çok oyuncu isteyen görevlerde arama, kulübündeki en kalabalık gruplardan başlar.
- Zor görevlerde çözücü pes etmeden önce arama süresini kendiliğinden uzatır (Hızlı ~3 sn · Normal ~8 sn · Derin ~20 sn'ye kadar).
- Şartlara çok yaklaşan kadrolar son adımda tek tek kart değiştirilerek tamamlanır.
- İç testlerde, çözümü kesin olarak var olan zor görevlerde başarı oranı %80'den %100'e çıktı.

## Kimya şartı yoksa pozisyon önemsiz
- Görevde kimya şartı (toplam kimya ya da oyuncu başı kimya) yoksa çözücü artık mevkilere bakmaz, doğrudan en ucuz kadroyu kurar.
- Kartlar yine de maliyet değişmeden olabildiğince kendi mevkilerine dizilir.
- Ayarlar → Çözüm → "Kimya şartlı görevlerde de pozisyonu yoksay" kimya şartı olan görevlerde de pozisyonu yoksaymayı zorlar.

## Daha sade panel başlığı
- Başlıkta yalnızca logo ve yanında "Web App bağlı" / "SBC algılandı" durumları kaldı; Galeri düğmesi ve paket rozeti kaldırıldı.
- Galeri Alt+G ile açılmaya devam eder; lisans bilgilerin Ayarlar sekmesinde.
- Kalan çözme hakkın her çözümden sonra Web App'in kendi bildirimiyle gösterilir.

## Yeni: Konsept oyuncularla tamamlama
Kulübünde 2-3 kart eksik kalıyorsa çözücü artık vazgeçmiyor:
- Eksik kalan yerler için uygun konsept oyuncuları arar ve kadroyu onlarla tamamlar.
- Panelde "🛒 Satın alınacak N konsept kart" bölümü çıkar; hangi kartları alman gerektiği ve tahmini maliyeti yazılır.
- Konsept kart içeren çözümde "Gönder" düğmesi gizlenir; kartları alıp yeniden çözdüğünde kadro gönderilebilir hale gelir.
- Ayarlar → Çözüm: "Konsept oyuncularla tamamla" (varsayılan açık) ve "En fazla konsept kart" (1-5, varsayılan 3).
- Konsept arama yalnızca EA'nın konsept oyuncu listesini kullanır; transfer pazarına istek gönderilmez.

## Yeni desteklenen şart türleri
- İlk sahip oyuncular (First Owner)
- Takas edilebilir / edilemez oyuncu şartları
- TOTW / In-Form oyuncu sayısı
- Kiralık oyuncu şartları
- Reyting sayısı şartlarında "en fazla" ve "tam" seçenekleri artık doğru okunuyor.

## Önemli
- Konsept kartlar kulübünde olmadığı için çözümle birlikte otomatik satın alınmaz; listedeki kartları kendin alman gerekir.
- Bu sürüm yeni izin istemez; güncellemeden sonra Web App sekmesini bir kez yenile.

## v2.0.1 — 2026-12-03

deity's SBC Solver for FC Web App — v2.0.1 · Çözücü güncellemesi

## Daha güçlü çözücü: karmaşık SBC'ler artık çok daha kararlı
Çok şartlı, zor kadro kurma görevlerinde "çözüm bulunamadı" hatası büyük ölçüde azaldı.
- Kesin şartlar (ör. "11 Gümüş", "en fazla 0 nadir") daha aramaya başlamadan uygulanır; çözücü imkânsız kartlarla vakit kaybetmez.
- Hedefli onarım: kimya, reyting, aynı lig / ulus / kulüp, farklı lig / kulüp sayısı ve "en az X oyuncu" şartlarından hangisi eksikse çözücü doğrudan onu düzeltecek kartı arar.
- Aynı lig, ulus ya da kulüpten çok oyuncu isteyen görevlerde arama, kulübündeki en kalabalık gruplardan başlar.
- Zor görevlerde çözücü pes etmeden önce arama süresini kendiliğinden uzatır (Hızlı ~3 sn · Normal ~8 sn · Derin ~20 sn'ye kadar).
- Şartlara çok yaklaşan kadrolar son adımda tek tek kart değiştirilerek tamamlanır.
- İç testlerde, çözümü kesin olarak var olan zor görevlerde başarı oranı %80'den %100'e çıktı.

## Yeni: Konsept oyuncularla tamamlama
Kulübünde 2-3 kart eksik kalıyorsa çözücü artık vazgeçmiyor:
- Eksik kalan yerler için uygun konsept oyuncuları arar ve kadroyu onlarla tamamlar.
- Panelde "🛒 Satın alınacak N konsept kart" bölümü çıkar; hangi kartları alman gerektiği ve tahmini maliyeti yazılır.
- Konsept kart içeren çözümde "Gönder" düğmesi gizlenir; kartları alıp yeniden çözdüğünde kadro gönderilebilir hale gelir.
- Ayarlar → Çözüm: "Konsept oyuncularla tamamla" (varsayılan açık) ve "En fazla konsept kart" (1-5, varsayılan 3).
- Konsept arama yalnızca EA'nın konsept oyuncu listesini kullanır; transfer pazarına istek gönderilmez.

## Yeni desteklenen şart türleri
- İlk sahip oyuncular (First Owner)
- Takas edilebilir / edilemez oyuncu şartları
- TOTW / In-Form oyuncu sayısı
- Kiralık oyuncu şartları
- Reyting sayısı şartlarında "en fazla" ve "tam" seçenekleri artık doğru okunuyor.

## Önemli
- Konsept kartlar kulübünde olmadığı için çözümle birlikte otomatik satın alınmaz; listedeki kartları kendin alman gerekir.
- Bu sürüm yeni izin istemez; güncellemeden sonra Web App sekmesini bir kez yenile.

## v2.0.0 — 2026-12-02

deity's SBC Solver for FC Web App — v2.0.0 · Büyük güncelleme

## Yeni: FUT Galeri — Galeri Yardımcısı
Eklentiye FUT Galeri için eksiksiz bir yardımcı geldi. Galeri setlerini takip et, notunu planla, eksik kartları en ucuza tamamla.
Galeri Yardımcısı yeni Elite Gallery paketine özeldir (aşağıya bak).
- Yüzen pencere: panelin başlığındaki "Galeri" düğmesi ya da Alt+G ile Web App'in üzerinde açılır.
  Başlıktan sürükle, sağ alt köşeden boyutlandır, başlığa çift tıkla tam boy yap; Esc ya da ✕ ile kapat.
  Konumu ve boyutu hatırlanır; "Ayrı sekmede aç" ile tam sekmede de kullanabilirsin.
- 198 galeri seti: lig ve nadirlik sekmeleri, set puanı, D·C·B·A·S notları ve kazanılacak token sayısı.
- Genel sekmesi: en ucuz sonraki token, tamamlanmaya en yakın setler, bütçenle en çok token.
- İki çözücü: fut.gg'nin önerdiği dizilim ya da sendeki kartları bedava sayan Galeri Yardımcısı çözümü; ikisinin maliyeti yan yana.
- Token planlayıcı: hedef token ya da bütçeye göre en ucuz plan.
- Çoklu seçim ve "Sırayla al": seçtiğin setleri eşitleyip ulaşılabilir en yüksek notla tamamlar.
- Eksik kartları alma: kart başı fiyat sınırı, toplam bütçe, coin ve transfer listesi kontrolüyle.
- Son alımlar: galeriden alınan son 200 kart, ödenen ve fut.gg fiyatıyla.
- Transfer pazarında galeride zaten toplanmış kartlara "✓ Galeride" rozeti.
- Set kataloğu her gün fut.gg'den kendiliğinden güncellenir.
- Panelle aynı sade koyu tema; Ayarlar → Dil seçimi galeriyi de Türkçe / İngilizce yapar.

## Yeni paket: Elite Gallery
- FUT Galeri Yardımcısı + günde 200 SBC çözme hakkı.
- Free, Premium ve Elite'te galeri penceresi açılır ama "paketini yükselt" uyarısı çıkar; Elite Gallery kodunu doğrudan bu ekrandan girebilirsin.
- Mevcut paketlerin SBC çözme hakları değişmedi: Free 10 · Premium 100 · Elite 200.

## Kısayollar
- Alt+S: açık SBC'yi çöz · Alt+X: paneli aç · Alt+G: FUT Galeri'yi aç / kapat (yeni)

## Önemli
- Galeri penceresindeki canlı fiyat, alım ve satışa koyma işlemleri EA transfer pazarını kullanır.
  EA'nın kullanım koşulları otomatik alımı yasaklar; hesabın kısıtlanabilir. Ölçülü kullan.
  SBC çözücünün kendisi transfer pazarına hiçbir istek göndermez.
- Bu sürümle eklentiye yeni izinler eklendi; Chrome güncellemeden sonra onay isteyebilir.
- Galeri penceresini ilk kez açmadan önce Web App sekmesini bir kez yenile.

## v1.9.0 — 2026-12-02

deity's SBC Solver 1.9.0

## v1.3.2 — 2026-11-27

deity's SBC Solver for FC Web App — v1.3.2

## Yenilikler
- İngilizce dil seçeneği: Ayarlar → Görünüm → Dil / Language.
- Üyelik süresi uyarısı: süreli kodlarda bitişe 3 gün kala panelde uyarı çıkar; Lisans kartında kalan süre görünür.
- Üyelik sona erdiğinde (süresi doldu, iptal edildi ya da cihaz koddan çıkarıldı) panel nedenini söyler.

## v1.3.1 — 2026-11-27

Fix scan sbc system.

## v1.3.0 — 2026-11-27

deity's SBC Solver for FC Web App — v1.3.0

## Yenilikler
- Kulübümle neyi yapabilirim?: Kulüp sekmesinde "SBC'leri tara" ile açık bütün kadro SBC'leri kulübünle çözülür,
  en ucuza yapılabilenler listelenir. Her satıra tıklayınca kullanılacak kadro görünür. Kadrolara dokunulmaz, hak düşmez.
- İngilizce dil seçeneği: Ayarlar → Görünüm → Dil / Language.
- Üyelik süresi uyarısı: süreli kodlarda bitişe 3 gün kala panelde uyarı çıkar; Lisans kartında kalan süre görünür.
- Üyelik sona erdiğinde (süresi doldu, iptal edildi ya da cihaz koddan çıkarıldı) panel nedenini söyler.

## Notlar
- Tarama, SBC listesini okumak için EA'ya aralıklı istekler gönderir ve 1–2 dakika sürebilir; istediğin an durdurabilirsin.

## v1.2.1 — 2026-11-27

Lisans yönetiminde düzeltmeler ve yeni lisans yönetim sistemi iyileştirmeleri.

## v1.2.0 — 2026-11-27

deity's SBC Solver for FC Web App — v1.2.0

## Yenilikler
- Üyelik sistemi: üç seviye, günlük SBC çözme hakkı
  - Free: günde 10 çözüm (kod gerekmez)
  - Premium: günde 100 çözüm
  - Elite: günde 200 çözüm
- Haklar her gün Türkiye saatiyle 18:00'de yenilenir.
- Yalnızca başarılı çözümler hak düşer (normal çözüm, One-Click ve FUT.GG aktarımı); çözüm bulunamazsa hak gitmez.
- Ayarlar → Lisans: üyelik kodunu girip etkinleştir, bugün kalan hakkı ve yenilenme saatini gör.
- Panel başlığında kalan hak göstergesi (ör. "Premium · 87/100"); azalınca turuncu, bitince kırmızı olur.
- Bir üyelik kodu en fazla 2 cihazda kullanılabilir; "Bu cihazdan kaldır" ile başka bir cihaza taşınabilir.

## Notlar
- Hak bittiğinde çözme düğmeleri bir sonraki 18:00'e kadar çalışmaz; ekranda ne zaman yenileneceği yazar.
- Üyelik kontrolü için yalnızca rastgele bir cihaz kimliği ve girdiğin kod gönderilir.

## v1.1.3 — 2026-11-27

deity's SBC Solver for FC Web App — v1.1.3

## Yenilikler
- "Yenilikler" penceresi: Web App açıldığında, kurulu sürümün notları ekranda bir pencerede gösterilir.
  Her sürüm için bir kez çıkar; Tamam, pencere dışına tıklama ya da Esc ile kapanır.

## Düzeltmeler
- Kurulum komutundaki (irm … | iex) bozuk Türkçe karakterler düzeltildi: kurulum ve güncelleme mesajları artık
  Windows PowerShell'de doğru görünür.

## v1.1.2 — 2026-11-27

deity's SBC Solver 1.1.2

## v1.1.1 — 2026-11-27

deity's SBC Solver for FC Web App — v1.1.1

EA SPORTS FC Ultimate Team Web App için Chrome eklentisi. Açık SBC'yi kulübündeki oyunculardan en ucuz şekilde çözer.

## SBC çözme
- Tek tıkla çöz (Alt+S): takım reytingi (min / maks / tam), toplam ve oyuncu başı kimya, lig / ulus / kulüp sayısı,
  aynı lig / ulus / kulüp, nadirlik / TOTW, kalite (bronz / gümüş / altın), OVR şartları
- Çöz ve Gönder; isteğe bağlı otomatik gönderim ve onay penceresi
- En ucuz kadro: FUT.GG fiyatlarıyla gerçek coin maliyeti en aza indirilir; kesin reyting optimizasyonu
  (kaleci farkında) + gelişmiş arama
- Takas edilemez ve kopya/depo kartlar önce harcanır; az bulunan lig/ulus/kulüp kartları saklanır,
  gereksiz yüksek reyting harcanmaz
- Kimya FC kurallarıyla hesaplanır (Icon/Hero bonusları dahil); kaleye kaleci yerleştirilir
- 📌 Kilitle: seçtiğin oyuncu slotunda sabit kalır · ↻ Başka çözüm: önceki oyuncuları kullanmayan alternatif
- Toplu çözüm: tekrarlanabilir SBC'leri N kez çöz + gönder (rastgele bekleme ile)
- Tüm seti çöz: setteki tamamlanmamış görevleri sırayla çözüp gönderir
- 🧹 Kadroyu temizle: kilitli slotlara dokunmadan oyuncuları kaldırır
- Çözümsüzse teşhis: hangi şartın neden sağlanamadığını söyler
- 🛒 Satın alma listesi: eksik oyuncuları ve tahmini maliyeti gösterir

## FUT.GG entegrasyonu
- FUT.GG çözümünü aktar: SBC'nin FUT.GG'deki en ucuz çözümünü getirir; kulübünde olan kartları kendi kopyanla,
  olmayanları doğru kart türünde konsept kart olarak yerleştirir
- Kart üstü fiyat: Web App'teki her kartta GG + coin + FUT.GG fiyatı; altta Satılabilir / 🔒 Satılamaz
- PC / konsol fiyatı seçilebilir. EA transfer pazarına hiçbir istek gönderilmez.

## One-Click (puanlı) SBC'ler
- Hedef puana ulaşan en ucuz kart setini bulur ve EA ekranında seçer
- Uygun kartları EA'nın kendi aramasıyla (kulüp + depo) toplar
- Mevcut seçimi korur, yalnızca kalan puanı doldurur; seçimden sonra EA puanını doğrular, tutmazsa geri alır
- Hedefe ulaşılamıyorsa kısmi seçim önerir ("X puan eksik kalır")
- EA'nın One-Click ekranına "⚡ En ucuz kartları seç" düğmesi eklenir (panel kapalıyken de çalışır)

## Oyuncu havuzu ve korumalar
- Korunanlar: aktif kadro, favoriler, başka SBC kadrosundaki kartlar, özel kartlar (şart istemedikçe), Evolution,
  Icon/Hero, akademi ve kiralık kartlar
- Kart türleri: bronz / gümüş / altın / nadir / sıradan / TOTW ayrı ayrı açılıp kapatılabilir
- Atanmamış kartları kullan · yalnızca SBC deposu · yalnızca kopyalar · yalnızca takas edilemezler
- Reyting alt/üst sınırı; hariç ligler, uluslar ve korunan oyuncular (aranabilir seçim listeleri)
- Bu SBC'ye özel ayarlar: her SBC için kendi kart türü / koruma / reyting ayarları

## Arayüz
- Chrome kenar çubuğunda açılan panel (istenirse sayfa içi panel); sade, modern koyu tema
- Kısayollar: Alt+S çöz · Alt+X paneli aç
- Kulüp analizi: reyting dağılımı, kopya sayısı, tahmini kulüp değeri
- Geçmiş: tamamlanan SBC'ler ve harcanan değer; kayda tıklayınca kadronun içeriği görünür
- EA üst başlığını gizleme seçeneği (ekrana yer açar)
- Bağlantı teşhisi: Web App güncellemesinden sonra neyin değiştiğini gösterir, rapor kopyalanabilir

## Güvenlik ve kararlılık
- EA "meşgul / hız sınırı" yanıtı verirse beklenip tekrar denenir; gönderimler arasında bekleme süresi bırakılır

## Kurulum ve güncelleme
- Tek komutla kurulum (PowerShell): eklenti %LOCALAPPDATA%\deiSBC klasörüne kurulur
- Panelde "⬇ Güncelle": yeni sürüm tek tıkla indirilip kurulur, eklenti ve Web App sekmesi kendiliğinden yenilenir
- Ayarlar ve geçmiş güncellemelerde korunur; sürüm kontrolü 6 saatte bir (Ayarlar → Sürüm ile hemen de yapılabilir)

Uyarı: EA'nın kullanım koşulları otomasyonu yasaklar. Toplu çözüm ve otomatik gönderimi ölçülü kullanın.

