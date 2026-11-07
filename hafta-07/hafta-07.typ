// Kaynak: Olasılık ve İstatistik hafta 7 eklendi.pdf, s. 68–77 (HAFTA 7).
// Kaynak hataları için kullanıcı onayı: 7 Kasım 2026.
// s.71: Bernoulli ikinci momentinde toplama ve varyansta E(X²) gösterimi.
// s.73: zar örneği (a), binom açılımındaki katsayı, tabanlar ve üsler.
// s.74: ikinci moment etiketi ve atış sayısı eşiği (8,0039).
// s.75: TV örneğinin beklenen değerleri (15,2 ve 8,8).
// s.77: yerine koymalı seçimde başarısızlık çarpanlarının üs ve tabanları.
#import "/_sablon/sablon.typ": *

#let icerik = [
= Kesikli Olasılık Dağılımları: Tekdüze Dağılım

// Kaynak s.68–69.
#tanim("Tekdüze (uniform) dağılım")[$X$ kesikli rassal değişkeni $1$'den $n$'e kadar değer alıyorken her bir değeri alma olasılığı birbirine eşit ve $1/n$ ise $X$'in dağılımına tekdüze dağılım denir.]

Olasılık fonksiyonu, beklenen değeri ve varyansı aşağıdaki gibidir:

$ f(x) = P(X = x) = cases(1/n"," & x = 1"," 2"," dots"," n, 0"," & "diğer durumlarda") $

#align(center, table(
  columns: 5,
  align: center,
  [$X = x$], [$1$], [$2$], [$dots$], [$n$],
  [$P(X = x)$], [$1/n$], [$1/n$], [$dots$], [$1/n$],
))

Olasılıkların toplamı $1$'dir.

$ E(X) = 1 dot 1/n + 2 dot 1/n + dots + n dot 1/n $
$ = 1/n dot (n(n + 1))/2 = (n + 1)/2 $

$ V(X) = E(X^2) - [E(X)]^2 $
$ E(X^2) = sum x^2 P(X = x) = 1^2 dot 1/n + 2^2 dot 1/n + dots + n^2 dot 1/n $
$ = 1/n (1^2 + 2^2 + dots + n^2) = 1/n dot (n(n + 1)(2n + 1))/6 = ((n + 1)(2n + 1))/6 $

#bilgi[
  $ X tilde.op "Tekdüze"(n) $
  $ E(X) = (n + 1)/2, quad V(X) = (n^2 - 1)/12 $
]

#ornek[
  Hilesiz bir zarın atılması deneyinde $X$ rassal değişkeni gelen sayı olarak tanımlanmaktadır. $X$'in olasılık fonksiyonunu, ortalamasını ve varyansını hesaplayınız.

  $X$: zar atma deneyinde gelen sayı.

  #align(center, table(
    columns: 7,
    align: center,
    [$X = x$], [$1$], [$2$], [$3$], [$4$], [$5$], [$6$],
    [$P(X = x)$], [$1/6$], [$1/6$], [$1/6$], [$1/6$], [$1/6$], [$1/6$],
  ))

  $ f(x) = P(X = x) = cases(1/6"," & x = 1"," 2"," 3"," 4"," 5"," 6, 0"," & "diğer durumlarda") $
  $ E(X) = (n + 1)/2 = (6 + 1)/2 = 3","5 $
  $ V(X) = (n^2 - 1)/12 = (6^2 - 1)/12 = 35/12 $
]

= Bernoulli Dağılımı

// Kaynak s.70–71.
Bir deneyin sadece iki sonucu varsa ve deney yalnızca bir kez yapılıyorsa $X$ rassal değişkenine *Bernoulli değişkeni*, dağılımına ise *Bernoulli dağılımı* denir.

Başarılı sonuç elde edildiğinde $X = 1$, başarısız sonuç elde edildiğinde $X = 0$ değerini alır. Başarılı sonuç elde etme olasılığı $p$, başarısız olma olasılığı $1 - p$ veya $q$ ile gösterilir.

$ P(X = 1) = p, quad P(X = 0) = 1 - p = q $

#align(center, table(
  columns: 3,
  align: center,
  [$X = x$], [$0$], [$1$],
  [$P(X = x)$], [$(1 - p) = q$], [$p$],
))

Olasılıkların toplamı $1$'dir.

$ f(x) = P(X = x) = cases(p^x (1 - p)^(1 - x)"," & x = 0"," 1, 0"," & "diğer durumlarda") $
$ X tilde.op B(1, p) $

Burada $1$ ve $p$, Bernoulli dağılımının parametreleridir.

#ornek[
  İçinde $m$ tane siyah, $n$ tane beyaz top olan torbadan bir top seçilsin. Gelen topun siyah olmasını gösteren $X$ rassal değişkeni Bernoulli dağılımına sahiptir.

  - $X = 1$: siyah gelmesi, $p = m/(m + n)$.
  - $X = 0$: beyaz gelmesi, $q = n/(m + n)$.

  $ X tilde.op B(1, m/(m + n)) $
]

$X tilde.op B(1, p)$ iken $X$'in ortalaması:

$ E(X) = 0 dot (1 - p) + 1 dot p = p $
$ E(X^2) = 0^2 (1 - p) + 1^2 dot p = p $
$ V(X) = E(X^2) - [E(X)]^2 = p - p^2 = p(1 - p) = p q $

= Binom Dağılımı (İki Terimli Dağılım)

// Kaynak s.71–74.
Birbirinden bağımsız $n$ tane Bernoulli denemesinden başarılı olanların sayısı $X$ rassal değişkeni olsun. Tek bir deneme için başarılı olma olasılığı $p$, başarısız olma olasılığı $q = 1 - p$ olmak üzere aşağıdaki koşulları sağlayan $X$'e *binom dağılımına sahip rassal değişken* denir.

*Koşullar:*

+ Deneyin iki sonucu olacak.
+ Deneyler birbirinden bağımsız olacak; başarı olasılığı deney boyunca değişmeyecek.
+ Deney $n$ kez tekrar edecek.

#ornek[
  Bir paranın $10$ kez atılması deneyinde $X$ rassal değişkeni gelen yazı sayısı olsun. $X$ binom dağılımına sahiptir:

  $ X tilde.op B(underbrace(10, n), underbrace(1/2, p)), quad X = 0, 1, 2, dots, 10 $
]

#ornek[
  İçinde $8$ siyah, $4$ beyaz top olan kavanozdan $3$ top yerine koyarak seçiliyor. $X$ rassal değişkeni gelen siyah top sayısı olmak üzere:

  $ X tilde.op B(3, 8/12), quad X = 0, 1, 2, 3 $
]

$X tilde.op B(n, p)$ rassal değişkeninin olasılık fonksiyonu:

$ f(x) = P(X = x) = cases(binom(n, x) p^x (1 - p)^(n - x)"," & x = 0"," 1"," dots"," n, 0"," & "diğer durumlarda") $
$ E(X) = n p, quad V(X) = n p q $

#ornek[
  $X$: gelen siyah sayısı; $X tilde.op B(3, 1/2)$.

  #align(center, table(
    columns: 5,
    align: center,
    [$X = x$], [$0$], [$1$], [$2$], [$3$],
    [$P(X = x)$], [$1/8$], [$3/8$], [$3/8$], [$1/8$],
  ))

  Olasılıkların toplamı $1$'dir. Örneğin:

  $ P(X = 2) = binom(3, 2) (1/2)^2 (1/2)^1 = 3/8 $
]

== İlaç Örneği

#ornek[
  Belli bir hastalığa sahip bireylerin %80'i A ilacını kullanınca iyileşiyor. A ilacını kullanan $5$ hastadan:

  a) $2$'sinin,

  b) en az $1$'inin,

  c) en fazla $4$'ünün,

  d) hepsinin iyileşme olasılığı nedir?

  $X$: iyileşen hasta sayısı; $n = 5$, $p = 0","8$, $q = 0","2$.
  $ X tilde.op B(5, 0","8) $
  $ f(x) = P(X = x) = cases(binom(5, x) (0","8)^x (0","2)^(5 - x)"," & x = 0"," 1"," 2"," 3"," 4"," 5, 0"," & "diğer durumlarda") $

  *a)*
  $ P(X = 2) = binom(5, 2) (0","8)^2 (0","2)^3 = 0","0512 $

  *b)*
  $ P(X >= 1) = 1 - P(X = 0) = 1 - binom(5, 0) (0","8)^0 (0","2)^5 $

  *c)*
  $ P(X <= 4) = 1 - P(X = 5) = 1 - binom(5, 5) (0","8)^5 (0","2)^0 $

  *d)*
  $ P(X = 5) = binom(5, 5) (0","8)^5 (0","2)^0 $
]

#pagebreak()
== Zar Örneği

#ornek[
  Hilesiz bir zarın $5$ veya $6$ gelmesi başarı sayılıyor. Zar art arda $5$ kez atılıyor.

  $X$: $5$ veya $6$ gelme sayısı.
  $ n = 5, quad p = 2/6 = 1/3, quad q = 2/3 $
  $ X tilde.op B(5, 1/3) $
  $ P(X = x) = cases(binom(5, x) (1/3)^x (2/3)^(5 - x)"," & x = 0"," 1"," 2"," 3"," 4"," 5, 0"," & "diğer durumlarda") $

  *a)* $5$ veya $6$ gelmesinin $2$'den az kez olma olasılığı nedir?

  $ P(X < 2) = P(X = 1) + P(X = 0) $
  $ = binom(5, 1) (1/3)^1 (2/3)^4 + binom(5, 0) (1/3)^0 (2/3)^5 $
]

*b)* $5$ veya $6$'nın en az bir kez geldiği biliniyorken $3$ seferden az gelme olasılığı nedir?

$ P(X < 3 | X >= 1) = P(1 <= X < 3) / P(X >= 1) $
$ = (P(X = 1) + P(X = 2))/(1 - P(X = 0)) $
$ = (binom(5, 1) (1/3)^1 (2/3)^4 + binom(5, 2) (1/3)^2 (2/3)^3)/(1 - binom(5, 0) (1/3)^0 (2/3)^5) = 0","7583 $

*c)* $5$ atışın ortalama kaçında $5$ veya $6$ ile karşılaşmayı beklersiniz?

$ E(X) = n p = 5 dot 1/3 approx 1","67 approx 2 $

Beklenen değer olasılıklar üzerinden de hesaplanabilir:

$ E(X) = 0 dot binom(5, 0) (1/3)^0 (2/3)^5 + 1 dot binom(5, 1) (1/3)^1 (2/3)^4 $
$ + dots + 5 dot binom(5, 5) (1/3)^5 (2/3)^0 approx 1","67 $

$ V(X) = E(X^2) - [E(X)]^2 = n p q $
$ E(X^2) = 0^2 binom(5, 0) (1/3)^0 (2/3)^5 + dots + 5^2 binom(5, 5) (1/3)^5 (2/3)^0 $

#pagebreak()
== Atıcı Örneği

#ornek[
  Bir atıcının hedefi vurma olasılığı $1/4$'tür.

  *a)* Atıcı $9$ atış yaparsa hedefi $3$ kez vurma olasılığı nedir?

  $ p = 1/4, quad q = 3/4, quad n = 9 $

  $X$: atıcının hedefi vurma sayısı.
  $ X tilde.op B(9, 1/4) $
  $ P(X = x) = cases(binom(9, x) (1/4)^x (3/4)^(9 - x)"," & x = 0"," 1"," 2"," dots"," 9, 0"," & "diğer durumlarda") $

  $ P(X = 3) = binom(9, 3) (1/4)^3 (3/4)^6 $
]

*b)* Atıcının hedefi en az bir kez vurma olasılığının %90'dan büyük olması için en az kaç atış yapması gerekir?

$ P(X >= 1) > 0","90 $
$ 1 - P(X = 0) > 0","90 $
$ 0","10 > P(X = 0) $
$ binom(n, 0) (1/4)^0 (3/4)^n < 0","10 $
$ (3/4)^n < 0","10 $
$ n ln(3/4) < ln(0","10) $
$ n > (ln(0","10))/(ln(3/4)) approx 8","0039 $

En az $9$ kez atış yapması gerekir.

= Çok Terimli (Multinomial) Dağılım

// Kaynak s.74–75.
Deneyin ikiden fazla sonucu varsa ve bu deney birbirinden bağımsız şekilde $n$ kez tekrar ediyorsa bu durumda *çok terimli dağılım* kullanılır. Bu dağılıma *genelleştirilmiş binom dağılımı* denir. Binom dağılımı gibi, deneyler boyunca sonuçların ortaya çıkma olasılıkları değişmez.

$ P(X_1 = x_1, X_2 = x_2, dots, X_k = x_k) = n!/(x_1! x_2! dots x_k!) p_1^(x_1) p_2^(x_2) dots p_k^(x_k) $

$ i = 1, 2, dots, k, quad x_i >= 0, quad x_i = 0, dots, n $
$ sum_(i = 1)^k x_i = n, quad sum_(i = 1)^k p_i = 1 $
$ E(X_i) = n p_i arrow.r.double sum E(X_i) = n $
$ V(X_i) = n p_i q_i $

== Televizyon Programı Örneği

#ornek[
  Rastgele seçilen $250$ TV izleyicisinin $100$'ü haber, $95$'i belgesel ve $55$'i tartışma programını birçok seçenek arasında ilk sırada tercih ettiklerini belirtmiştir.

  *a)* Bunlar arasından $40$ kişinin $18$'inin haberleri, $14$'ünün belgeseli ve $8$'inin tartışma programı izleme olasılığı nedir?
]

#sekil(id: "H7-S1", baslik: [Deneyin sonuçları: haber (H), belgesel (B) ve tartışma (T)], genislik: 65%)[
  #image("assets/tv-sonuclari.svg", width: 100%)
]

$ P(H) = 100/250, quad P(B) = 95/250, quad P(T) = 55/250, quad n = 40 $

$ P(X_1 = 18, X_2 = 14, X_3 = 8) = 40!/(18! 14! 8!) (100/250)^18 (95/250)^14 (55/250)^8 $

*b)* $40$ kişiden ortalama kaçının haberleri, belgeselleri ve tartışma programını izlemesini beklersiniz?

$ E(X_1) = 40 dot 100/250 = 16 $
$ E(X_2) = 40 dot 95/250 = 15","2 $
$ E(X_3) = 40 dot 55/250 = 8","8 $

Yaklaşık olarak sırasıyla $16$, $15$ ve $9$ kişi; toplam $40$ kişidir.

= Hipergeometrik Dağılım

// Kaynak s.75–77.
$N$ elemanın $N_1$ tanesi A türünden olsun. Yerine koymadan $n$ tane eleman seçilsin. Çıkan A türünden eleman sayısı $X$ olmak üzere $X$'in dağılımına *hipergeometrik dağılım* denir.

#ornek[
  Bir grupta $25$ erkek, $15$ kadın vardır. Bu gruptan $10$ kişilik örnek yerine koymadan seçilmektedir. $X$ rassal değişkeni seçilen kadın sayısı olmak üzere $X$'in dağılımına hipergeometrik dağılım denir.

  $X$: seçilen kadın sayısı.
  $ N_1 = 15, quad N - N_1 = 25, quad N = 40, quad n = 10 $
]

$ P(X = x) = cases((binom(N_1, x) binom(N - N_1, n - x))/binom(N, n)"," & x = 0"," 1"," dots"," n, 0"," & "diğer durumlarda") $
$ x <= N_1 <= N $

$ E(X) = n dot N_1/N $
$ V(X) = (N - n)/(N - 1) dot n dot N_1/N dot (N - N_1)/N $

== Top Seçimi Örneği

#ornek[
  Bir torbada bulunan $5$ topun $3$'ü kırmızı, $2$'si siyahtır. Yerine koymadan $2$ top seçiliyor. $X$ rassal değişkeni seçilen kırmızı top sayısı olmak üzere $X$'in olasılık fonksiyonunu yazınız.

  $X$: seçilen kırmızı top sayısı; $n = 2$ top seçiliyor.

  $ P(X = x) = cases((binom(3, x) binom(2, 2 - x))/binom(5, 2)"," & x = 0"," 1"," 2, 0"," & "diğer durumlarda") $
]

*a)* Toplardan birinin kırmızı, birinin siyah gelme olasılığı nedir?

*1. yol:*

$ K S + S K arrow.r.double 3/5 dot 2/4 + 2/5 dot 3/4 $

*2. yol:*

$ P(X = 1) = (binom(3, 1) binom(2, 1))/binom(5, 2) $

İki yol aynı sonucu verir.

*b)* Seçilen toplardan kaçının kırmızı olmasını beklersiniz?

$ E(X) = underbrace(2, n) dot underbrace(3/5, N_1 slash N) approx 1 $

#pagebreak()
== Lamba Paketi Örneği

#ornek[
  Bir firma ürettiği lambaları $10$'luk paketler halinde satmaktadır. Lambaları alacak müşteri, $10$'luk paketlerin birinden $3$ lamba seçecek; $3$'ü de kusursuz ise paketi satın alacaktır. Paketlerin %30'u $4$ kusurlu parçaya, %70'i ise $1$ kusurlu ürüne sahiptir. $X$ seçilen kusursuz ürün sayısı ise müşterinin ürünü satın alma olasılığı nedir?

  *a)* Seçimler yerine koymadan yapılmaktadır.
]

#sekil(id: "H7-S2", baslik: [Paket türlerine göre yerine koymadan seçim: hipergeometrik dağılım], genislik: 80%)[
  #image("assets/lamba-paketleri.svg", width: 100%)
]

$ P(X = 3 | A) = (binom(6, 3) binom(4, 0))/binom(10, 3) $
$ P(X = 3 | B) = (binom(9, 3) binom(1, 0))/binom(10, 3) $

Satın alma olasılığı, iki dalın katkılarının toplamıdır:

$ P(X = 3) = 0","30 dot (binom(6, 3) binom(4, 0))/binom(10, 3) + 0","70 dot (binom(9, 3) binom(1, 0))/binom(10, 3) $

*b)* Seçimler yerine koyarak yapılsın.

#sekil(id: "H7-S3", baslik: [Paket türlerine göre yerine koyarak seçim: binom dağılımı], genislik: 80%)[
  #image("assets/lamba-paketleri.svg", width: 100%)
]

$ P(X = 3 | A) = binom(3, 3) (6/10)^3 (4/10)^0 $
$ P(X = 3 | B) = binom(3, 3) (9/10)^3 (1/10)^0 $

Satın alma olasılığı, iki dalın katkılarının toplamıdır:

$ P(X = 3) = 0","30 dot binom(3, 3) (6/10)^3 (4/10)^0 + 0","70 dot binom(3, 3) (9/10)^3 (1/10)^0 $
]

#show: ders.with(hafta: 7)
#icerik
