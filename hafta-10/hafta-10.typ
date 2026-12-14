// Kaynak: Olasılık ve İstatistikson123.pdf, s. 78–86 ("10. HAFTA" başlığından "11. HAFTA" başlığına kadar).
// 8. ve 9. haftalara ait not kaynakta yok.
// Kaynak hataları için kullanıcı onayı: 14 Aralık 2026.
// s.79: kenar notundaki geometrik seri toplamı (sonsuz toplam 1/(1-a)).
// s.82: doğru–yanlış örneğinde p^x yerine p^2; zar örneğinde E(X) = 24.
// s.85: maden örneği 2. yolda q = 999/1000.
// s.85–86: bilgisayar örneğinde B olayı "ikiden fazla" manyetik şerit.
#import "/_sablon/sablon.typ": *

#let icerik = [
= Geometrik Dağılım

// Kaynak s.78.
#tanim("Geometrik dağılım")[Bağımsız olarak tekrarlanan Bernoulli denemelerinde ilk başarılı sonucun elde edilmesi için yapılan denemelerin sayısı $X$ rassal değişkeni olmak üzere bu rassal değişkenin dağılımına *geometrik dağılım* denir.]

#ornek[
  Tura gelinceye kadar yapılan atışların sayısı ve bir torbadan kusurlu ürün seçene kadar yapılan seçim sayısı geometrik dağılıma örnektir.
]

$ f(x) = P(X = x) = cases(p q^(x - 1)"," & x = 1"," 2"," 3"," dots, 0"," & "diğer durumlarda") $

$X$: tura gelene kadar yapılan deneme sayısı.

$ E(X) = sum x dot P(X = x) = 1/p $
$ V(X) = E(X^2) - [E(X)]^2 = q/p^2 $

== Zar Örneği

#ornek[
  *a)* Bir zar $6$ gelene kadar atılıyor. İlk $6$ gelene kadar gereken atış sayısı $X$ rassal değişkeni olmak üzere $X$'in olasılık fonksiyonunu oluşturunuz.

  *b)* İlk $6$'nın $3$. atışta gelme olasılığı nedir?

  $ p = 1/6, quad q = 5/6 quad (6 "gelmemesi") $
  $ f(x) = P(X = x) = cases(1/6 (5/6)^(x - 1)"," & x = 1"," 2"," 3"," dots, 0"," & "diğer durumlarda") $
  $ f(3) = P(X = 3) = 1/6 dot (5/6)^2 $
]

// Kaynak s.79.
*c)* $X$ rassal değişkeninin dağılım fonksiyonunu (birikimli olasılık) bulunuz.

Geometrik seri toplamları:

$ 1 + a + a^2 + a^3 + dots = 1/(1 - a) $
$ 1 + a + a^2 + a^3 + dots + a^(x - 1) = (1 - a^x)/(1 - a) $

$ F_X (x) = P(X <= x) = sum_(i = 1)^x 1/6 (5/6)^(i - 1) $
$ = 1/6 (5/6)^0 + 1/6 (5/6)^1 + 1/6 (5/6)^2 + dots + 1/6 (5/6)^(x - 1) $
$ = 1/6 (1 + 5/6 + (5/6)^2 + (5/6)^3 + dots + (5/6)^(x - 1)) $
$ = 1/6 dot (1 - (5/6)^x)/(1 - 5/6) = 1 - (5/6)^x $

*d)* İlk $6$'yı en çok üçüncü atışta elde etme olasılığı nedir?

$ F(3) = P(X <= 3) $
$ P(X <= 3) = P(X = 1) + P(X = 2) + P(X = 3) = 1/6 + 1/6 dot 5/6 + 1/6 (5/6)^2 = 91/216 $

veya

$ F(3) = 1 - (5/6)^3 = 91/216 $

*e)* İlk $6$'yı elde etmek için en az $10$ atış yapma olasılığı nedir?

$ P(X >= 10) = 1 - P(X < 10) = 1 - P(X <= 9) = 1 - F(9) $
$ = 1 - (1 - (5/6)^9) = (5/6)^9 $

#pagebreak()
== Atıcı Örneği

#ornek[
  Bir atıcının belli bir hedefi vurma olasılığı $0","75$'tir.

  *a)* Hedefi ilk kez $4$ atıştan önce vurma olasılığı nedir?

  $X$: hedefi ilk kez vurana kadar yapılan deneme sayısı.

  // Kaynak s.80.
  $ f(x) = P(X = x) = cases((0","25)^(x - 1) (0","75)"," & x = 1"," 2"," 3"," dots, 0"," & "diğer durumlarda") $
  $ F(x) = 1 - (0","25)^x, quad x = 0, 1, 2, dots $
  $ P(X < 4) = P(X <= 3) = F(3) = 1 - (0","25)^3 $
]

*b)* Hedefi vurması için en az $3$ atış yapma olasılığı nedir?

$ P(X >= 3) = 1 - P(X < 3) = 1 - P(X <= 2) = 1 - F(2) = (0","25)^2 $

*c)* Atıcının hedefi ilk kez vurmak için $10$'dan fazla atış yaptığı biliniyorken hedefi vurmak için en az $13$ atış yapma olasılığı nedir?

$ P(X >= 13 | X > 10) = P(X >= 13)/P(X > 10) = (1 - F(12))/(1 - F(10)) $
$ = (1 - (1 - (0","25)^12))/(1 - (1 - (0","25)^10)) = (0","25)^2 $

#bilgi[
  $ P(X >= t + s | X > s) = P(X >= t) $
  $ P(X > t + s | X > s) = P(X > t) $

  Bu, geometrik dağılımın *hafızasızlık özelliğidir*.
]

= Negatif Binom Dağılımı (Pascal Dağılımı)

// Kaynak s.81.
#tanim("Negatif binom dağılımı")[Bağımsız Bernoulli denemeleri ardışık olarak tekrarlandığında $k$ $(k > 1)$ tane başarılı sonuç elde etmek için gereken denemelerin sayısı $X$ rassal değişkeni olmak üzere $X$'in dağılımına *negatif binom dağılımı* denir.]

#ornek[
  Bir depoda bulunan defolu ürünlerin sayısını belirlemek üzere kontroller yapılmaktadır. $X$ rassal değişkeni $5$ defolu ürün elde edilinceye kadar yapılan denemelerin sayısı olsun. Herhangi bir ürünün defolu olma olasılığı $p$ olmak üzere $X$'in olasılık fonksiyonunu bulunuz.

  $X$: $5$ tane defolu ürün gelene kadar yapılan deneme sayısı. ($1$ tane olsaydı geometrik dağılım olurdu.)

  #align(center, table(
    columns: 3,
    align: (left, left, center),
    stroke: none,
    inset: (x: 8pt, y: 5pt),
    [$5$ deneme], [$D D D D D$], [],
    [$6$. deneme], [$D D D D S D$, #h(0.3em) $D D D S D D$, #h(0.3em) $D D S D D D$, #h(0.3em) $dots$ ($5$ tane)], [$binom(5, 4)$],
    [$7$. deneme], [$D D D D S S D$, #h(0.3em) $dots$], [$binom(6, 4)$],
    [$8$. deneme], [$dots.v$], [$binom(7, 4)$],
    [$dots.v$], [], [$dots.v$],
    [$x$. deneme], [], [$binom(x - 1, 4)$],
  ))
]

$ f(x) = P(X = x) = cases(binom(x - 1, k - 1) p^k q^(x - k)"," & x = k"," k + 1"," dots, 0"," & "diğer durumlarda") $
$ E(X) = k/p, quad V(X) = (k q)/p^2 $

#bilgi[Negatif binom dağılımı, $k$ kez tekrar eden geometrik dağılımdır.]

== Makine Parçası Örneği

#ornek[
  Bir makineyi üretmek için $10$ tane sağlam parçaya ihtiyaç vardır. Üreticinin elindeki parçaların $2/3$'ü kusurludur.

  *a)* $X$ rassal değişkeni $10$ sağlam parçayı elde etmek için yapılan denemelerin sayısı olmak üzere olasılık fonksiyonunu yazınız.

  $ p = 1/3, quad q = 2/3 $
  $ f(x) = P(X = x) = cases(binom(x - 1, 10 - 1) (1/3)^10 (2/3)^(x - 10)"," & x = 10"," 11"," 12"," 13"," dots, 0"," & "diğer durumlarda") $

  // Kaynak s.82.
  *b)* $10$ sağlam parça gelene kadar en az $12$ ürünün kontrol edilme olasılığı nedir?

  $ P(X >= 12) = 1 - P(X < 12) = 1 - (P(X = 11) + P(X = 10)) $
  $ = 1 - (binom(10, 9) (1/3)^10 (2/3)^1 + binom(9, 9) (1/3)^10 (2/3)^0) $
]

== Doğru–Yanlış Testi Örneği

#ornek[
  *a)* Doğru–yanlış biçimindeki bir testte soruları rastgele cevaplayan bir kişinin iki soruyu doğru cevaplayana kadar cevap vereceği soru sayısı $X$ rassal değişkeni olsun. $X$'in olasılık fonksiyonunu oluşturunuz.

  *b)* İki doğru cevap buluncaya kadar en fazla $5$ soru cevaplama olasılığı nedir?

  $ p = 1/2, quad q = 1/2, quad k = 2 $
  $ f(x) = P(X = x) = cases(binom(x - 1, 1) p^2 q^(x - 2)"," & x = 2"," 3"," 4"," dots, 0"," & "diğer durumlarda") $
  $ F(5) = P(X <= 5) = P(X = 2) + P(X = 3) + P(X = 4) + P(X = 5) = 26/32 $
]

#ornek[
  Bir zar, $4$ kez $3$ elde edilene kadar atılıyor. Atış sayısının ortalamasını ve varyansını bulunuz.

  $ k = 4, quad p = 1/6, quad q = 5/6 $
  $ E(X) = k/p = 4/(1/6) = 24 $
  $ V(X) = (k q)/p^2 = (4 dot 5/6)/(1/36) = 120 $
]

= Poisson Dağılımı

// Kaynak s.83.
#tanim("Poisson dağılımı")[Belli bir zaman, alan, hacim veya uzunluk içinde istenilen kesikli olayın gerçekleşme olasılığını bulmak için kullanılan dağılımdır.]

#ornek[Bir dakika içerisinde bir telefon santraline gelen arama sayısı. Arama sayısı $X$ rassal değişkeninin dağılımı Poisson dağılımıdır.]

#ornek[Bir yıl içinde Konya yolunda gerçekleşen kaza sayısı.]

#ornek[İç Anadolu Bölgesi'nde son $6$ ayda görülen kuduz vaka sayısı.]

Bunlara göre $X$ rassal değişkeninin olasılık fonksiyonu:

$ f(x) = P(X = x) = cases((e^(-lambda) lambda^x)/x!"," & x = 0"," 1"," 2"," 3"," dots, 0"," & "diğer durumlarda") $

$lambda$: belli bir zaman, alan veya hacimde meydana gelen ortalama durum sayısı.

$ E(X) = lambda, quad V(X) = lambda $

*Varsayımlar:*

- Zaman (alan, hacim) aralığının genişliği $ell$ sabit, ancak zaman eksenindeki yeri farklı olsa da $X$ rassal değişkeninin beklenen değeri, yani ortalaması $lambda$ değişmez.
- Zaman aralığının genişliği $ell$ ve ortalama $lambda$ iken zaman aralığı genişletilir ya da daraltılırsa $lambda$, zaman aralığının değişimine orantılı olarak değişir.

== Telefon Santrali Örneği

#ornek[
  Bir telefon santralinde iki dakikada ortalama $7$ konuşma olmaktadır.

  *a)* Önümüzdeki herhangi bir $2$ dakika içinde $5$ konuşma olma olasılığı nedir?

  $X$: gelen telefon konuşması sayısı; $2$ dakikada $lambda = 7$.

  $ P(X = 5) = (e^(-7) dot 7^5)/5! = 0","128 $

  // Kaynak s.84.
  *b)* Önümüzdeki herhangi bir dakikalık zaman aralığında $1$ telefon gelme olasılığı nedir?

  $2$ dakikada $lambda = 7$ ise $1$ dakikada $lambda = 3","5$ olur.

  $ P(X = 1) = (e^(-3","5) dot 3","5^1)/1! = e^(-3","5) dot 3","5 $
]

*c)* Önümüzdeki $1$ dakika içinde en az $3$ arama gelme olasılığı nedir? $quad arrow.r quad lambda = 3","5$

$ P(X >= 3) = 1 - P(X < 3) = 1 - (P(X = 2) + P(X = 1) + P(X = 0)) $

Olasılıklar formülde yerine konarak hesaplanır.

== Maden Ocağı Örneği

#ornek[
  Türkiye'de maden ocaklarında oluşan kazalar sonucunda yılda ortalama $1000$ kişiden $1$'i hayatını kaybetmektedir. $2000$ işçinin çalıştığı bir ocakta $1$ yıl içinde

  *a)* hiçbir işçinin,

  *b)* $3$ işçinin,

  *c)* $2$'den fazla işçinin

  hayatını kaybetme olasılığı nedir?

  *a)* $lambda = 2$

  $ P(X = 0) = (e^(-2) dot 2^0)/0! = e^(-2) = 0","135 $

  // Kaynak s.85.
  *2. yol:*

  $ p = 1/1000, quad q = 999/1000, quad n = 2000 $
  $ E(X) = 2000 dot 1/1000 = 2 = lambda $
  $ binom(n, x) p^x q^(n - x) = binom(2000, 0) (1/1000)^0 (999/1000)^2000 = 0","135 $
]

#bilgi[$n$ çok büyük, $p$ çok küçük olduğu durumlarda binom dağılımı Poisson dağılımına yakınsar.]

*b)*

$ P(X = 3) = (e^(-2) dot 2^3)/3! = 0","18 $

*c)*

$ P(X > 2) = 1 - P(X <= 2) = 1 - (P(X = 2) + P(X = 1) + P(X = 0)) $

#pagebreak()
== Diğer Örnekler

#ornek[
  Bir telefon santraline 14.00–16.00 saatleri arasında $300$ arama gelmektedir. Belirli $1$ dakikalık süre içerisinde gelen arama sayısının olasılık fonksiyonunu yazınız ve en fazla $1$ arama gelme olasılığını bulunuz.

  $ 120 "dk" arrow.r 300 "arama", quad 1 "dk" arrow.r 2","5 "arama" $
  $ lambda = 2","5 $
  $ f(x) = P(X = x) = cases((e^(-2","5) dot 2","5^x)/x!"," & x = 0"," 1"," 2"," dots, 0"," & "diğer durumlarda") $
  $ P(X <= 1) = P(X = 0) + P(X = 1) $

  Olasılıklar formülde yerine konarak hesaplanır.
]

#ornek[
  $X$ rassal değişkeni Poisson dağılımına sahiptir. $X$'in $1$'e ve $2$'ye eşit olma olasılıkları birbirine eşit olduğuna göre $X$'in $4$'e eşit olma olasılığını ve $Y = 2X - 1$ rassal değişkeninin beklenen değerini ve varyansını bulunuz.

  $ P(X = 1) = P(X = 2) $
  $ (e^(-lambda) dot lambda^1)/1! = (e^(-lambda) dot lambda^2)/2! arrow.r.double lambda = 2 $

  // Kaynak s.86.
  $ P(X = 4) = (e^(-2) dot 2^4)/4! $

  $X tilde.op "Poisson"$:
  $ E(X) = lambda = 2, quad V(X) = lambda = 2 $
  $ E(Y) = E(2X - 1) = 2E(X) - 1 = 2 dot 2 - 1 = 3 $
  $ V(Y) = V(2X - 1) = 2^2 V(X) = 2^2 dot 2 = 8 $
]

#ornek[
  Bir bilgisayarda $1000$ devre ve $4$ manyetik şerit bulunmaktadır. Herhangi bir zamanda bir devrenin bozulma olasılığı $1/10000$'dir. Devrelerin bozulmasından bağımsız olarak herhangi bir manyetik şeridin bozulma olasılığı $0","1$'dir. Bilgisayarın bozulması için ya birden çok devrenin bozulması ya da ikiden fazla manyetik şeridin bozulması gerekir. Buna göre bu bilgisayarın bozulma olasılığı nedir?

  - $A$: birden fazla devrenin bozulması; bir devrenin bozulma olasılığı $1/10000$.
  - $B$: ikiden fazla manyetik şeridin bozulması; bir şeridin bozulma olasılığı $1/10$.

  $ P(A union B) = P(A) + P(B) - underbrace(P(A inter B), P(A) dot P(B)) $

  $A$ ve $B$ bağımsız olaylardır.

  $ lambda = n dot p = 1000 dot 1/10000 = 0","1 $
  $ P(X = x) = (e^(-0","1) dot 0","1^x)/x! $

  Cevap: $0","0084$.
]
]

#show: ders.with(hafta: 10)
#icerik
