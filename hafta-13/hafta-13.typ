// Kaynak: Olasılık ve İstatistik.pdf, s. 95–108 ("13. HAFTA" başlığından itibaren).
// 12. haftaya ait not kaynakta yok.
// Kaynak hataları için kullanıcı onayı: 19 Aralık 2026.
// s.99: d) ve e) şıklarında standartlaştırma öncesi P(X < 26) - P(X < 21) ve P(X < 23) - P(X < 14).
// s.104: s^2 örnekleme dağılımı tablosunda P(s^2 = 50) = 1/6 ve P(s^2 = 72) = 2/6.
// s.106: b) şıkkında E(Q̂_2^2) = 104.
#import "/_sablon/sablon.typ": *

#let _ana = rgb("#213B5E")
#let _vurgu = rgb("#386F9B")
#let _dolgu = rgb("#386F9B").transparentize(72%)
#let _acik = rgb("#386F9B").transparentize(90%)
#let _kesik = (dash: "dashed", thickness: 0.6pt)
#let _nf(x) = calc.exp(-x * x / 2)

// Standart / genel normal eğri; [a, b] aralığı boyanır, isaret: ((x, etiket), ...).
#let zcan(a, b, isaret, etiket: none) = tuval({
  import cetz.draw: *
  let sx = 0.62
  let h = 1.5
  let p(x) = (x * sx, h * _nf(x))
  let a2 = calc.max(a, -3.4)
  let b2 = calc.min(b, 3.4)
  let n = 48
  if b2 > a2 {
    line((a2 * sx, 0), ..range(0, n + 1).map(k => p(a2 + (b2 - a2) * k / n)), (b2 * sx, 0), close: true, fill: _dolgu, stroke: none)
  }
  line((-3.5 * sx, 0), (3.5 * sx, 0))
  catmull(..range(0, 69).map(k => p(-3.4 + k / 10)))
  for (i, (x, t)) in isaret.enumerate() {
    line((x * sx, 0), (x * sx, h * _nf(x)), stroke: _kesik)
    let yakin = i > 0 and calc.abs(x - isaret.at(i - 1).at(0)) < 0.9
    content((x * sx, if yakin { -0.58 } else { -0.28 }), text(size: 8.5pt, t))
  }
  if etiket != none { content((0.8, h + 0.05), etiket, anchor: "west") }
})

#let _tablo_baslik(metin) = text(weight: "bold", fill: _ana, metin)

#let icerik = [
= Normal Dağılımın Standartlaştırılması

// Kaynak s.97.
Ortalaması $mu$, varyansı $sigma^2$ olan normal dağılıma sahip bir $X$ rassal değişkeni için

$ X tilde.op N(mu, sigma^2) $

yazılır. Olasılık soruları sorulduğunda $X$ rassal değişkeninin kendi olasılık yoğunluk fonksiyonu üzerinden integral almak çok zordur. Bu nedenle $X tilde.op N(mu, sigma^2)$ dağılımına sahip her $X$ rassal değişkeni standart normal dağılıma (ortalaması $0$, varyansı $1$) dönüştürülebilir. Bu dönüşümden sonra istenilen olasılıklar standart normal dağılım tablosundan yararlanılarak hesaplanabilir.

#sekil(id: "H13-S1", baslik: [$X tilde.op N(mu, sigma^2)$ normal dağılım eğrisi], genislik: 48%)[
  #zcan(0, 0, ((0, $mu$),), etiket: $X tilde.op N(mu, sigma^2)$)
]

$ Z = (X - mu)/sigma tilde.op N(0, 1) $

$ z = (mu - mu)/sigma = 0 $

$ P(X < mu) = P(Z < 0) = 0","5 $

#bilgi[
  $ P(Z < 3","49) = 0","9998 $
  $ P(Z < 5","02) = 0","9998 $

  $3","49$'dan büyük her değer için olasılık $0","9998$'e yakınsar.
]

== İyileşme Süresi Örneği

// Kaynak s.98.
#ornek[
  İlaçla tedavi edilen hastaların iyileşme süresine göre dağılımı ortalaması $20$, standart sapması $5$ olan normal dağılıma sahiptir. Bu ilaçla tedavi edilecek bir hastanın:

  *a)* $22$ günden kısa sürede,
  *b)* $28$ günden fazla sürede,
  *c)* $18$ günden fazla sürede,
  *d)* $21$–$26$ gün arasında,
  *e)* $14$–$23$ gün arasında iyileşme olasılığı nedir?

  $X$: iyileşme süresi.

  $ X tilde.op N(20, 25) quad arrow.r quad mu = 20, quad sigma^2 = 25, quad sigma = 5 " (standart sapma)" $
]

#block(breakable: false)[
  *a)*

  #sekil(id: "H13-S2", baslik: [$X < 22$ alanının $Z < 0","4$ standart normal alanına dönüşümü], genislik: 88%)[
    #grid(columns: 3, column-gutter: 0.8em, align: horizon,
      zcan(-4, 0.4, ((0, $20$), (0.4, $22$))),
      $arrow.r$,
      zcan(-4, 0.4, ((0, $0$), (0.4, $0","4$))),
    )
  ]

  $ z = (X - mu)/sigma = (22 - 20)/5 = 0","4, quad P(Z < 0","4) = 0","6554 $
]

// Kaynak s.99.
*b)*
$ z = (28 - 20)/5 = 1","6 $
$ P(Z > 1","6) = 1 - P(Z < 1","6) = 1 - 0","9452 = 0","0548 $

*c)*
$ z = (18 - 20)/5 = -0","4 $
$ P(Z > -0","4) = P(Z < 0","4) = 0","6554 $

*d)*
$ P(X < 26) - P(X < 21) $
$ (26 - 20)/5 = 1","2, quad (21 - 20)/5 = 0","2 $
$ P(Z < 1","2) - P(Z < 0","2) = 0","8849 - 0","5793 $

*e)*
$ P(X < 23) - P(X < 14) $
$ (23 - 20)/5 = 0","6, quad (14 - 20)/5 = -1","2 $
$ P(Z < 0","6) - (1 - P(Z < 1","2)) dots $

#pagebreak()
== EK 1: Z Dağılımında Bazı Birikimli Olasılıkları Sağlayan Değerler

// Kaynak s.96.
#let z_satirlar = (
  (",0", (",5000", ",5040", ",5080", ",5120", ",5160", ",5199", ",5239", ",5279", ",5319", ",5359")),
  (",1", (",5398", ",5438", ",5478", ",5517", ",5557", ",5596", ",5636", ",5675", ",5714", ",5753")),
  (",2", (",5793", ",5832", ",5871", ",5910", ",5948", ",5987", ",6026", ",6064", ",6103", ",6141")),
  (",3", (",6179", ",6217", ",6255", ",6293", ",6331", ",6368", ",6406", ",6443", ",6480", ",6517")),
  (",4", (",6554", ",6591", ",6628", ",6664", ",6700", ",6736", ",6772", ",6808", ",6844", ",6879")),
  (",5", (",6915", ",6950", ",6985", ",7019", ",7054", ",7088", ",7123", ",7157", ",7190", ",7224")),
  (",6", (",7257", ",7291", ",7324", ",7357", ",7389", ",7422", ",7454", ",7486", ",7517", ",7549")),
  (",7", (",7580", ",7611", ",7642", ",7673", ",7704", ",7734", ",7764", ",7794", ",7823", ",7852")),
  (",8", (",7881", ",7910", ",7939", ",7967", ",7995", ",8023", ",8051", ",8078", ",8106", ",8133")),
  (",9", (",8159", ",8186", ",8212", ",8238", ",8264", ",8289", ",8315", ",8340", ",8365", ",8389")),
  ("1,0", (",8413", ",8438", ",8461", ",8485", ",8508", ",8531", ",8554", ",8577", ",8599", ",8621")),
  ("1,1", (",8643", ",8665", ",8686", ",8708", ",8729", ",8749", ",8770", ",8790", ",8810", ",8830")),
  ("1,2", (",8849", ",8869", ",8888", ",8907", ",8925", ",8944", ",8962", ",8980", ",8997", ",9015")),
  ("1,3", (",9032", ",9049", ",9066", ",9082", ",9099", ",9115", ",9131", ",9147", ",9162", ",9177")),
  ("1,4", (",9192", ",9207", ",9222", ",9236", ",9251", ",9265", ",9279", ",9292", ",9306", ",9319")),
  ("1,5", (",9332", ",9345", ",9357", ",9370", ",9382", ",9394", ",9406", ",9418", ",9429", ",9441")),
  ("1,6", (",9452", ",9463", ",9474", ",9484", ",9495", ",9505", ",9515", ",9525", ",9535", ",9545")),
  ("1,7", (",9554", ",9564", ",9573", ",9582", ",9591", ",9599", ",9608", ",9616", ",9625", ",9633")),
  ("1,8", (",9641", ",9649", ",9656", ",9664", ",9671", ",9678", ",9686", ",9693", ",9699", ",9706")),
  ("1,9", (",9713", ",9719", ",9726", ",9732", ",9738", ",9744", ",9750", ",9756", ",9761", ",9767")),
  ("2,0", (",9772", ",9778", ",9783", ",9788", ",9793", ",9798", ",9803", ",9808", ",9812", ",9817")),
  ("2,1", (",9821", ",9826", ",9830", ",9834", ",9838", ",9842", ",9846", ",9850", ",9854", ",9857")),
  ("2,2", (",9861", ",9864", ",9868", ",9871", ",9875", ",9878", ",9881", ",9884", ",9887", ",9890")),
  ("2,3", (",9893", ",9896", ",9898", ",9901", ",9904", ",9906", ",9909", ",9911", ",9913", ",9916")),
  ("2,4", (",9918", ",9920", ",9922", ",9925", ",9927", ",9929", ",9931", ",9932", ",9934", ",9936")),
  ("2,5", (",9938", ",9940", ",9941", ",9943", ",9945", ",9946", ",9948", ",9949", ",9951", ",9952")),
  ("2,6", (",9953", ",9955", ",9956", ",9957", ",9959", ",9960", ",9961", ",9962", ",9963", ",9964")),
  ("2,7", (",9965", ",9966", ",9967", ",9968", ",9969", ",9970", ",9971", ",9972", ",9973", ",9974")),
  ("2,8", (",9974", ",9975", ",9976", ",9977", ",9977", ",9978", ",9979", ",9979", ",9980", ",9981")),
  ("2,9", (",9981", ",9982", ",9982", ",9983", ",9984", ",9984", ",9985", ",9985", ",9986", ",9986")),
  ("3,0", (",9987", ",9987", ",9987", ",9988", ",9988", ",9989", ",9989", ",9989", ",9990", ",9990")),
  ("3,1", (",9990", ",9991", ",9991", ",9991", ",9992", ",9992", ",9992", ",9992", ",9993", ",9993")),
  ("3,2", (",9993", ",9993", ",9994", ",9994", ",9994", ",9994", ",9994", ",9995", ",9995", ",9995")),
  ("3,3", (",9995", ",9995", ",9995", ",9996", ",9996", ",9996", ",9996", ",9996", ",9996", ",9997")),
  ("3,4", (",9997", ",9997", ",9997", ",9997", ",9997", ",9997", ",9997", ",9997", ",9997", ",9998")),
)

#align(center)[
  #set text(size: 7.8pt)
  #table(
    columns: 11,
    align: (right, ..(center,) * 10),
    inset: (x: 5pt, y: 2.8pt),
    stroke: (x, y) => (
      top: if y == 0 { 0.8pt + _ana } else if y == 1 or calc.rem(y - 1, 5) == 0 { 0.5pt + _ana.lighten(45%) } else { none },
      bottom: if y == 35 { 0.8pt + _ana } else { none },
      right: if x == 0 { 0.6pt + _ana } else { none },
    ),
    fill: (_, y) => if y == 0 { _acik } else { none },
    table.header(
      [_Z_], [*,00*], [*,01*], [*,02*], [*,03*], [*,04*], [*,05*], [*,06*], [*,07*], [*,08*], [*,09*]
    ),
    ..z_satirlar.map(((z, degerler)) => (
      [*#z*], ..degerler
    )).flatten()
  )
]

#pagebreak()
= İstatistikte Temel Kavramlar

// Kaynak s.100.
İlgili değişken bakımından verilerin toplanması, özetlenmesi, analiz edilebilir hale getirilmesi, analiz edilmesi ve yorumlanmasını konu alan bilim dalına *istatistik* denir. İstatistikte ölçme kavramı büyük önem taşır. Ölçme sonucunda elde edilen değere *veri*, *data* ya da *değişken değeri* denir. Veri; $"kg"$, $"cm"$, $"m"^3$ gibi birimli olabileceği gibi birimsiz de olabilir.

#tanim("Temel birim (gözlem birimi, deneysel birim)")[Hakkında ölçüm yapılarak bilgi edinilmek istenen kişi, kurum gibi canlı-cansız tüm nesnelere temel birim denir.]

#tanim("Yığın (popülasyon, kitle, evren)")[Araştırma doğrultusunda belli özellikteki temel birimlerin oluşturduğu topluluğa yığın denir. Yığın çapı $N$ ile gösterilir ve yığındaki temel birim sayısını ifade eder.]

#tanim("Parametre")[Yığındaki tüm birimlerden ($N$ tane) bilgi toplanmışsa, yani tam sayım yapılmışsa elde edilen veriden hesaplanan değere parametre denir. Yığının değişmediği varsayımı altında parametreler sabittir ve değişmezler.]

#tanim("Örnek (terim olarak)")[Yığındaki birimlerin her birine her zaman ulaşmak mümkün olmayabilir. Bu durumda yığın parametrelerini tahmin etmek için belli yöntemlerle $N$ tane temel birim içerisinden yığını temsil eden $n$ tane temel birimin seçilmesiyle bu $n$ tane temel birimin oluşturduğu topluluk bir örnektir. Özellikle hareketli ya da sonsuz yığınlarla çalışılıyorsa bu yığınlara ilişkin tahminler yapabilmek için örnek seçmek zorunludur.]

// Kaynak s.101.
#tanim("İstatistik")[Yığın parametrelerini tahmin etmek için seçilen $n$ çaplı örnekten hesaplanan değerlere istatistik denir. İstatistikler bilinmeyen yığın parametrelerinin tahminidir. İstatistikler değişkendir; seçilen örneğe göre farklılık gösterir.]

#sekil(id: "H13-S3", baslik: [Yığın–parametre ve örnek–istatistik ilişkisi], genislik: 92%)[
  #tuval({
    import cetz.draw: *
    set-style(stroke: 0.8pt + _ana)
    let kutu(x, y, w, h, metin) = {
      rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 3pt, fill: _acik, stroke: 0.7pt + _ana)
      content((x, y), text(size: 8.8pt, metin))
    }
    kutu(0.8, 1.4, 1.5, 0.7, [*Yığın*])
    kutu(3.6, 1.4, 2.7, 0.7, [$N$ tane temel birim])
    kutu(6.7, 1.4, 2.1, 0.7, [“tam sayım”])
    kutu(9.8, 1.4, 2.3, 0.9, [*Parametre* \ (sabit)])

    kutu(0.8, 0, 1.5, 0.7, [*Örnek*])
    kutu(3.6, 0, 2.7, 0.7, [$n$ tane temel birim])
    kutu(9.8, 0, 2.3, 0.9, [*İstatistik* \ (değişir)])

    line((1.55, 1.4), (2.25, 1.4), mark: (end: ">"))
    line((4.95, 1.4), (5.65, 1.4), mark: (end: ">"))
    line((7.75, 1.4), (8.65, 1.4), mark: (end: ">"))

    line((0.8, 1.05), (0.8, 0.35), mark: (end: ">"))
    line((1.55, 0), (2.25, 0), mark: (end: ">"))
    line((4.95, 0), (8.65, 0), mark: (end: ">"))

    line((9.8, 0.45), (9.8, 0.95), mark: (end: ">"), stroke: 0.9pt + _vurgu)
    content((9.15, 0.7), text(size: 8pt, fill: _vurgu, [_tahmini_]))
  })
]

#tanim("Değişken")[Temel birimlerin farklı değerler aldıkları nitelik ya da niceliklerine değişken denir. Değişkenler ikiye ayrılır: *nitel* ve *nicel*.]

#sekil(id: "H13-S4", baslik: [Değişken türlerinin sınıflandırılması], genislik: 96%)[
  #tuval({
    import cetz.draw: *
    set-style(stroke: 0.8pt + _ana)
    let dugum(x, y, w, h, metin) = {
      rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 3pt, fill: _acik, stroke: 0.7pt + _ana)
      content((x, y), text(size: 9pt, metin))
    }
    dugum(6.0, 4.0, 2.2, 0.65, [*Değişken*])
    dugum(2.4, 2.7, 1.8, 0.6, [*Nitel*])
    dugum(9.2, 2.7, 1.8, 0.6, [*Nicel*])
    dugum(6.8, 1.3, 2.6, 0.6, [*Kesikli nicel*])
    dugum(11.4, 1.3, 2.6, 0.6, [*Sürekli nicel*])

    line((5.3, 3.67), (2.4, 3.0), mark: (end: ">"))
    line((6.7, 3.67), (9.2, 3.0), mark: (end: ">"))
    line((8.6, 2.4), (6.8, 1.6), mark: (end: ">"))
    line((9.8, 2.4), (11.4, 1.6), mark: (end: ">"))

    content((3.45, 2.7), anchor: "west", text(size: 7.6pt, fill: _vurgu)[
      üzerinde aritmetik işlem yapılmaz \
      ölçme birimi yok
    ])
    content((2.4, 1.15), anchor: "north", text(size: 8.2pt)[
      - Cinsiyet
      - Renk
      - Öğrenim durumu
      - Gelir düzeyi
      - Yaş durumu (direkt sayı değil)
    ])
    content((6.8, 0.85), anchor: "north", text(size: 8.2pt)[
      - Parada yazı gelme sayısı
      - Evdeki oda sayısı
      - Kardeş sayısı
      - Kaza yapan araba sayısı
    ])
    content((11.4, 0.85), anchor: "north", text(size: 8.2pt)[
      - Boy, kilo
      - Süre
      - Doğal gaz tüketimi
    ])
  })
]

// Kaynak s.102.
#block(breakable: false)[
  Değişkenler $4$ düzeyde ölçülür:

  #sekil(id: "H13-S5", baslik: [Ölçme düzeyleri], genislik: 100%)[
    #tuval({
      import cetz.draw: *
      set-style(stroke: 0.8pt + _ana)
      let dugum(x, y, w, h, metin) = {
        rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 3pt, fill: _acik, stroke: 0.7pt + _ana)
        content((x, y), text(size: 8.8pt, metin))
      }
      dugum(7.0, 4.0, 3.2, 0.65, [*Ölçme Düzeyleri*])
      dugum(3.4, 2.7, 1.8, 0.6, [*Nitel*])
      dugum(10.6, 2.7, 1.8, 0.6, [*Nicel*])

      dugum(1.6, 1.3, 2.4, 0.6, [*Sınıflama*])
      dugum(5.2, 1.3, 2.4, 0.6, [*Sıralama*])
      dugum(8.8, 1.3, 2.4, 0.6, [*Oranlama*])
      dugum(12.4, 1.3, 2.6, 0.6, [*Eşit aralıklı*])

      line((6.1, 3.67), (3.4, 3.0), mark: (end: ">"))
      line((7.9, 3.67), (10.6, 3.0), mark: (end: ">"))
      line((2.8, 2.4), (1.6, 1.6), mark: (end: ">"))
      line((4.0, 2.4), (5.2, 1.6), mark: (end: ">"))
      line((10.0, 2.4), (8.8, 1.6), mark: (end: ">"))
      line((11.2, 2.4), (12.4, 1.6), mark: (end: ">"))

      content((1.6, 0.85), anchor: "north", box(width: 2.9cm, text(size: 7.9pt)[
        - Cinsiyet
        - Meslek grubu
        - Göz rengi
      ]))
      content((5.2, 0.85), anchor: "north", box(width: 2.9cm, text(size: 7.9pt)[
        - Gelir düzeyi
        - Yaş durumu
        - Öğrenim durumu
      ]))
      content((8.8, 0.85), anchor: "north", box(width: 3.1cm, text(size: 7.9pt)[
        - Kitap sayısı (kesikli nicel)
        - Yaş (sürekli nicel)
        - Doğal gaz tüketimi \ (sürekli nicel)
      ]))
      content((12.4, 0.85), anchor: "north", box(width: 2.9cm, text(size: 7.9pt)[
        - Her türlü sınav notu
        - Sıcaklık ($degree"C"$)
        - Rakım
      ]))
    })
  ]
]

= Örnekleme Dağılımı

Yığın parametreleri hesaplanamıyorsa yığından örnekler seçerek hesaplanan istatistikler birer tahmindir. Örnekten örneğe değişen istatistikler birer rassal değişkendir. Her istatistiğin bilinen ya da bilinmeyen mutlaka bir örnekleme dağılımı vardır. Yani istatistiğin olasılık dağılımına *örnekleme dağılımı* denir.

Örnek seçim işlemi *yerine koyarak* veya *yerine koymadan* yapılır. Hesaplanabilecek istatistiklerin sayısı (mümkün haller sayısı, $"MHS"$):

- Yerine koyarak yapıldığında: $"MHS" = N^n$
- Yerine koymadan yapıldığında: $"MHS" = binom(N, n)$

== Günlük Satış Miktarı Örneği

#ornek[
  Bir firmanın günlük satış miktarı $8, 10, 20$ ve $22$'dir. Satış miktarı değişkeni oranlama ölçme düzeyinde ölçülmüş kesikli niceldir.

  *a)* Yığın ortalamasını ve yığın varyansını bulunuz.

  Temel birim: gün, $N = 4$.

  $ mu = E(X) = 1/N sum_(i = 1)^N X_i = 1/4 (8 + 10 + 20 + 22) = 15 $

  // Kaynak s.103.
  Yığın varyansı:

  $ sigma^2 = 1/N sum_(i = 1)^N (X_i - mu)^2 = 1/4 ((8 - 15)^2 + (10 - 15)^2 + (20 - 15)^2 + (22 - 15)^2) = 148/4 $

  $ S^2 = 1/(N - 1) sum_(i = 1)^N (X_i - mu)^2 = 148/3 $
]

#bilgi[
  Yerine koyarak örneklemede $sigma^2$ ile çalışılır; yerine koymadan örneklemede $S^2$ ile çalışılır.
]

*b)* Yerine koymadan örnekleme ile $2$ çaplı örnek seçip yığın ortalamasını ve varyansını tahmin ediniz.

$ binom(4, 2) = 6 " farklı örnek" $

$n = 2$ çaplı örnek $(20, 22)$ olsun (her örnek bir tahmin olacaktır).

$ overline(X) = 1/n sum_(i = 1)^n X_i = 1/2 (20 + 22) = 21 quad arrow.r "örnek ortalaması istatistiği" $

$ s^2 = 1/(n - 1) sum_(i = 1)^n (X_i - overline(X))^2 = 1/(2 - 1) ((20 - 21)^2 + (22 - 21)^2) = 2 quad arrow.r "örnek varyansı istatistiği" $

// Kaynak s.104.
*c)* Yerine koymadan örnekleme için örnek ortalaması ve varyansı istatistiklerinin örnekleme dağılımını (olasılık dağılımını) oluşturunuz.

#align(center, grid(
  columns: 2,
  column-gutter: 2.5em,
  align: top,
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 4pt),
    [_MHS_], [$overline(X)$],
    [$8, 10$], [$9$],
    [$8, 20$], [$14$],
    [$8, 22$], [$15$],
    [$10, 20$], [$15$],
    [$10, 22$], [$16$],
    [$20, 22$], [$21$],
  ),
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 4pt),
    [$overline(X)$], [$P(overline(X))$],
    [$9$], [$1/6$],
    [$14$], [$1/6$],
    [$15$], [$2/6$],
    [$16$], [$1/6$],
    [$21$], [$1/6$],
  ),
))

Sağdaki tablo $overline(X)$'in örnekleme dağılımıdır. Buradan:

$ P(overline(X) <= 14) = 2/6, quad P(overline(X) = 9","5) = 0, quad P(overline(X) >= 9","5) = 5/6 $

$ E(overline(X)) = sum overline(X) dot P(overline(X)) = 9 dot 1/6 + 14 dot 1/6 + dots = 15 $

$ E(overline(X)) = mu $

Eşit olduğunda bu tahmin ediciye *yansız* deriz.

Örnek varyansı $s^2 = 1/(n - 1) sum (X_i - overline(X))^2$ için:

$ 1/(2 - 1) ((8 - 9)^2 + (10 - 9)^2) = 2, quad 1/(2 - 1) ((8 - 14)^2 + (20 - 14)^2) = 72, dots $

$s^2$'nin örnekleme dağılımı:

#align(center, table(
  columns: 2,
  align: (center, center),
  stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
  inset: (x: 14pt, y: 4pt),
  [$s^2$], [$P(s^2)$],
  [$2$], [$2/6$],
  [$50$], [$1/6$],
  [$72$], [$2/6$],
  [$98$], [$1/6$],
))

// Kaynak s.105.
$ E(s^2) = sum s^2 dot P(s^2) = 2 dot 2/6 + 50 dot 1/6 + 72 dot 2/6 + 98 dot 1/6 = 148/3 = S^2 $

#bilgi[
  - Yerine koymadan örnekleme için: $E(overline(X)) = mu$, $E(s^2) = S^2$.
  - Yerine koyarak örnekleme için: $E(overline(X)) = mu$, $E(s^2) = sigma^2$.
]

== Medyan İstatistiği Örneği

#ornek[
  Yığın birimleri $3, 15, 12, 8$ olsun. $n = 3$ çaplı örnek seçerek medyan istatistiğinin örnekleme dağılımını oluşturup bu istatistiğin $12$'ye eşit olma olasılığını bulunuz.
]

#bilgi[
  Veri seti sıralandığında veriyi tam ortadan bölen değer *medyandır*.
]

Yığın ($N = 4$): $3, 8, 12, 15$.

$ Q_2 = 10 quad arrow.r "yığın medyanı (parametre)" $

$n = 3$ için $"MHS" = binom(4, 3) = 4$:

#align(center, grid(
  columns: 2,
  column-gutter: 2.5em,
  align: top,
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 4pt),
    [_MH_], [$hat(Q)_2$],
    [$3, 8, 12$], [$8$],
    [$3, 8, 15$], [$8$],
    [$3, 12, 15$], [$12$],
    [$8, 12, 15$], [$12$],
  ),
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 4pt),
    [$hat(Q)_2$], [$P(hat(Q)_2)$],
    [$8$], [$2/4$],
    [$12$], [$2/4$],
  ),
))

Sağdaki tablo $hat(Q)_2$'nin örnekleme olasılık dağılımıdır.

$ P(hat(Q)_2 = 12) = 1/2 $

// Kaynak s.106.
#block(breakable: false)[
  *b)* Medyan istatistiğinin varyansını bulunuz.

  $ E(hat(Q)_2) = 10 = Q_2 quad arrow.r "yansız", quad V(X) = E(X^2) - [E(X)]^2 $
  $ E(hat(Q)_2^2) = 8^2 dot 1/2 + 12^2 dot 1/2 = 104, quad V(hat(Q)_2) = 104 - 100 = 4 $
]

#block(breakable: false)[
  *c)* $n = 2$ için aşağıdaki biçimde tanımlı $S$ istatistiğinin ortalamasını yani beklenen değerini bulunuz.

  $ S = cases(8"," & X_1 + X_2 < 15, 10"," & X_1 + X_2 >= 15) $

  $n = 2$, yığın: $3, 8, 12, 15$.
]

#align(center, grid(
  columns: 2,
  column-gutter: 2.5em,
  align: top,
  table(
    columns: 3,
    align: (center, center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 3pt),
    [_MH_], [$X_1 + X_2$], [$S$],
    [$3, 8$], [$11$], [$8$],
    [$3, 12$], [$15$], [$10$],
    [$3, 15$], [$18$], [$10$],
    [$8, 12$], [$20$], [$10$],
    [$8, 15$], [$23$], [$10$],
    [$12, 15$], [$27$], [$10$],
  ),
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 3pt),
    [$S$], [$P(S)$],
    [$8$], [$1/6$],
    [$10$], [$5/6$],
  ),
))

$ E(S) = 8 dot 1/6 + 10 dot 5/6 = 58/6 $

== Örnek Ortalamasının Varyansı Örneği

// Kaynak s.107.
#ornek[
  Yığın $1, 2, 3$ olmak üzere $n = 2$ için yerine koymadan ve yerine koyarak örnek ortalaması istatistiğinin varyansını ($V(overline(X))$) bulunuz.
]

*Yerine koyarak:* $"MHS" = N^n = 3^2 = 9$

#align(center, grid(
  columns: 2,
  column-gutter: 2.5em,
  align: top,
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 2.5pt),
    [_MH_], [$overline(X)$],
    [$1, 1$], [$1$],
    [$1, 2$], [$1","5$],
    [$1, 3$], [$2$],
    [$2, 1$], [$1","5$],
    [$2, 2$], [$2$],
    [$2, 3$], [$2","5$],
    [$3, 1$], [$2$],
    [$3, 2$], [$2","5$],
    [$3, 3$], [$3$],
  ),
  table(
    columns: 2,
    align: (center, center),
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
    inset: (x: 10pt, y: 3.8pt),
    [$overline(X)$], [$P(overline(X))$],
    [$1$], [$1/9$],
    [$1","5$], [$2/9$],
    [$2$], [$3/9$],
    [$2","5$], [$2/9$],
    [$3$], [$1/9$],
  ),
))

Sağdaki tablo $overline(X)$'in örnekleme dağılımıdır.

$ V(overline(X)) = E(overline(X)^2) - [E(overline(X))]^2, quad E(overline(X)) = mu = 2 $
$ E(overline(X)^2) = 1^2 dot 1/9 + (1","5)^2 dot 2/9 + dots = A, quad V(overline(X)) = A - 2^2 = 1/3 = sigma^2/n $

// Kaynak s.108.
#bilgi[
  *Yerine koyarak örnekleme için:*

  $ "MHS" = N^n, quad E(overline(X)) = mu, quad E(s^2) = sigma^2, quad V(overline(X)) = sigma^2/n $

  *Yerine koymadan örnekleme için (ödev):*

  $ "MHS" = binom(N, n), quad E(overline(X)) = mu, quad E(s^2) = S^2, quad V(overline(X)) = (N - n)/N dot S^2/n $
]
]

#show: ders.with(hafta: 13)
#icerik
