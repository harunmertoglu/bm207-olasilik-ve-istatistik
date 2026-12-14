// Kaynak: Olasılık ve İstatistikson123.pdf, s. 86–94 ("11. HAFTA" başlığından itibaren; s.95 boş).
// Kaynak hataları için kullanıcı onayı: 14 Aralık 2026.
// s.86: sürekli tekdüze dağılımda E(X) integral sınırları ve V(X)'te [(a+b)/2]^2.
// s.90: elektronik parça örneğinde ortalama dayanma süresi 5 yıl, α = 1/5.
// s.91: σ > 0; e^(-1) = 0,3679.
// s.92: aynı ortalamalı eğrilerde σ₁² < σ₂²; P(-10 < X < 100) integralinin üst sınırı 100.
// s.93: standart normal o.y.f.'de -∞ < z < ∞.
// s.94: Φ(0,96) = 0,8315; P(Z < -0,87).
#import "/_sablon/sablon.typ": *

#let _dolgu = rgb("#386F9B").transparentize(72%)
#let _kesik = (dash: "dashed", thickness: 0.6pt)
#let _nf(x) = calc.exp(-x * x / 2)

// Standart normal eğri; [a, b] aralığı boyanır, isaretler: ((x, etiket), ...).
#let zcan(a, b, isaret, etiket: none) = tuval({
  import cetz.draw: *
  let sx = 0.62
  let h = 1.5
  let p(x) = (x * sx, h * _nf(x))
  let a2 = calc.max(a, -3.4)
  let b2 = calc.min(b, 3.4)
  let n = 48
  line((a2 * sx, 0), ..range(0, n + 1).map(k => p(a2 + (b2 - a2) * k / n)), (b2 * sx, 0), close: true, fill: _dolgu, stroke: none)
  line((-3.5 * sx, 0), (3.5 * sx, 0))
  catmull(..range(0, 69).map(k => p(-3.4 + k / 10)))
  for (i, (x, t)) in isaret.enumerate() {
    line((x * sx, 0), (x * sx, h * _nf(x)), stroke: _kesik)
    // Yakın etiketler üst üste binmesin diye ikincisi bir satır aşağı iner.
    let yakin = i > 0 and calc.abs(x - isaret.at(i - 1).at(0)) < 1.2
    content((x * sx, if yakin { -0.62 } else { -0.28 }), text(size: 8.5pt, t))
  }
  if etiket != none { content((0.9, h + 0.05), etiket, anchor: "west") }
})

// Tekdüze (0, 4) o.y.f.; [a, b] aralığı boyanır.
#let tekduze(a, b) = tuval({
  import cetz.draw: *
  let h = 1.2
  rect((a, 0), (b, h), fill: _dolgu, stroke: none)
  line((-0.4, 0), (4.7, 0), mark: (end: ">"))
  line((0, -0.2), (0, 1.9), mark: (end: ">"))
  line((0, h), (4, h))
  line((4, 0), (4, h), stroke: _kesik)
  line((a, 0), (a, h), stroke: _kesik)
  line((b, 0), (b, h), stroke: _kesik)
  content((-0.3, h), $1/4$, anchor: "east")
  content((0, 2.1), $f(x)$)
  content((4.95, 0), $x$)
  for x in (a, b, 4) { content((x, -0.32), $#x$) }
})

#let icerik = [
= Sürekli Dağılımlar

// Kaynak s.86.
$X$ rassal değişkeni sürekli bir rassal değişken ise bu rassal değişkenin tanımına bağlı olarak kullanılacak çok fazla sürekli dağılım bulunmaktadır. Bu dağılımlardan en sık kullanılanlar aşağıda verilecektir.

== Sürekli Tekdüze Dağılım

$a$, $b$ verilmiş iki sabit değer ve $X$, $[a, b]$ aralığında sürekli bir rassal değişken olmak üzere $X$'in olasılık yoğunluk fonksiyonu

$ f(x) = cases(1/(b - a)"," & a <= x <= b, 0"," & "diğer durumlarda") $

şeklinde ise $X$ rassal değişkeni *tekdüze dağılıma* sahiptir.

$ E(X) = integral_a^b x f(x) dif x = integral_a^b x dot 1/(b - a) dif x = 1/(b - a) dot x^2/2 |_a^b = (a + b)/2 $
$ V(X) = E(X^2) - [E(X)]^2 = (b^3 - a^3)/(3(b - a)) - ((a + b)/2)^2 = (b - a)^2/12 $

Bu iki sonuç doğrudan bilinmelidir.

// Kaynak s.87.
$ E(X^2) = integral_a^b x^2 f(x) dif x = integral_a^b 1/(b - a) x^2 dif x = (b^3 - a^3)/(3(b - a)) $

*$X$ rassal değişkeninin dağılım fonksiyonu:*

$ F(x) = P(X <= x) = integral_a^x f(x) dif x = integral_a^x 1/(b - a) dif x = 1/(b - a) dot x |_a^x = (x - a)/(b - a) $

$ F_X (x) = cases(0"," & x < a, (x - a)/(b - a)"," & a <= x < b, 1"," & b <= x) $

#ornek[
  $(0, 4)$ aralığından rastgele bir nokta seçilsin.

  *a)* Seçilen noktanın $2$ ile $3$ arasında olma olasılığı nedir?
]

#bilgi[
  Sürekli rassal değişken için olasılık hesaplamak, geometrik olasılık hesaplamaktır. Örneğin bir kare içinden seçilen bir noktanın daire içinde olma olasılığı

  $ "dairenin alanı" / "tüm alan" $

  olarak hesaplanır. Sürekli rassal değişken için oluşan tüm alan ($= 1$) olduğundan bu, geometrik olasılığın özel bir halidir.

  #sekil(id: "H11-S1", baslik: [Kare içinden seçilen noktanın daire içinde olması], genislik: 22%)[
    #tuval({
      import cetz.draw: *
      rect((0, 0), (2, 2))
      circle((1, 1), radius: 0.95, fill: _dolgu)
    })
  ]
]

*Sorunun cevabı:*

#sekil(id: "H11-S2", baslik: [$(0, 4)$ aralığında tekdüze dağılım; $2 < x < 3$ alanı $1/4$], genislik: 45%)[
  #tekduze(2, 3)
]

*2. yol:*

$ P(2 < X < 3) = integral_2^3 1/4 dif x = 1/4 $

// Kaynak s.88.
*b)* Seçilen noktanın $1$'den büyük olduğu biliniyorken $3$'ten küçük olma olasılığı nedir?

$ P(X <= 3 | X >= 1) = P((X <= 3) inter (X >= 1))/P(X >= 1) = P(1 <= X <= 3)/P(X >= 1) $
$ = (integral_1^3 f(x) dif x)/(integral_1^4 f(x) dif x) = (x/4 |_1^3)/(x/4 |_1^4) = 2/3 $

#sekil(id: "H11-S3", baslik: [$1 <= x <= 3$ aralığındaki alan], genislik: 45%)[
  #tekduze(1, 3)
]

= Üstel Dağılım

İlk başarı elde edilinceye kadar geçen sürenin veya iki başarılı sonuç arasında geçen sürenin dağılımına *üstel dağılım* denir. Üstel dağılım, kesikli dağılımlardan geometrik dağılım ve Poisson dağılımıyla bağlantılıdır. Makine veya insan ömrü, iki hizmet arasında geçen sürenin bulunması gibi rassal değişkenler üstel dağılıma sahiptir. Üstel dağılımın olasılık yoğunluk fonksiyonu:

$ f(x) = cases(alpha dot e^(-alpha x)"," & x > 0, 0"," & "diğer durumlarda") $

$ E(X) = integral_0^infinity x f(x) dif x = alpha integral_0^infinity x dot e^(-alpha x) dif x = 1/alpha $
$ V(X) = E(X^2) - [E(X)]^2 = 1/alpha^2 $

Üstel dağılıma sahip $X$ rassal değişkeninin dağılım fonksiyonu (birikimli dağılım fonksiyonu):

$ F(x) = P(X <= x) = integral_0^x f(x) dif x = integral_0^x alpha e^(-alpha x) dif x = alpha integral_0^x e^(-alpha x) dif x = 1 - e^(-alpha x) $

$ F(x) = P(X <= x) = cases(0"," & x < 0, 1 - e^(-alpha x)"," & x >= 0, 1"," & x -> infinity) $

$alpha$: dağılımın ortalama parametresidir. İlgilenilen sürenin birimine göre düzenlenir. Örneğin $3$ ayda ortalama $10$ kaza olmaktadır. $alpha$, $1$ ayda olan ortalama kaza sayısıdır: $alpha = 10/3$.

== Havaalanı Örneği

// Kaynak s.89.
#ornek[
  Bir havaalanına her $10$ dakikada ortalama $4$ uçak inmektedir. Sorunun bu kısmına kadar dağılım Poisson veya üstel olabilir. Poisson olursa $lambda = 4$; eğer üstel dağılımsa $alpha = 0","4$ olur.

  *a)* İnen uçaklar arasında geçen sürenin dağılımını (o.y.f.) yazınız.

  $ alpha = 0","4 $
  $ f(x) = cases(0","4 e^(-0","4 x)"," & x > 0, 0"," & "diğer durumlarda") $
]

*b)* Art arda inen iki uçak arasındaki sürenin en fazla $5$ dakika olma olasılığı nedir?

$ P(X <= 5): quad "1. yol (o.y.f.)": integral_0^5 0","4 e^(-0","4 x) dif x $
$ "2. yol": F(5) = 1 - e^(-(0","4) dot 5) = 0","865 $

*c)* $10$ dakikalık sürede hiç uçak inmemesi olasılığı nedir?

$Y$: alana inen uçak sayısı $tilde.op$ Poisson; $lambda = 4$.

$ P(Y = 0) = (e^(-4) dot 4^0)/0! = e^(-4) = 0","0183 $

*d)* İlk uçak inene kadar geçen sürenin $10$ dakikadan fazla olma olasılığı nedir?

$ alpha = 0","4, quad P(X > 10) = integral_10^infinity f(x) dif x $

veya

$ 1 - F(10) = 1 - [1 - e^(-alpha x)] = e^(-(0","4) dot 10) = e^(-4) $

== Müzik Aleti Örneği

// Kaynak s.90.
#ornek[
  Bir müzik aletinin ortalama dayanma süresine ilişkin o.y.f. aşağıda verilmiştir:

  $ f(x) = cases(1/6 e^(-1/6 x)"," & x > 0, 0"," & "diğer durumlarda") $

  Bu müzik aletinin ortalama dayanma süresi $6$ yıldır; $1$ yılda $1/6$, yani $alpha = 1/6$. Dağılım bu şekilde de verilebilir.

  *a)* Bu müzik aletinin en az $3$ yıl dayanma olasılığı nedir?

  $ 1 - F(3) = 1 - [1 - e^(-1/6 dot 3)] = e^(-1/2) $
]

*b)* Bu müzik aletinin en az $3$ yıl dayandığı biliniyorken $5$ yıldan fazla dayanma olasılığı nedir?

$ P(X > 5 | X >= 3) = P(X > 5)/P(X >= 3) = (1 - [1 - e^(-1/6 dot 5)])/e^(-1/2) = e^(-5/6)/e^(-1/2) = e^(-2/6) $
$ = P(X > 2) $

Farka eşit oldu. Bu, üstel dağılımın *hafızasızlık özelliğidir*:

$ P(X > m + s | X > s) = P(X > m) $

== Elektronik Parça Örneği

#ornek[
  Bir elektronik parçanın ortalama dayanma süresi $5$ yıl ($alpha = 1/5$) olan üstel dağılıma sahiptir. Dayanma süreleri birbirinden bağımsız olan bu tür parçalardan oluşan aşağıda verilen devrelerin en az $5$ yıl dayanma olasılığı nedir?

  #sekil(id: "H11-S4", baslik: [I: seri, II: paralel, III: iki seri kolun paralel bağlanması], genislik: 100%)[
    #tuval({
      import cetz.draw: *
      let kutu(x, y, t) = {
        rect((x - 0.28, y - 0.24), (x + 0.28, y + 0.24), fill: white)
        content((x, y), t)
      }
      // I
      line((0, 0), (3.2, 0))
      kutu(1, 0, $A$)
      kutu(2.2, 0, $B$)
      content((1.6, -0.75), [I])
      // II
      line((4.0, 0), (4.5, 0))
      line((4.5, -0.55), (4.5, 0.55))
      line((4.5, 0.55), (6.1, 0.55))
      line((4.5, -0.55), (6.1, -0.55))
      line((6.1, -0.55), (6.1, 0.55))
      line((6.1, 0), (6.6, 0))
      kutu(5.3, 0.55, $A$)
      kutu(5.3, -0.55, $B$)
      content((5.3, -1.2), [II])
      // III
      line((7.4, 0), (7.9, 0))
      line((7.9, -0.55), (7.9, 0.55))
      line((7.9, 0.55), (10.3, 0.55))
      line((7.9, -0.55), (10.3, -0.55))
      line((10.3, -0.55), (10.3, 0.55))
      line((10.3, 0), (10.8, 0))
      kutu(8.65, 0.55, $A$)
      kutu(9.55, 0.55, $B$)
      kutu(8.65, -0.55, $C$)
      kutu(9.55, -0.55, $D$)
      content((9.1, -1.2), [III])
    })
  ]

  $ f(x) = cases(1/5 dot e^(-x/5)"," & x > 0, 0"," & "diğer durumlarda"), quad F(x) = 1 - e^(-x/5) $
]

// Kaynak s.91.
*I:*

$ P(A inter B) = P(A) dot P(B) = P(X >= 5) dot P(X >= 5) = e^(-1) dot e^(-1) = (0","3679)(0","3679) $
$ P(X >= 5) = 1 - F(5) = e^(-1) $

*II:*

$ P(A union B) = P(A) + P(B) - P(A inter B) = 0","3679 + 0","3679 - (0","3679)(0","3679) $

*III:*

$ P((A inter B) union (C inter D)) = P(A inter B) + P(C inter D) - P((A inter B) inter (C inter D)) $
$ = (0","3679)(0","3679) + (0","3679)(0","3679) - (0","3679)(0","3679)(0","3679)(0","3679) $

= Normal Dağılım (Gauss) ve Standart Normal Dağılım

Gerçek hayatta pek çok sürekli rassal değişkenin normal dağıldığı ya da normale yakınsadığı kabul edilir. Bireylerin boyu, kilosu, yaşı, bir günde TV izleme süresi, tüketilen elektrik miktarı gibi pek çok sürekli değişkenin normal dağıldığı varsayılır. Normal dağılıma sahip bir $X$ rassal değişkeninin ortalama ($mu$) ve $sigma^2$ olmak üzere iki parametresi vardır. $X tilde.op N(mu, sigma^2)$ olarak gösterilir. Bu rassal değişkenin o.y.f.'si:

$ f(x) = cases(1/sqrt(2 pi sigma^2) e^(-(x - mu)^2/(2 sigma^2))"," & -infinity < x < infinity"," -infinity < mu < infinity"," sigma > 0, 0"," & "diğer durumlarda") $

Normal dağılıma sahip $X$ rassal değişkeni için o.y.f. yardımıyla oluşan alan çan eğrisi biçimindedir.

#sekil(id: "H11-S5", baslik: [Normal dağılımın çan eğrisi; eğri altındaki alan $1$], genislik: 55%)[
  #tuval({
    import cetz.draw: *
    let sx = 0.7
    let h = 1.7
    let p(x) = (x * sx, h * _nf(x))
    line((-3.4 * sx, 0), ..range(0, 69).map(k => p(-3.4 + k / 10)), (3.4 * sx, 0), close: true, fill: _dolgu, stroke: none)
    line((-3.6 * sx, 0), (3.6 * sx, 0))
    catmull(..range(0, 69).map(k => p(-3.4 + k / 10)))
    line((0, 0), (0, h), stroke: _kesik)
    content((0, -0.3), $mu$)
    content((1.0, h + 0.05), $X tilde.op N(mu, sigma^2)$, anchor: "west")
    content((-1.2, -0.55), [Alan $= 1$])
  })
]

*a)*
$ integral_(-infinity)^infinity f(x) dif x = 1 $

*b)* $X tilde.op N(mu, sigma^2)$ olan sonsuz tane normal dağılım vardır.

// Kaynak s.92.
*c)* Her normal dağılım kendi ortalaması etrafında simetriktir.

$ P(X < mu) = P(X > mu) = 1/2 $
$ P(X < mu) = integral_(-infinity)^mu f(x) dif x = 0","5 $
$ P(X > mu) = integral_mu^infinity f(x) dif x = 0","5 $
$ P(a < X < b) = integral_a^b f(x) dif x $

#sekil(id: "H11-S6", baslik: [Aynı varyanslı, ortalamaları $mu_1 < mu_2 < mu_3$ olan normal dağılımlar], genislik: 85%)[
  #tuval({
    import cetz.draw: *
    let h = 1.2
    line((-0.2, 0), (10.2, 0))
    for (i, m) in ((1, 1.7), (2, 5.0), (3, 8.3)) {
      catmull(..range(0, 49).map(k => {
        let x = m - 2.4 + k / 10
        (x, h * _nf((x - m) / 0.6))
      }))
      line((m, 0), (m, h), stroke: _kesik)
      content((m, -0.3), $mu_#i$)
      content((m, h + 0.3), $X_#i tilde.op N(mu_#i, sigma^2)$)
    }
  })
]

$ mu_1 < mu_2 < mu_3 $

#sekil(id: "H11-S7", baslik: [Aynı ortalamalı, farklı varyanslı normal dağılımlar], genislik: 60%)[
  #tuval({
    import cetz.draw: *
    line((-3.6, 0), (3.6, 0))
    catmull(..range(0, 69).map(k => {
      let x = -3.4 + k / 10
      (x, 2.0 * _nf(x / 0.8))
    }))
    catmull(..range(0, 69).map(k => {
      let x = -3.4 + k / 10
      (x, 1.0 * _nf(x / 1.6))
    }), stroke: (dash: "dashed"))
    line((0, 0), (0, 2.0), stroke: _kesik)
    content((0, -0.3), $mu$)
    content((0.5, 2.05), $X_1 tilde.op N(mu, sigma_1^2)$, anchor: "west")
    line((1.6, 0.62), (2.3, 1.15), mark: (end: ">"), stroke: 0.6pt)
    content((2.35, 1.2), $X_2 tilde.op N(mu, sigma_2^2)$, anchor: "west")
  })
]

$ sigma_1^2 < sigma_2^2 $

$ X tilde.op N(20, 100) arrow.r P(X < 20) = P(X > 20) = 0","5 $

$ P(-10 < X < 100) = integral_(-10)^100 f(x) dif x $

olarak elde edilir. Bununla birlikte bu integral alınırken kutupsal koordinatlarla karşılaşılır. Bu yüzden bu integralin alınması son derece zordur. Bu integrallerin alınabilmesi için Gauss tarafından geliştirilen *standart normal dağılım* kullanılır.

== Standart Normal Dağılım

// Kaynak s.93.
Bu dağılım ortalaması $0$, varyansı $1$ olan özel bir normal dağılımdır. Her normal dağılım dönüşümle standart normal dağılım haline getirilebilir. Bu dönüşüm yapıldıktan sonra ilgili integralleri hesaplamak için standart normal dağılım tablosu kullanılır.

$X tilde.op N(mu, sigma^2)$ normal dağılımı

$ Z = (X - mu)/sigma $

dönüşümü ile ortalaması $0$, varyansı $1$ olan normal dağılıma dönüştürülür. $Z$: standart normal değişken; $Z tilde.op N(0, 1)$: standart normal dağılım.

#sekil(id: "H11-S8", baslik: [Standart normal dağılım], genislik: 45%)[
  #zcan(0, 0, ((0, $0$),), etiket: $Z tilde.op N(0, 1)$)
]

$ f(z) = cases(1/sqrt(2 pi) e^(-z^2/2)"," & -infinity < z < infinity, 0"," & "diğer durumlarda") $

$ P(0 < Z) = P(0 > Z) = 0","5 $

$ integral_a^b f(z) dif z = "standart normal dağılım tablosuna bakılır." $

Standart normal dağılım tablosu $Z < a$ olasılığını verir.

#ornek[
  $ P(Z < 0","93) = 0","8238 $

  #sekil(id: "H11-S9", baslik: [$P(Z < 0","93)$ alanı], genislik: 45%)[
    #zcan(-4, 0.93, ((0, $0$), (0.93, $0","93$)), etiket: $Z tilde.op N(0, 1)$)
  ]

  $ P(Z > 0","84) = 1 - P(Z < 0","84) = 1 - 0","7995 = 0","2005 $
]

// Kaynak s.94.
#ornek[
  $P(Z < -0","73)$:

  #sekil(id: "H11-S10", baslik: [Simetri: $P(Z < -0","73) = P(Z > 0","73)$], genislik: 85%)[
    #grid(columns: 3, column-gutter: 0.6em, align: horizon,
      zcan(-4, -0.73, ((-0.73, $-0","73$), (0, $0$))),
      $=$,
      zcan(0.73, 4, ((0, $0$), (0.73, $0","73$))),
    )
  ]

  $ P(Z < -0","73) = 1 - P(Z < 0","73) quad ("simetrik") $
  $ = 1 - 0","7673 = 0","2327 $
]

#ornek[
  $P(Z > -0","68)$:

  #sekil(id: "H11-S11", baslik: [Simetri: $P(Z > -0","68) = P(Z < 0","68)$], genislik: 85%)[
    #grid(columns: 3, column-gutter: 0.6em, align: horizon,
      zcan(-0.68, 4, ((-0.68, $-0","68$), (0, $0$))),
      $=$,
      zcan(-4, 0.68, ((0, $0$), (0.68, $0","68$))),
    )
  ]

  $ P(Z > -0","68) = P(Z < 0","68) = 0","7517 $
]

#ornek[
  $ P(0","68 < Z < 0","96) = P(Z < 0","96) - P(Z < 0","68) $
  $ = 0","8315 - 0","7517 $
]

#ornek[
  $ P(-0","52 < Z < 0","73) = P(Z < 0","73) - P(Z < -0","52) $
  $ P(Z < -0","52) = 1 - P(Z < 0","52) $
]

#ornek[
  $ P(-0","87 < Z < -0","44) = P(Z < -0","44) - P(Z < -0","87) $
  $ = [1 - P(Z < 0","44)] - [1 - P(Z < 0","87)] $
  $ = P(Z < 0","87) - P(Z < 0","44) $
  $ = 0","8078 - 0","6700 $
]
]

#show: ders.with(hafta: 11)
#icerik
