Tutorial Web Scrapping dan Teks Mining
================
Muhammad I. Lubis (<ilubis85@gmail.com>)

<!-- README.md is generated from README.Rmd. Please edit that file -->

<!-- badges: start -->

<!-- badges: end -->

## I. Apa itu web scrapping

Berdasarkan halaman
[Wikipedia](https://en.wikipedia.org/wiki/Web_scraping), web scraping
merujuk pada proses ekstraksi data secara otomatis dari situs web.
Dengan menggunakan beberapa baris *scripts* web scraping memungkinkan
pengguna untuk mengambil dan menguraikan halaman HTML atau data
terstruktur lainnya dari situs web, serta mengekstrak informasi yang
diinginkan. Dengan web scraping, pengguna dapat mengumpulkan data dari
berbagai halaman web, mengubahnya ke dalam format yang lebih
terstruktur, dan kemudian melakukan analisis atau menggunakan data
tersebut untuk berbagai tujuan.

## II. Apa tujuan atau kegunaan dari web scraping?

Web scraping adalah proses ekstraksi data dari situs web. Setelah data
dikumpulkan melalui web scraping, data tersebut dapat dianalisis dalam
berbagai cara tergantung pada jenis data dan tujuan analisis. Berikut
adalah beberapa jenis analisis umum yang dapat dilakukan menggunakan
data web scraping:

1.  Analisis Sentimen: Web scraping dapat digunakan untuk mengumpulkan
    data dari platform media sosial, situs ulasan, atau artikel berita,
    yang kemudian dapat dianalisis untuk menentukan sentimen terhadap
    produk, merek, atau topik tertentu. Teknik analisis sentimen dapat
    membantu mengidentifikasi sentimen positif, negatif, atau netral
    yang terungkap dalam data yang di-scraper.

2.  Riset Pasar: Web scraping dapat digunakan untuk mengumpulkan data
    tentang harga, fitur produk, ulasan pelanggan, atau informasi
    pesaing dari situs e-commerce. Data ini dapat digunakan untuk tujuan
    riset pasar seperti pemantauan harga, analisis tren, atau
    mengidentifikasi kesenjangan di pasar.

3.  Analisis Konten: Web scraping dapat digunakan untuk mengekstraksi
    data teks dari situs web, seperti artikel berita, pos blog, atau
    diskusi forum. Data ini dapat dianalisis menggunakan teknik seperti
    pemrosesan bahasa alami (natural language processing/NLP) untuk
    mengidentifikasi pola, topik, atau kata kunci yang menarik. Analisis
    konten dapat digunakan untuk tujuan riset, pemantauan tren, atau
    memahami pendapat pelanggan.

4.  Analisis Jaringan Sosial: Web scraping dapat digunakan untuk
    mengumpulkan data dari platform media sosial atau komunitas online.
    Data ini dapat digunakan untuk analisis jaringan sosial, yang
    melibatkan pemeriksaan hubungan antara individu, kelompok, atau
    organisasi. Analisis jaringan sosial dapat memberikan wawasan
    tentang aliran informasi, pengaruh, atau dinamika komunitas.

5.  Visualisasi Data: Data hasil web scraping dapat divisualisasikan
    menggunakan berbagai alat dan teknik. Visualisasi dapat membantu
    mengidentifikasi pola, tren, atau anomali dalam data. Representasi
    visual seperti grafik, diagram, atau peta dapat memudahkan
    interpretasi dan komunikasi wawasan yang diperoleh dari data yang
    di-scraper.

6.  Pembelajaran Mesin dan Pemodelan Prediktif: Data hasil web scraping
    dapat menjadi sumber daya berharga untuk melatih model pembelajaran
    mesin atau membangun model prediktif. Dengan mengumpulkan jumlah
    data yang besar, termasuk fitur-fitur yang menarik, web scraping
    memungkinkan pengembangan model yang dapat memprediksi hasil,
    mengklasifikasikan data, atau memberikan rekomendasi.

7.  Analisis Kompetitif: Web scraping dapat digunakan untuk mengumpulkan
    data tentang situs web pesaing, daftar produk, informasi harga, atau
    strategi pemasaran. Data ini dapat memberikan wawasan tentang posisi
    pasar, penawaran pesaing, atau strategi penetapan harga, membantu
    bisnis membuat keputusan yang terinformasi dan mendapatkan
    keunggulan kompetitif.

Itulah beberapa contoh jenis analisis yang dapat dilakukan menggunakan
data web scraping. Kemungkinannya sangat luas, dan teknik analisis yang
digunakan secara spesifik

## III. Apakah web scraping legal?

Pertanyaan yang sering muncul adalah apakah kegiatan web scraping legal
atau tidak?

Jawabannya adalah :

**Legalitas dan kepatuhan web scraping bergantung pada yurisdiksi,
ketentuan penggunaan situs, hak cipta, perlindungan data, serta cara dan
tujuan data digunakan. Informasi yang dapat diakses publik tidak secara
otomatis berarti bebas untuk dikumpulkan, disimpan, didistribusikan,
atau digunakan kembali tanpa batas**.

Jadi cek kembali apa yang akan Anda scrapping, pastikan prosesnya
Halalan Thoyyiban :)

<div class="figure" style="text-align: center">

<img src="docs/Webscraping_legal.jpg" alt="Mitos terkait web scraping" width="70%" />
<p class="caption">

Mitos terkait web scraping
</p>

</div>

## IV. Bagaimana melakukan web scrapping

Web scraping dapat dilakukan melalui dua tahap: pertama, mencari dan
mengumpulkan alamat website, dan kedua, melakukan ekstraksi informasi
yang dibutuhkan dengan membangun kode atau skrip. Jika Anda menggunakan
R, Anda dapat menggunakan library **rvest** untuk melakukan ekstraksi
data. Sebagai contoh, kita akan melakukan scraping informasi dari
artikel online terkait konflik antara manusia dan harimau (KMH).

#### a. Kumpulkan beberapa artikel online untuk di-scraping

Konflik manusia dan harimau (KMH) menunjukkan tren peningkatan dalam
beberapa tahun terakhir. Saat ini, data terkait sebaran lokasi konflik
antara manusia dan harimau tidak tersedia secara umum, padahal informasi
tersebut sangat penting untuk mitigasi dan pengendalian konflik guna
meminimalkan dampak negatif terhadap manusia dan satwa liar.

Salah satu sumber informasi publik terkait KMH dapat diakses melalui
berita atau artikel online. Tutorial web scraping ini akan mencoba
mengekstrak informasi konflik melalui media online. Kita akan
menggunakan link berikut ini sebagai contoh

“<https://www.detik.com/sumut/berita/d-7830139/terkam-warga-hingga-tewas-harimau-di-riau-masuk-perangkap-bbksda>”

Untuk melakukan web scraping pada halaman tersebut, kita akan
mengekstraksi informasi yang dibutuhkan, seperti judul artikel, tanggal
publikasi, dan isi artikel.

#### b. Gunakan SelectorGadget untuk mengetahui kode lokasi beberapa informasi

SelectorGadget adalah salah satu ekstensi untuk web browser Chrome yang
sangat berguna dalam menentukan kode atau lokasi dari informasi yang
ingin diekstrak. Ini memungkinkan Anda dengan mudah memilih elemen HTML
yang ingin Anda tuju untuk scraping, seperti tanggal publikasi, penulis
artikel, atau isi tulisan. Penting untuk diingat bahwa setiap website,
bahkan setiap halaman dalam satu website, mungkin memiliki kode dan
lokasi yang berbeda-beda.

**Berikut adalah langkah-langkah penggunaan SelectorGadget:**

1.  Buka halaman web yang ingin Anda scrape di browser Chrome.
2.  Install ekstensi SelectorGadget dari Chrome Web Store.
3.  Setelah ekstensi terpasang, klik ikon SelectorGadget di toolbar
    Chrome (ikon berbentuk cangkul).
4.  Saat mode SelectorGadget aktif, elemen yang Anda arahkan dengan
    kursor akan diberi penyorotan.
5.  Klik pada elemen yang ingin Anda pilih. SelectorGadget akan mencoba
    memilih elemen tersebut bersama dengan kode selektornya.
6.  Jika elemen yang dipilih tidak sesuai atau tidak akurat, klik lagi
    pada elemen lain untuk memperbaikinya. Anda dapat mengklik beberapa
    elemen untuk memilih area yang tepat.
7.  Setelah Anda puas dengan pemilihan elemen, Anda dapat melihat kode
    selektor di bagian atas jendela SelectorGadget. Anda dapat menyalin
    dan menggunakan kode tersebut dalam skrip web scraping Anda.
8.  Ulangi langkah-langkah di atas untuk setiap informasi yang ingin
    Anda ekstrak, seperti tanggal, penulis, atau isi tulisan.

Dengan menggunakan SelectorGadget, Anda dapat dengan mudah mengetahui
kode atau lokasi elemen-elemen yang ingin Anda scrape pada halaman web
yang dituju, seperti contoh pada gambar berikut.

<div class="figure" style="text-align: center">

<img src="docs/SelectorGadget_ss.png" alt="Membedah website dengan SelectorGadget" width="100%" />
<p class="caption">

Membedah website dengan SelectorGadget
</p>

</div>

#### c. Instal program R dan R studio serta library yang diperlukan untuk web craping

1.  Instal R: Unduh dan instal R dari situs
    [resmi](https://www.r-project.org/). Pilih versi yang sesuai untuk
    sistem operasi Anda (Windows, macOS, Linux) dan ikuti petunjuk
    instalasi.

2.  Instal RStudio (Opsional, tetapi Direkomendasikan): RStudio adalah
    lingkungan pengembangan terpadu (IDE) untuk R yang menyediakan
    *interface* yang lebih ramah pengguna dan fitur tambahan. Sangat
    disarankan untuk bekerja dengan R. Unduh dan instal RStudio dari
    situs [resmi](https://www.rstudio.com/products/rstudio/download/).
    Pilih versi gratis (RStudio Desktop) yang sesuai untuk sistem
    operasi Anda dan ikuti petunjuk instalasi.

3.  Instal *library* atau *package* yang diperlukan: Web scraping dalam
    R umumnya membutuhkan beberapa paket. Buka R atau RStudio dan instal
    paket yang diperlukan dengan menjalankan perintah berikut:

``` r
library(rvest) # Untuk web scraping
library(tidyverse) # Untuk pipe line dan manipulasi data
library(httr2) # Untuk mengelola data http
library(WebscrapingR) # Untuk menggunakan fungsi scrapper
```

Dengan demikian, Anda dapat mulai menulis dan menjalankan kode web
scraping menggunakan paket yang telah diinstal

##### i. Menulis kode sederhana untuk melakukan web scraping dari satu halaman situs

Dengan menggunakan *selectorGadget*, kita dapat mengetahui kode website
yang dituju terkait lokasi **tanggal artikel terbit**, **judul artikel**
dan **isi artikel** :

``` r
# Membaca alamat website
myurl <- "https://www.detik.com/sumut/berita/d-7830139/terkam-warga-hingga-tewas-harimau-di-riau-masuk-perangkap-bbksda"

# Menyertakan user-agent yang menyerupai browser nyata
page <- rvest::read_html(httr::GET(myurl,httr::add_headers("User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36")))

# Membaca tanggal terbit artikel
tanggal <- page %>% # Membaca alamat website
  rvest::html_element(".detail__date") %>% # Membaca kode tanggal
  rvest::html_text2() # Mengubah ke dalam bentuk text

tanggal
#> [1] "Selasa, 18 Mar 2025 23:00 WIB"

# Membaca judul artikel
judul <- page %>% # Membaca alamat website
  rvest::html_element(".detail__title") %>% # Membaca kode judul artikel
  rvest::html_text2() # Mengubah ke dalam format text

judul
#> [1] "Terkam Warga hingga Tewas, Harimau di Riau Masuk Perangkap BBKSDA"

# Membaca isi artikel
berita <- page %>% # Membaca alamat website
  rvest::html_elements("p") %>% # Membaca kode isi berita artikel
  rvest::html_text2() %>% # Mengubah ke dalam format text
  {gsub('[\r\n\t\"]', '',.)} # Menghilangkan karakter yang tidak perlu

head(berita, 5) # Hanya menampilkan 5 kalimat pertama
#> [1] "Seekor harimau Sumatera berhasil masuk perangkap yang dipasang petugas BBKSDA Riau. Satwa dilindungi itu ditangkap setelah menerkam warga hingga tewas."                                                                 
#> [2] "Kepala Balai BKSDA Riau Genman Suhefti Hasibuan mengatakan korban diterkam di Pelalawan. Korban adalah pekerja berusia 50 tahun bernama Yafao Zebua."                                                                    
#> [3] "Konflik satwa Harimau Sumatera atau Panthera tigris sumatrae menyebabkan korban meninggal satu orang. Korban ini pekerja perawatan, kata Genman, Selasa (18/3/2025)."                                                    
#> [4] " SCROLL TO CONTINUE WITH CONTENT"                                                                                                                                                                                        
#> [5] "BBKSDA Riau yang menerima laporan dari perusahaan langsung koordinasi dengan mengambil langkah penanggulangan demi mendapatkan informasi secara lengkap. Korban tewas akibat luka cakaran bagian kepala, leher dan paha."
```

Pada tutorial ini, sebuah fungsi atau sintaks dibuat untuk mempermudah
melakukan webscrapping dengan hanya satu baris kode saja seperti
berikut. Pengguna hanya perlu merubah kodel selector hasil dari
penggunaan selector gadget di webbrowser

``` r
# Gunakan dengan builtin function
data <- WebscrapingR::scrape_url(url = myurl, media = "Detik.com",
                                 title_selector = ".detail__title",
                                 date_selector = ".detail__date",
                                 text_selector = "p")
data
#> # A tibble: 1 × 5
#>   media     url                                                title date  text 
#>   <chr>     <chr>                                              <chr> <chr> <chr>
#> 1 Detik.com https://www.detik.com/sumut/berita/d-7830139/terk… Terk… Sela… "See…
```

*Saat melakukan web scraping pada isi berita, seringkali kita menemui
tautan-tautan yang tidak terkait dengan konten berita tersebut.
**Menghapus tautan-tautan semacam itu bisa menjadi tantangan dalam web
scraping**. Sebab, tautan-tautan tersebut dapat memiliki pola atau
karakteristik yang berbeda-beda, sehingga menghapusnya secara otomatis
menjadi sulit*.

##### ii. Menulis kode untuk web scraping pada beberapa halaman situs dari website yang sama

Dalam banyak kasus, penulisan kode web scraping untuk satu website akan
serupa untuk semua halaman web yang ingin Anda scrape. Ini disebabkan
oleh keseragaman struktur dan format halaman web yang konsisten di
seluruh situs tersebut. Untuk melakukan web scraping dari beberapa
halaman dalam satu website yang sama, Anda hanya perlu melakukan looping
atau pengulangan untuk mengulangi langkah-langkah sebelumnya untuk
setiap halaman.

Contohnya kita akan melakukan webscraping dari dua halaman yang berasal
dari website yang sama.

``` r
# Untuk lebih dari satu url
myurls <- c(
  "https://www.detik.com/sumut/berita/d-7830139/terkam-warga-hingga-tewas-harimau-di-riau-masuk-perangkap-bbksda",
  "https://www.detik.com/sumut/berita/d-8572557/2-orang-tewas-diterkam-harimau-di-pelalawan-ini-kata-bbksda-riau",
  "https://news.detik.com/berita/d-4627423/harimau-sumatera-yang-resahkan-warga-ditangkap-di-padang-lawas-sumut"
)
```

Secara sederhana, pengambilan informasi dari beberapa berita bisa
dilakukan melalui proses iterasi yang dikenal dengan looping. Ada
beberapa cara menggunakan iterasi, salah satunya yang paling sederhana
menggunakan *loop{}*

``` r
# Gunakan looping
# Beri penjelasan tentang looping
# Buatkan objek untuk hasil/output
hasil <- list()

# Gunakan looping
for (i in seq_along(myurls)) {
  cat("Scraping URL", i, "dari", length(myurls), "\n")
  
  # Copy hasil
  hasil[[i]] <- WebscrapingR::scrape_url(url = myurls[i], media = "Detik",
                                         title_selector = ".detail__title",
                                         date_selector = ".detail__date",
                                         text_selector = "p")
  # Beri jeda antar ekstraksi
  Sys.sleep(2)
}
#> Scraping URL 1 dari 3 
#> Scraping URL 2 dari 3 
#> Scraping URL 3 dari 3

hasil_multiscrap <- dplyr::bind_rows(hasil)

# Simpan dalam file csv
write.csv(hasil_multiscrap, "docs/multinews.csv")

# Lihat hasilnya
hasil_multiscrap
#> # A tibble: 3 × 5
#>   media url                                                    title date  text 
#>   <chr> <chr>                                                  <chr> <chr> <chr>
#> 1 Detik https://www.detik.com/sumut/berita/d-7830139/terkam-w… Terk… Sela… "See…
#> 2 Detik https://www.detik.com/sumut/berita/d-8572557/2-orang-… 2 Or… Seni… "Dua…
#> 3 Detik https://news.detik.com/berita/d-4627423/harimau-sumat… Hari… Rabu… "\r …
```

##### iii. Pembersihan data hasil web scraping

Data yang dikumpulkan melalui web scraping perlu melalui proses
pembersihan sebelum analisis lebih lanjut. Pembersihan ini melibatkan
penghapusan karakter khusus seperti hashtag atau simbol yang tidak
diinginkan, normalisasi teks seperti mengubah semua huruf menjadi huruf
kecil yang konsisten atau mengembalikan kata-kata ke bentuk dasar,
penghapusan data duplikat, validasi data, penghapusan spasi, dan
penghapusan kata-kata umum yang tidak memberikan makna jika digunakan
sendiri, seperti ‘dan’, ‘atau’, ‘dari’, ‘ke’, dan lainnya. Daftar
*stopwords* untuk bahasa Indonesia dapat di download pada [link github
ini](https://github.com/masdevid/ID-Stopwords)

Tahapan selanjutnya adalah membersihkan data hasil web scraping,
terutama pada bagian isi berita di mana informasi yang akan dianalisis
terdapat.

``` r
# Bersihkan teks
# Menggabungkan isi berita (otomatis aman meskipun ada NA)
teks_kotor <- paste(data$text, collapse = " ")

# Mengubah ke huruf kecil
teks_bersih <- tolower(teks_kotor)

# Menghapus tanda baca
teks_bersih <- gsub("[[:punct:]]", " ", teks_bersih)

# Menghapus angka
teks_bersih <- gsub("\\d+", " ", teks_bersih)

# Menghapus spasi berlebih
teks_bersih <- gsub("\\s+", " ", teks_bersih)
teks_bersih <- trimws(teks_bersih)

# Memanggil stopwords Indonesia
stopwords_id <- readLines("docs/id.stopwords.02.01.2016.txt", warn = FALSE)

# Memisahkan teks menjadi vektor kata
kata <- unlist(strsplit(teks_bersih, "\\s+"))

# Menghapus stopwords
kata_bersih <- kata[!kata %in% stopwords_id]

# Menggabungkan kembali menjadi teks panjang
teks_bersih <- paste(kata_bersih, collapse = " ")

# Hasil akhir
teks_bersih
#> [1] "seekor harimau sumatera berhasil masuk perangkap dipasang petugas bbksda riau satwa dilindungi ditangkap menerkam warga tewas kepala balai bksda riau genman suhefti hasibuan korban diterkam pelalawan korban pekerja berusia bernama yafao zebua konflik satwa harimau sumatera panthera tigris sumatrae menyebabkan korban meninggal orang korban pekerja perawatan genman selasa scroll to continue with content bbksda riau menerima laporan perusahaan langsung koordinasi mengambil langkah penanggulangan informasi lengkap korban tewas akibat luka cakaran kepala leher paha korban mengalami luka cakaran kepala leher daging paha kanan maret balai ksda riau menurunkan unit penyelamatan satwa ups genman tim diturunkan kajian upaya penanggulangan memasang boxtrap camera trap boxtrap dipasang unit lokasi tkp lokasi camp pekerja lokasi jalur lintasan harimau berdasarkan jejak ditemukan pemasangan boxtrap lokasi sosialisasi pekerja setelahnya maret harimau sumatera ditemukan masuk kandang jebak dipasang lokasi tkp tim evakuasi camp pekerja kendaraan air dilanjutkan evakuasi kandang habituasi evakuasi kandang habituasi perlakukan pelepasliaran alam tindakan pencegahan bbksda riau meningkatkan patroli area rawan konflik edukasi masyarakat bertindak bilamana bertemu satwa harimau sumatera genman mendorong penerapan sistem peringatan wilayah berbatasan habitat satwa liar kerjasama kuat pemerintah masyarakat terkait diharapkan upaya konservasi harimau sumatera berjalan mengancam keselamatan manusia kelestarian satwa liar menyukai artikel artikel disimpan"
```

## V. Beberapa contoh analisis data yang dapat dilakukan dengan menggunakan web scraping

### a. Frequensi kata

Dari data yang sudah bersih, kita akan menghitung seberapa sering suatu
kata muncul di dalam teks tersebut.

``` r
# Memisahkan teks menjadi vektor kata yang valid
teks <- unlist(strsplit(teks_bersih, "\\s+"))

# Menghapus kata kosong (jika ada)
teks <- teks[nchar(teks) > 0]

# Menghitung frekuensi
frekuensi_kata <- table(teks)

# Mengurutkan berdasarkan frekuensi menurun
frekuensi_terurut <- sort(frekuensi_kata, decreasing = TRUE)

# Menampilkan 10 kata paling sering
kata_teratas <- head(frekuensi_terurut, 10)
kata_teratas
#> teks
#>  harimau   korban    satwa   lokasi  pekerja     riau sumatera   genman 
#>        6        6        6        5        5        5        5        4 
#>   bbksda  boxtrap 
#>        3        3

# Konversi ke dataframe
kata_terbanyak <- as.data.frame(kata_teratas)
colnames(kata_terbanyak) <- c("Kata", "Frekuensi")

kata_terbanyak
#>        Kata Frekuensi
#> 1   harimau         6
#> 2    korban         6
#> 3     satwa         6
#> 4    lokasi         5
#> 5   pekerja         5
#> 6      riau         5
#> 7  sumatera         5
#> 8    genman         4
#> 9    bbksda         3
#> 10  boxtrap         3
```

Selanjutnya, kita bisa melakukan visualisasi plot untuk melihat kata
yang paling sering muncul dalam teks.

``` r
# Visualisasi 10 kata dengan frekuensi tertinggi
barplot(
  kata_terbanyak$Frekuensi,
  names.arg = kata_terbanyak$Kata,
  col = "skyblue",
  las = 2,                     # Rotasi label agar tegak
  cex.names = 0.8,             # Ukuran label agar muat
  main = "Kata dengan Frekuensi Tertinggi",
  ylab = "Frekuensi",
  xlab = "Kata"
)
```

<img src="man/figures/README-unnamed-chunk-10-1.png" alt="" width="100%" />
\### b. Word cloud Anda juga dapat membuat word cloud atau awan kata
untuk memvisualisasikan atau memperlihatkan frequensi kemunculan
kata-kata dalam suatu teks dengan cara yang menarik dan mudah dipahami.

``` r
# Memuat library yang diperlukan
library(wordcloud)
#> Loading required package: RColorBrewer
library(RColorBrewer)

# Membuat word cloud
wordcloud(
  words = kata_terbanyak$Kata,
  freq = kata_terbanyak$Frekuensi,
  scale = c(5, 0.5),
  min.freq = 1,
  max.words = 200,
  random.order = FALSE,
  colors = brewer.pal(8, "Dark2"),
  rot.per = 0.35
)
#> Warning in wordcloud(words = kata_terbanyak$Kata, freq =
#> kata_terbanyak$Frekuensi, : genman could not be fit on page. It will not be
#> plotted.
#> Warning in wordcloud(words = kata_terbanyak$Kata, freq =
#> kata_terbanyak$Frekuensi, : bbksda could not be fit on page. It will not be
#> plotted.
```

<img src="man/figures/README-unnamed-chunk-11-1.png" alt="" width="100%" />
\### c. Analisis sentimen Contoh analisis selanjutnya adalah analisis
sentimen yang bertujuan untuk mengidentifikasi sentimen atau nada
emosional yang dapat berupa sentimen positif, negatif, atau netral yang
terungkap dalam teks yang telah di-scrape.

``` r
# Analisis Sentimen
# Memuat library
library(sentimentr)

# Memecah teks menjadi kalimat
teks_kalimat <- get_sentences(teks_bersih)

# Analisis sentimen
sentiment_scores <- sentiment(teks_kalimat)

# Menampilkan hasil
print(sentiment_scores)
#> Key: <element_id, sentence_id>
#>    element_id sentence_id word_count   sentiment
#>         <int>       <int>      <int>       <num>
#> 1:          1           1        196 -0.06428571
```

Skor hasil analisis sentimen mencerminkan polaritas sentimen teks,
menunjukkan apakah teks memiliki sentimen positif atau negatif. Skor
tersebut umumnya berupa nilai numerik yang berkisar antara nilai negatif
dan nilai positif. Berikut ini interpretasi umum skor sentimen:

Sentimen Positif: Jika skor sentimen mendekati 1 atau bernilai positif,
itu menunjukkan bahwa teks memiliki sentimen positif. Semakin tinggi
skornya, semakin kuat sentimen positifnya.

Sentimen Negatif: Jika skor sentimen mendekati -1 atau bernilai negatif,
itu menunjukkan bahwa teks memiliki sentimen negatif. Semakin rendah
skornya, semakin kuat sentimen negatifnya.

Sentimen Netral: Jika skor sentimen mendekati 0, itu mengindikasikan
bahwa teks netral dan tidak memiliki sentimen positif atau negatif yang
kuat.

Perlu diingat bahwa berbagai pustaka atau model analisis sentimen
mungkin menggunakan skala atau metode penilaian yang berbeda. Oleh
karena itu, disarankan untuk merujuk pada dokumentasi atau panduan
khusus dari pustaka atau model analisis sentimen yang Anda gunakan untuk
interpretasi yang lebih akurat terkait skor sentimen.

Selain itu, analisis sentimen tidak selalu sempurna dan dapat memiliki
keterbatasan, terutama ketika menangani teks yang nuansanya atau
bergantung pada konteks. Selalu merupakan praktik yang baik untuk
meninjau hasilnya dan mempertimbangkan konteks yang lebih luas serta
pengetahuan domain saat menginterpretasikan skor analisis sentimen.

### d. Analisis konten

Analisis konten juga dapat dilakukan pada teks yang sudah di scraping
yang bertujuan untuk memeriksa isi teks atau mengektrak informasi yang
dibutuhkan. Contohnya informasi produk, harga, lokasi, ulasan, dan
opini. Dalam konteks konservasi KEHATI, analisis konten bisa membantu
dalam mengumpulkan data seperti lokasi terjadinya konflik manusia dan
harimau sebagai bahan untuk mitigasi konflik. Sebagai contoh, kita akan
melakukan ekstraksi lokasi dimana konflik terjadi.

Pertama kali kita perlu membuat dataframe yang berisi dua suku kata dari
konten berita yang diekstrak

``` r
# Analisis konten
library(dplyr)
library(tidyr)
library(tidytext)
library(stringdist)
#> 
#> Attaching package: 'stringdist'
#> The following object is masked from 'package:tidyr':
#> 
#>     extract

# Konversi teks menjadi data frame
df <- data.frame(text = teks_bersih[1])

# Tokenisasi menjadi n-gram 1–2
teks_suku_kata <- df %>% 
  unnest_tokens(term, text, token = "ngrams", n = 1) %>% 
  distinct()

head(teks_suku_kata, 10)
#>         term
#> 1     seekor
#> 2    harimau
#> 3   sumatera
#> 4   berhasil
#> 5      masuk
#> 6  perangkap
#> 7   dipasang
#> 8    petugas
#> 9     bbksda
#> 10      riau
```

Setelah itu, kita perlu membuat keywords yang berisi kata yang ingin
dicari pada teks. Lalu mencari keywords yang dibuat pada list data yang
berisi satu suku kata sebelumnya.

``` r
# Ekstraksi teks
list_teks <- c('tewas', 'mati', 'meninggal')

ekstrak_teks <- tidyr::crossing(teks_suku_kata, list_teks ) %>% 
  mutate(kesamaan = stringsim(term, list_teks)) %>% 
  filter(kesamaan >= 0.8)

ekstrak_teks
#> # A tibble: 2 × 3
#>   term      list_teks kesamaan
#>   <chr>     <chr>        <dbl>
#> 1 meninggal meninggal        1
#> 2 tewas     tewas            1
```

Beberapa contoh di atas tentunya merupakan contoh sederhana karena untuk
mendapatkan informasi yang lebih terperinci dan akurat dari artikel yang
tidak terstruktur, diperlukan analisis dan proses yang lebih kompleks.
Beragam tantangan juga muncul, seperti ketidakkonsistenan unit (cth:
seribu, 1000, 1K), kesalahan penulisan nama tempat oleh penulis artikel
(Tapaktuan menjadi Tapak tuan), dan gangguan dari tautan-tautan yang
terekam saat web-scraping.

Namun, secara umum, dengan melakukan web scraping dan teks mining, Anda
dapat memperoleh data dan informasi penting tanpa harus pergi ke
lapangan atau mengeluarkan biaya tambahan selain biaya listrik dan
internet :)
