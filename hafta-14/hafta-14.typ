// Kaynak: Olasılık ve İstatistik (2).pdf, s. 108 (Merkezi Limit Teoremi'nden itibaren) – s. 118.
// Kaynak düzeltmeleri ve eksik çözüm yollarının tamamlanması için kullanıcı onayı: 21 Aralık 2026.
// s.108: 2. maddedeki özet gösterimde X̄ ~ N(μ, σ²/n).
// s.110: örnek varyansı gösterimi s².
// s.118: günlük harcama örneğinde P = 0,0336; s.115, s.116, s.117–118 ve s.118 örneklerinin 2. ve 3. yolları tamamlandı.
#import "/_sablon/sablon.typ": *

#let _ana = rgb("#213B5E")
#let _vurgu = rgb("#386F9B")
#let _dolgu = rgb("#386F9B").transparentize(70%)
#let _acik = rgb("#386F9B").transparentize(90%)
#let _kesik = (dash: "dashed", thickness: 0.6pt)
#let _nf(x) = calc.exp(-x * x / 2)

// Standart / genel normal eğri.
// bolgeler: ((a, b), ...) biçiminde boyanacak aralıklar.
// isaret: ((x, etiket), ...) biçiminde düşey çizgi ve eksen altı etiketleri.
// ic_etiket: ((x, y, metin), ...) biçiminde eğri içi/üstü notlar.
#let ncan(bolgeler, isaret, ic_etiket: (), etiket: none, sx: 0.60, h: 1.45) = tuval({
  import cetz.draw: *
  let p(x) = (x * sx, h * _nf(x))
  let n = 40
  for (a, b) in bolgeler {
    let a2 = calc.max(a, -3.4)
    let b2 = calc.min(b, 3.4)
    if b2 > a2 {
      line(
        (a2 * sx, 0),
        ..range(0, n + 1).map(k => p(a2 + (b2 - a2) * k / n)),
        (b2 * sx, 0),
        close: true,
        fill: _dolgu,
        stroke: none,
      )
    }
  }
  line((-3.5 * sx, 0), (3.5 * sx, 0))
  catmull(..range(0, 69).map(k => p(-3.4 + k / 10)))
  for (i, (x, t)) in isaret.enumerate() {
    line((x * sx, 0), (x * sx, h * _nf(x)), stroke: _kesik)
    let yakin = i > 0 and calc.abs(x - isaret.at(i - 1).at(0)) < 0.85
    content((x * sx, if yakin { -0.58 } else { -0.28 }), text(size: 8.2pt, t))
  }
  for (x, y, t) in ic_etiket {
    content((x * sx, y), box(fill: white.transparentize(12%), inset: (x: 2pt, y: 1pt), radius: 2pt, text(size: 7.5pt, t)))
  }
  if etiket != none { content((0.75 * sx, h + 0.08), text(size: 8.5pt, etiket), anchor: "west") }
})

#let icerik = [
= Merkezi Limit Teoremi

// Kaynak s.108.
Ortalaması $mu$, varyansı $sigma^2$ olan bir yığında $n$ çaplı örnekler seçerek örnek ortalaması istatistiğinin örnekleme dağılımını oluşturduğumuzu varsayalım.

+ İlgili değişkene göre yığın normal dağılıma sahipse ($X tilde.op N(mu, sigma^2)$), bu durumda yığından seçilecek örnek çapı ($n$) ne olursa olsun örnek ortalaması istatistiğinin dağılımı normal dağılımdır; parametreleri ise (yerine koyarak örneklemede)
  $ E(overline(X)) = mu, quad V(overline(X)) = sigma^2/n $
  olur.

+ İlgili değişken bakımından ($X$) yığının dağılımı bilinmiyorsa fakat ortalamasının $mu$, varyansının $sigma^2$ olduğu biliniyorsa — yani $X tilde.op (mu, sigma^2)$ (dağılım bilinmiyor) — bu yığından seçilecek örnek çapı arttıkça örnek ortalaması istatistiğinin dağılımının normal dağılıma yakınsadığı varsayılır; parametreleri ise ortalama $mu$, varyans $sigma^2/n$'dir:
  $ overline(X) tilde.op N(mu, sigma^2/n) quad arrow.r quad E(overline(X)) = mu, quad V(overline(X)) = sigma^2/n $
  $n >= 30$ olduğunda bu yakınsama varsayılır.

== Fabrika Ürün Ağırlıkları Örneği

// Kaynak s.109.
#ornek[
  Bir fabrikada üretilen $2000$ ürünün ağırlıklarının ortalamasının $100" kg"$ ve varyansının ise $400" kg"^2$ olduğu bilinmektedir. Bu yığından seçilen $40$ çaplı örnek için:

  *a)* Yerine koyarak,
  *b)* Yerine koymadan örnekleme için örnek ortalaması istatistiğinin dağılımını ve parametrelerini belirleyiniz.
  *c)* Yerine koyarak örnekleme için örnek ortalaması istatistiğinin $120$'den büyük olma olasılığını hesaplayınız.
]

*a)*
- $X$: ürünlerin ağırlıkları
- Temel birim: ürünler, yığın çapı $N = 2000$
- Değişken türü: sürekli nicel, ölçme birimi: $"kg"$, ölçme düzeyi: oranlama ölçme düzeyi

$ X tilde.op (100, 400) quad arrow.r quad E(X) = mu = 100, quad V(X) = sigma^2 = 400 $
$ n = 40, quad "MHS" = N^n = 2000^(40) $

$n >= 30$ olduğu için:
$ overline(X) tilde.op N(mu, sigma^2/n) arrow.r overline(X) tilde.op N(100, 10) $
$ E(overline(X)) = 100, quad V(overline(X)) = 10 $

// Kaynak s.109–110.
#block(breakable: false)[
  *b)*
  $ "MHS" = binom(2000, 40), quad n >= 30 arrow.r overline(X) tilde.op N(mu, (N - n)/N dot S^2/n) $

  $sigma^2 = 1/N sum_(i=1)^N (X_i - mu)^2$ ve $S^2 = 1/(N - 1) sum_(i=1)^N (X_i - mu)^2$ olduğundan $N sigma^2 = (N - 1) S^2$, dolayısıyla $S^2/N = sigma^2/(N - 1)$ olur. Buradan:

  $ overline(X) tilde.op N(100, (2000 - 40)/(2000 - 1) dot 400/40) $
]

// Kaynak s.110.
#block(breakable: false)[
  *c)* Yerine koyarak örnekleme için $overline(X) tilde.op N(100, 10)$ olmak üzere $P(overline(X) > 120)$ aranır.

  #sekil(id: "H14-S1", baslik: [$overline(X) > 120$ alanının $Z > 6","32$ standart normal alanına dönüşümü], genislik: 90%)[
    #grid(columns: 3, column-gutter: 0.8em, align: horizon,
      ncan(((1.7, 3.5),), ((0, $100$), (1.7, $120$)), etiket: $overline(X) tilde.op N(100, 10)$),
      $arrow.r$,
      ncan(((1.7, 3.5),), ((0, $0$), (1.7, $6","32$)), etiket: $Z tilde.op N(0, 1)$),
    )
  ]

  $ Z = (overline(X) - E(overline(X)))/sqrt(V(overline(X))) = (120 - 100)/sqrt(10) = 20/sqrt(10) approx 6","32 $
  $ P(overline(X) > 120) = P(Z > 6","32) = 1 - P(Z < 6","32) = 1 - 0","9998 = 0","0002 $
]

= Hipotez Testleri

// Kaynak s.110–111.
İstatistiksel hipotez, yığın ve yığın parametrelerine ilişkin ortaya atılan iddialardır. Hipotezlerin doğru ya da yanlış olduğunun test edilmesi istatistikler yardımıyla yapılır. Örneğin yığın ortalaması $mu$'ye ilişkin bir iddia atıldığında bu iddiayı test etmek için örnek ortalaması istatistiği ($overline(X)$) kullanılır ya da yığın varyansına ($sigma^2, S^2$) ilişkin bir iddia ortaya atıldığında bu iddiayı test etmek için örnek varyansı ($s^2$) istatistiği kullanılır.

#align(center, table(
  columns: 2,
  align: (center, center),
  stroke: (x, y) => (bottom: if y == 0 { 0.7pt + _ana } else { none }),
  inset: (x: 18pt, y: 4pt),
  [*Parametre*], [*İstatistik*],
  [$mu$], [$overline(X)$],
  [$sigma^2, S^2$], [$s^2$],
))

#tanim("Yokluk (boş / null) hipotezi")[Testin sonucunda reddetmeyi umarak formüle ettiğimiz hipoteze yokluk hipotezi, boş hipotez ya da null hipotez denir. $H_0$ ile gösterilir.]

#tanim("Alternatif (karşıt) hipotez")[Ortaya atılan ve asıl iddiayı temsil eden hipoteze alternatif ya da karşıt hipotez denir. $H_1$ ile gösterilir.]

#bilgi[
  *Hipotez testleri her zaman $H_0$'ın doğruluğu altında yapılır.*
]

#ornek[
  Bir doktor, uyguladığı tedavi biçiminin hastaları ortalama $20$ günden daha kısa sürede iyileştirdiğini iddia etmektedir.

  $ H_0: mu = 20 quad arrow.r "yokluk hipotezi" $
  $ H_1: mu < 20 quad arrow.r "asıl iddia" $
]

// Kaynak s.111.
Hipotezlerin yığın parametrelerine ilişkin iddialar olduğunu söyledik. Bir hipotezin test edilmesi sonucunda aşağıdaki durumlarla karşılaşılır:

#align(center, table(
  columns: 4,
  align: (center + horizon, center + horizon, center + horizon, center + horizon),
  inset: (x: 8pt, y: 6pt),
  stroke: 0.5pt + _ana,
  fill: (x, y) => if y < 2 or x < 2 { _acik } else { none },
  table.cell(colspan: 2, rowspan: 2)[],
  table.cell(colspan: 2)[*$H_0$ gerçekte*],
  [*Doğru*], [*Yanlış*],
  table.cell(rowspan: 2)[*Test sonucu*],
  [*Red*],
  [I. tip hata ($alpha$) \ (testin anlamlılığı) \ (yanlış karar)],
  [Doğru karar \ ($1 - beta$) \ testin gücü],
  [*Kabul*],
  [Doğru karar \ ($1 - alpha$) \ testin güvenilirliği],
  [Yanlış karar \ ($beta$) \ II. tip hata],
))

== Tek Yanlı ve Çift Yanlı Hipotezler

// Kaynak s.111–112.
İki tür hipotez vardır: *tek yanlı hipotezler* ve *çift yanlı hipotezler*.

#tanim("Tek yanlı hipotez")[$alpha$'lık red bölgesinin testin sağında ya da solunda oluştuğu hipotezlere tek yanlı hipotez denir.]

#sekil(id: "H14-S2", baslik: [Sol yanlı ($H_1: mu < mu_0$) ve sağ yanlı ($H_1: mu > mu_0$) hipotez testlerinde kabul ve red bölgeleri], genislik: 96%)[
  #grid(columns: 2, column-gutter: 1.4em, align: center,
    stack(spacing: 0.4em,
      [$H_0: mu = mu_0, quad H_1: mu < mu_0$],
      ncan(
        ((-3.5, -1.55),),
        ((0, $mu_0$), (-1.55, none)),
        ic_etiket: ((0, 0.55, [kabul \ $1 - alpha$]), (-2.85, 0.65, [red ($alpha$) \ I. tip hata])),
      ),
    ),
    stack(spacing: 0.4em,
      [$H_0: mu = mu_0, quad H_1: mu > mu_0$],
      ncan(
        ((1.55, 3.5),),
        ((0, $mu_0$), (1.55, none)),
        ic_etiket: ((0, 0.55, [kabul \ $1 - alpha$]), (2.75, 0.65, [red \ ($alpha$)])),
      ),
    ),
  )
]

*Karar kuralı (tek yanlı):*
+ $Z$ değeri kullanarak
+ $overline(X)$'in dağılımı
+ $P$ değeri $arrow.r P_"değeri" < alpha$ ise $H_0$ reddedilir.

// Kaynak s.112.
#block(breakable: false)[
  #tanim("Çift yanlı hipotez")[$alpha$'lık red bölgesinin testin iki kuyruğuna $alpha/2$ olarak bölündüğü hipotezlerdir ($H_0: mu = mu_0$, $H_1: mu != mu_0$).]

  #sekil(id: "H14-S3", baslik: [Çift yanlı hipotez testinde kabul ve red bölgeleri], genislik: 62%)[
    #ncan(
      ((-3.5, -1.75), (1.75, 3.5)),
      ((0, $mu_0$), (-1.75, none), (1.75, none)),
      ic_etiket: (
        (0, 0.52, [kabul \ $1 - alpha$]),
        (-2.8, 0.62, [red \ $alpha/2$]),
        (2.8, 0.62, [red \ $alpha/2$]),
      ),
    )
  ]

  *Karar kuralı (çift yanlı):*
  + $Z$ değeri kullanarak
  + $overline(X)$'in dağılımı
  + $P$ değeri $arrow.r P_"değeri" < alpha/2$ ise $H_0$ reddedilir.
]

== Yığın Varyansı Biliniyorken Yığın Ortalamasına İlişkin Hipotez Testi

// Kaynak s.112–114.
İster tek ister çift yanlı hipotez testi olsun, ilk adım $H_0$'ın doğruluğu altında örnek ortalaması istatistiğinin dağılımını oluşturmaktır.

#ornek(no: 1)[
  Bir ilacın ortalama etki süresinin $60" dk"$'dan fazla olduğu ileri sürülmektedir. Rastgele seçilen hastalardan altısına ilaç verilmiş ve etki süreleri aşağıdaki gibi kaydedilmiştir:

  $ 72, quad 58, quad 60, quad 57, quad 74, quad 69 $

  Etki süresi değişkeninin dağılımının normal dağılım ve varyansının $54$ olduğu bilinmektedir. $alpha = 0","05$ anlamlılık düzeyinde ortaya atılan iddiayı test ediniz.
]

- Temel birim: hasta
- Değişken ($X$): ilacın etki süresi, oranlama düzeyi, sürekli nicel, ölçme birimi: dakika
- $X tilde.op N(mu, 54)$, $n = 6$ hasta

$ H_0: mu = 60, quad H_1: mu > 60 $

$H_0$'ın doğruluğu altında:
$ overline(X) tilde.op N(mu, sigma^2/n) arrow.r overline(X) tilde.op N(60, 54/6) arrow.r overline(X) tilde.op N(60, 9) $
$ E(overline(X)) = 60, quad V(overline(X)) = 9 $

#block(breakable: false)[
  *1. yol ($Z$ değeri):*

  $ overline(X)_"hesaplanan" = (72 + 58 + 60 + 57 + 74 + 69)/6 = 65 $
  $ Z_h = (overline(X)_h - E(overline(X)))/sqrt(V(overline(X))) = (65 - 60)/sqrt(9) = 5/3 approx 1","67 $

  #sekil(id: "H14-S4", baslik: [Örnek 1 için $overline(X)$ ve $Z$ dağılımlarında $alpha = 0","05$ sağ kuyruk red bölgesi], genislik: 92%)[
    #grid(columns: 2, column-gutter: 1.2em, align: center,
      ncan(
        ((1.64, 3.5),),
        ((0, $60$), (1.64, none)),
        ic_etiket: ((0, 0.55, [$1 - alpha$ \ $0","95$]), (2.85, 0.65, [$alpha = 0","05$ \ red])),
        etiket: $overline(X) tilde.op N(60, 9)$,
      ),
      ncan(
        ((1.64, 3.5),),
        ((0, $0$), (1.64, $Z_t = 1","64$)),
        ic_etiket: ((0, 0.55, [$1 - alpha$ \ $0","95$]), (2.85, 0.65, [$alpha = 0","05$ \ red])),
        etiket: $Z tilde.op N(0, 1)$,
      ),
    )
  ]

  $Z_h = 1","67 > Z_t = 1","64$ olduğundan $Z_h$ red bölgesine düşer; *$H_0$ reddedilir.*
]

// Kaynak s.114.
#block(breakable: false)[
  *2. yol ($overline(X)$'in dağılımı):*

  #sekil(id: "H14-S5", baslik: [$overline(X) tilde.op N(60, 9)$ dağılımında kritik değer $overline(X)_k = 64","92$], genislik: 55%)[
    #ncan(
      ((1.64, 3.5),),
      ((0, $60$), (1.64, $overline(X)_k$)),
      ic_etiket: ((0, 0.55, [$0","95$ \ kabul]), (2.85, 0.65, [$alpha = 0","05$ \ red])),
      etiket: $overline(X) tilde.op N(60, 9)$,
    )
  ]

  $ P(overline(X) > overline(X)_k) = P(Z > 1","64) $
  $ (overline(X)_k - E(overline(X)))/sqrt(V(overline(X))) = Z_k arrow.r (overline(X)_k - 60)/sqrt(9) = 1","64 arrow.r overline(X)_k = 64","92 $

  $overline(X)_h = 65 > overline(X)_k = 64","92$ olduğundan *$H_0$ reddedilir.*
]

*3. yol ($P$ değeri):*

#tanim([$P$ değeri])[İlgili istatistiğin uç değerler alma olasılığıdır. Tek yanlı testte $P_"değeri" < alpha$ ise $H_0$ reddedilir.]

$ P_"değeri" = P(overline(X) > 65) $
$ Z = (overline(X)_h - E(overline(X)))/sqrt(V(overline(X))) = (65 - 60)/3 approx 1","67 $
$ P = P(Z > 1","67) = 1 - P(Z < 1","67) = 1 - 0","9525 = 0","0475 $

$P_"değeri" = 0","0475 < alpha = 0","05$ olduğundan *$H_0$ reddedilir.*

// Kaynak s.114–115.
#ornek(no: 2)[
  Öğrencilerin istatistik dersine ilişkin not ortalaması bilinmiyor; fakat standart sapmasının $30$ olduğu bilinmektedir. Bu öğrencilerden $30$ tanesi seçilmiş ve not ortalaması $68$ olarak hesaplanmıştır. Hoca standart sapmaya bakarak not ortalamasının $55$'in üstünde olduğunu iddia etmektedir. $alpha = 0","01$ anlamlılık düzeyinde iddiayı test ediniz.
]

- $X$: notlar (eşit aralıklı, sürekli nicel)
- $X tilde.op (mu, 900)$, $n = 30$, $overline(X)_h = 68$

$ H_0: mu = 55, quad H_1: mu > 55 $

$H_0$'ın doğruluğu altında ($n = 30 >= 30$ olduğundan Merkezi Limit Teoremi ile):
$ overline(X) tilde.op N(55, 900/30) arrow.r overline(X) tilde.op N(55, 30) $

#block(breakable: false)[
  *1. yol ($Z$ değeri):*

  #sekil(id: "H14-S6", baslik: [Örnek 2 için $alpha = 0","01$ sağ kuyruk red bölgesi ($Z_t = 2","33$)], genislik: 55%)[
    #ncan(
      ((2.33, 3.5),),
      ((0, $0$), (2.33, $Z_t = 2","33$)),
      ic_etiket: ((0, 0.55, [$0","99$ \ kabul]), (2.75, 0.50, [$alpha = 0","01$ \ red])),
      etiket: $Z tilde.op N(0, 1)$,
    )
  ]

  $ Z_h = (overline(X)_h - E(overline(X)))/sqrt(V(overline(X))) = (68 - 55)/sqrt(30) = 13/sqrt(30) approx 2","37 $

  $Z_h = 2","37 > Z_t = 2","33$ olduğundan *$H_0$ reddedilir.*
]

#block(breakable: false)[
  *2. yol ($overline(X)$'in dağılımı):*
  $ (overline(X)_k - 55)/sqrt(30) = 2","33 arrow.r overline(X)_k = 55 + 2","33 sqrt(30) approx 67","76 $

  $overline(X)_h = 68 > overline(X)_k = 67","76$ olduğundan *$H_0$ reddedilir.*
]

*3. yol ($P$ değeri):*
$ P_"değeri" = P(overline(X) > 68) = P(Z > 2","37) = 1 - P(Z < 2","37) = 1 - 0","9911 = 0","0089 $

$P_"değeri" = 0","0089 < alpha = 0","01$ olduğundan *$H_0$ reddedilir.*

// Kaynak s.116.
#ornek(no: 3)[
  $40$ yaşından küçük olan şeker hastalarının kandaki ortalama şeker miktarının $130$ birimden küçük olduğu iddia edilmektedir. Bu hastalar içinden $40$ tanesi seçilmiş, bunların kandaki ortalama şeker miktarı $120$ birim bulunmuştur. Daha önceki çalışmalardan yığın standart sapmasının $10$ olduğu bilinmektedir. $alpha = 0","01$ anlamlılık düzeyinde iddiayı test ediniz.
]

- Değişken ($X$): kandaki şeker miktarı (sürekli nicel, oranlama düzeyi)
- $X tilde.op (mu, 100)$ ($sigma^2 = 100$), $n = 40$, $overline(X)_h = 120$

$ H_0: mu = 130, quad H_1: mu < 130 $

$H_0$'ın doğruluğu altında ($n = 40 >= 30$):
$ overline(X) tilde.op N(130, sigma^2/n) arrow.r overline(X) tilde.op N(130, 100/40) arrow.r overline(X) tilde.op N(130, 2","5) $

#block(breakable: false)[
  *1. yol ($Z$ değeri):*

  #sekil(id: "H14-S7", baslik: [Örnek 3 için $alpha = 0","01$ sol kuyruk red bölgesi ($Z_t = -2","33$)], genislik: 55%)[
    #ncan(
      ((-3.5, -2.33),),
      ((0, $0$), (-2.33, $Z_t = -2","33$)),
      ic_etiket: ((0, 0.55, [$0","99$ \ kabul]), (-2.75, 0.50, [$alpha = 0","01$ \ red])),
      etiket: $Z tilde.op N(0, 1)$,
    )
  ]

  $ Z_h = (120 - 130)/sqrt(2","5) approx -6","32 $

  $Z_h = -6","32 < Z_t = -2","33$ olduğundan *$H_0$ reddedilir.*
]

*2. yol ($overline(X)$'in dağılımı):*
$ (overline(X)_k - 130)/sqrt(2","5) = -2","33 arrow.r overline(X)_k = 130 - 2","33 sqrt(2","5) approx 126","32 $

$overline(X)_h = 120 < overline(X)_k = 126","32$ olduğundan *$H_0$ reddedilir.*

*3. yol ($P$ değeri):*
$ P_"değeri" = P(overline(X) < 120) = P(Z < -6","32) = P(Z > 6","32) = 1 - P(Z < 6","32) = 1 - 0","9998 = 0","0002 $

$P_"değeri" = 0","0002 < alpha = 0","01$ olduğundan *$H_0$ reddedilir.*

// Kaynak s.117–118.
#ornek(no: 4)[
  Bir ilacın ortalama etki süresinin $20" dk"$'dan farklı olduğu iddia edilmektedir. Tesadüfi olarak seçilen $5$ hastaya bu ilaç verilmiş ve iyileşme süreleri aşağıdaki gibi not edilmiştir:

  $ 21, quad 24, quad 18, quad 19, quad 25 $

  İlacın etki süresinin dağılımının normal ve varyansının $20$ olduğu bilinmektedir. $alpha = 0","05$ anlamlılık düzeyinde iddiayı test ediniz.
]

- $X tilde.op N(mu, 20)$, $n = 5$
- $H_0: mu = 20, quad H_1: mu != 20$

$H_0$'ın doğruluğu altında:
$ overline(X) tilde.op N(20, 20/5) arrow.r overline(X) tilde.op N(20, 4) $

$ overline(X)_h = (21 + 24 + 18 + 19 + 25)/5 = 107/5 = 21","4 $

#block(breakable: false)[
  *1. yol ($Z$ değeri):*

  $ Z_h = (overline(X)_h - E(overline(X)))/sqrt(V(overline(X))) = (21","4 - 20)/sqrt(4) = 0","7 $

  Çift yanlı testte $alpha/2 = 0","025$ olduğundan tablodan $1 - 0","025 = 0","975$ olasılığına karşılık $Z_(t_1) = 1","96$ ve $Z_(t_2) = -1","96$ bulunur.

  #sekil(id: "H14-S8", baslik: [Örnek 4 için $alpha = 0","05$ çift yanlı test bölgeleri ($Z_t = plus.minus 1","96$)], genislik: 62%)[
    #ncan(
      ((-3.5, -1.96), (1.96, 3.5)),
      ((0, $0$), (-1.96, $Z_(t_2) = -1","96$), (1.96, $Z_(t_1) = 1","96$)),
      ic_etiket: (
        (0, 0.55, [$0","95$ \ kabul]),
        (-3.05, 0.62, [$alpha/2 = 0","025$ \ red]),
        (3.05, 0.62, [$alpha/2 = 0","025$ \ red]),
      ),
      etiket: $Z tilde.op N(0, 1)$,
    )
  ]

  $-1","96 < Z_h = 0","7 < 1","96$ (kabul bölgesinde) olduğundan *$H_0$ reddedilemez.*
]

*2. yol ($overline(X)$'in dağılımı):*
$ (overline(X)_(k_1) - 20)/sqrt(4) = -1","96 arrow.r overline(X)_(k_1) = 16","08, quad (overline(X)_(k_2) - 20)/sqrt(4) = 1","96 arrow.r overline(X)_(k_2) = 23","92 $

$16","08 < overline(X)_h = 21","4 < 23","92$ olduğundan *$H_0$ reddedilemez.*

*3. yol ($P$ değeri):*
$ P_"değeri" = P(overline(X) > 21","4) = P(Z > 0","7) = 1 - P(Z < 0","7) = 1 - 0","7580 = 0","2420 $

Çift yanlı testte $P_"değeri" = 0","2420 > alpha/2 = 0","025$ olduğundan *$H_0$ reddedilemez.*

// Kaynak s.118.
#ornek(no: 5)[
  Öğrencilerin günlük harcamalarının $60$ liradan farklı olduğu öne sürülmektedir. Bu iddiayı test etmek için $9$ öğrenci seçilmiş ve harcamaları aşağıdaki gibi kaydedilmiştir:

  $ 35, quad 60, quad 70, quad 95, quad 30, quad 110, quad 80, quad 95, quad 130 $

  Yığın dağılımının normal ve varyansın $900$ olduğu bilinmektedir. $alpha = 0","01$ alarak iddiayı test ediniz.
]

- $X tilde.op N(mu, 900)$, $n = 9$
- $H_0: mu = 60, quad H_1: mu != 60$

$H_0$'ın doğruluğu altında:
$ overline(X) tilde.op N(60, 900/9) arrow.r overline(X) tilde.op N(60, 100) $

$ overline(X)_h = (35 + 60 + 70 + 95 + 30 + 110 + 80 + 95 + 130)/9 = 705/9 approx 78","33 $

#block(breakable: false)[
  *1. yol ($Z$ değeri):*

  $ Z_h = (overline(X)_h - E(overline(X)))/sqrt(V(overline(X))) = (78","33 - 60)/sqrt(100) = 1","83 $

  Çift yanlı testte $alpha/2 = 0","005$ olduğundan tablodan $1 - 0","005 = 0","995$ olasılığına karşılık kritik değerler $Z_(t_1) = 2","57$ ve $Z_(t_2) = -2","57$ alınır.

  #sekil(id: "H14-S9", baslik: [Örnek 5 için $alpha = 0","01$ çift yanlı test bölgeleri ($Z_t = plus.minus 2","57$)], genislik: 62%)[
    #ncan(
      ((-3.5, -2.57), (2.57, 3.5)),
      ((0, $0$), (-2.57, $Z_(t_2) = -2","57$), (2.57, $Z_(t_1) = 2","57$)),
      ic_etiket: (
        (0, 0.55, [$0","99$ \ kabul]),
        (-3.1, 0.62, [$alpha/2 = 0","005$ \ red]),
        (3.1, 0.62, [$alpha/2 = 0","005$ \ red]),
      ),
      etiket: $Z tilde.op N(0, 1)$,
    )
  ]

  $-2","57 < Z_h = 1","83 < 2","57$ olduğundan *$H_0$ reddedilemez.*
]

*2. yol ($overline(X)$'in dağılımı):*
$ (overline(X)_(k_1) - 60)/sqrt(100) = -2","57 arrow.r overline(X)_(k_1) = 34","3, quad (overline(X)_(k_2) - 60)/sqrt(100) = 2","57 arrow.r overline(X)_(k_2) = 85","7 $

$34","3 < overline(X)_h = 78","33 < 85","7$ olduğundan *$H_0$ reddedilemez.*

*3. yol ($P$ değeri):*
$ P_"değeri" = P(overline(X) > 78","33) = P(Z > 1","83) = 1 - P(Z < 1","83) = 1 - 0","9664 = 0","0336 $

Çift yanlı testte $P_"değeri" = 0","0336 > alpha/2 = 0","005$ olduğundan *$H_0$ reddedilemez.*
]

#show: ders.with(hafta: 14)
#icerik
