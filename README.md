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
atau tidak. Legalitas dan kepatuhan web scraping bergantung pada
yurisdiksi, ketentuan penggunaan situs, hak cipta, perlindungan data,
serta cara dan tujuan data digunakan. Informasi yang dapat diakses
publik tidak secara otomatis berarti bebas untuk dikumpulkan, disimpan,
didistribusikan, atau digunakan kembali tanpa batas.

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
