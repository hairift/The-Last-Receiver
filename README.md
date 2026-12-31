<p align="center"><img src="dok/logo.png" width="78" alt="Gagang telepon merah"></p>
<h1 align="center">The Last Receiver</h1>
<p align="center"><b>Kaliwungu, 17 November 1996</b></p>
<p align="center">
<a href="https://github.com/hairift/The-Last-Receiver/releases/tag/v2.1.0"><img alt="Versi 2.1.0" src="https://img.shields.io/badge/versi-2.1.0-a74236?style=flat-square"></a>
<img alt="Godot" src="https://img.shields.io/badge/Godot-4.5.1-334759?style=flat-square&logo=godotengine&logoColor=white">
<img alt="Windows x64" src="https://img.shields.io/badge/Windows-x64-222b34?style=flat-square">
<a href="LICENSE"><img alt="Kode MIT" src="https://img.shields.io/badge/kode-MIT-875b34?style=flat-square"></a>
</p>

![Menu utama The Last Receiver](dok/judul.png)

**Tujuh tahun setelah Sari menghilang, telepon umum di seberang jalan berdering.** Di ujung sambungan, adikmu minta dijemput dari rumah yang sudah lama kosong.

Ikuti suara dering, putar rekaman lama, dan telusuri rumah keluarga dari kamar atas hingga ruang bawah tanah. Saat listrik padam, pilih siapa yang akan kamu bawa pulang.

**[Unduh installer Windows x64](https://github.com/hairift/The-Last-Receiver/releases/download/v2.1.0/The-Last-Receiver-2.1.0-Setup.exe)** · [ZIP portabel](https://github.com/hairift/The-Last-Receiver/releases/download/v2.1.0/The-Last-Receiver-2.1.0-Portable.zip) · [Checksum SHA-256](https://github.com/hairift/The-Last-Receiver/releases/download/v2.1.0/SHA256SUMS.txt)

## Pembaruan 2.1

Bodi van kini terlihat dari kedua sisi jalan. Musik mengiringi penjelajahan dan berubah saat sosok mendekat. Atur **Musik** secara terpisah dari **Volume** di Pengaturan. Simpanan versi 2.0 tetap bisa dipakai. Pilih **Mulai baru** untuk mengikuti kisah Sari dari awal.

## Sebelum bermain

- Gim horor pendek, pemain tunggal, sudut pandang orang pertama. Teks dan menu dalam bahasa Indonesia. Percakapan disajikan sebagai teks.
- Eksplorasi jalan berkabut, van petugas, pekarangan dan tiga tingkat rumah. Ada tiga catatan tersembunyi serta tiga akhir. Baca semua catatan untuk membuka pilihan tersembunyi.
- Ingin menjelajah tanpa dikejar? Buka **Pengaturan**, pilih **Mode santai**, lalu tekan panah kanan. Ketiga akhir tetap tersedia.
- Gim ini mengandung kilatan cahaya, gangguan gambar dan suara mendadak. Mode santai hanya mematikan pengejaran.
- Mainkan secara luring di Windows x64 dengan dukungan OpenGL 3.3. Installer belum ditandatangani secara digital.

## Mulai bermain

1. Buka installer dan jalankan **The Last Receiver** dari Start. Jika memakai ZIP, ekstrak seluruh isinya. Biarkan TheLastReceiver.exe dan TheLastReceiver.pck dalam satu folder.
2. Gunakan headphone bila ada. Pilih **Mulai baru**, lalu dekati bilik bercahaya merah. Arahkan pandangan ke telepon dan tekan **E**.
3. Gunakan **J** untuk membaca petunjuk. Penunjuk layar menunjukkan arah lurus ke benda, sehingga kamu tetap perlu mencari pintu dan tangga.
4. Permainan menyimpan kemajuan saat tahap cerita berganti. **Lanjutkan** mengembalikanmu ke titik aman tahap itu. Memulai ulang cerita mempertahankan koleksi catatan dan akhir.

## Galeri

<details open>
<summary><b>Jalan dan rumah keluarga</b></summary>

![Jalan saat malam](dok/awal.png)
![Van petugas](dok/van.png)
![Bilik telepon](dok/bilik.png)
![Teras rumah](dok/rumah.png)
</details>

<details>
<summary><b>Menjelajahi rumah</b></summary>

![Ruang televisi](dok/ruang.png)
![Tangga menuju lantai atas](dok/tangga.png)
![Kamar di ujung lorong](dok/kamar.png)
![Panel listrik bawah tanah](dok/bawah.png)
</details>

<details>
<summary><b>Petunjuk dan antarmuka</b></summary>

![Panggilan](dok/cerita.png)
![Pemilih saluran](dok/saluran.png)
![Buku catatan](dok/jurnal.png)
![Jeda](dok/jeda.png)
![Pengaturan](dok/opsi.png)
</details>

<details>
<summary><b>Bocoran sosok yang menghuni rumah</b></summary>

![Sosok di lorong](dok/sosok.png)
</details>

## Kendali

| Aksi | Komputer | Stik dengan pemetaan Godot |
| --- | --- | --- |
| Berjalan | WASD | Analog kiri |
| Melihat | Mouse | Analog kanan |
| Berlari | Shift | Pemicu kanan |
| Interaksi dan pilihan | E, Enter atau klik kiri | Tombol bawah |
| Senter | F | Tombol kiri |
| Jurnal | J | Tombol atas |
| Navigasi menu | Panah atau mouse | D-pad |
| Saluran televisi | A dan D atau panah | D-pad kiri dan kanan |
| Jeda dan kembali | Esc | Start atau tombol kanan |
| Petunjuk lokasi | H | Buka jurnal |
| Layar penuh | F11 | Menu pengaturan |

Dukungan stik memakai perangkat pertama yang dikenali Godot. Pengujian perangkat fisik belum dilakukan.

## Untuk pengembang

Buka project.godot dengan **Godot 4.5.1 Standard** dan tekan F5 setelah impor selesai. Untuk ekspor Windows, pasang template ekspor Windows x64 versi yang sama, rcedit dan Inno Setup 6.

~~~powershell
godot --headless --import --verbose
godot --headless --script res://uji/rute.gd --quit-after 240
godot --headless --script res://uji/perilaku.gd --quit-after 480
godot --audio-driver Dummy --script res://uji/foto.gd --quit-after 150
.\rilis.ps1 -Godot godot -Rcedit rcedit -Iscc ISCC
~~~

Jika proses impor awal tertutup saat memuat font atau audio, ulangi perintah impor. Pastikan kedua uji menampilkan **LULUS** dan tidak ada kesalahan skrip. Uji foto membutuhkan layar grafis dan menulis ulang galeri. Hasil ekspor ada di build.

**[Rancangan, rumus, dan panduan rute](dok/RANCANGAN.md)** · [Kredit dan lisensi aset](KREDIT.md) · [Panduan singkat](Panduan.txt) · [Lisensi MIT](LICENSE)

