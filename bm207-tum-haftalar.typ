// Bu dosya `notkit` tarafından üretilir; elle düzenleme.
#import "/_sablon/sablon.typ": ders
#import "/hafta-05/hafta-05.typ": icerik as hafta_05
#import "/hafta-06/hafta-06.typ": icerik as hafta_06
#import "/hafta-07/hafta-07.typ": icerik as hafta_07
#import "/hafta-10/hafta-10.typ": icerik as hafta_10
#import "/hafta-11/hafta-11.typ": icerik as hafta_11
#import "/hafta-13/hafta-13.typ": icerik as hafta_13
#import "/hafta-14/hafta-14.typ": icerik as hafta_14
#let eski_hafta(yol, n) = for i in range(1, n + 1) { page(margin: 0pt, header: none, footer: none, image(yol, page: i, width: 100%)) }
#show: ders.with(birlesik: true, kapak: false)

#eski_hafta("/hafta-01/hafta-01.pdf", 12)
#eski_hafta("/hafta-02/hafta-02.pdf", 7)
#eski_hafta("/hafta-03/hafta-03.pdf", 5)
#eski_hafta("/hafta-04/hafta-04.pdf", 6)
#hafta_05
#pagebreak()
#hafta_06
#pagebreak()
#hafta_07
#pagebreak()
#hafta_10
#pagebreak()
#hafta_11
#pagebreak()
#hafta_13
#pagebreak()
#hafta_14
