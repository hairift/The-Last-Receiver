<p align="center"><img src="dok/logo.png" width="92" alt="Ikon Kamikaze FPV"></p>

<h1 align="center">Kamikaze FPV</h1>
<p align="center"><b>Operasi SAR di Lembah Aruna</b></p>
<p align="center">
<a href="https://github.com/hairift/Kamikaze/releases/tag/v1.0.0"><img alt="Versi 1.0.0" src="https://img.shields.io/badge/versi-1.0.0-ffcd40?style=flat-square"></a>
<img alt="Godot 4.5.1" src="https://img.shields.io/badge/Godot-4.5.1-478cbf?logo=godotengine&logoColor=white&style=flat-square">
<img alt="Windows 64 bit" src="https://img.shields.io/badge/Windows-x64-16384a?style=flat-square">
<a href="LICENSE"><img alt="Lisensi MIT" src="https://img.shields.io/badge/kode-MIT-277a63?style=flat-square"></a>
</p>

![Menu utama dengan drone bantuan di atas jalan Lembah Aruna](dok/menu.png)

Badai memutus komunikasi relawan. Terbanglah menyusuri jalan industri, lewati menara pendingin dan sambungkan **sembilan pos**. Setelah pos keenam, berbaliklah menuju kamp awal. Waktu terbaik tersimpan di komputer.

**[Unduh installer Windows x64](https://github.com/hairift/Kamikaze/releases/download/v1.0.0/Kamikaze-FPV-1.0.0-Setup.exe)** · [Versi portabel](https://github.com/hairift/Kamikaze/releases/download/v1.0.0/Kamikaze-FPV-1.0.0-Portable.zip) · [Checksum SHA-256](https://github.com/hairift/Kamikaze/releases/download/v1.0.0/SHA256SUMS.txt)

## Terbang pertama

1. Jalankan installer lalu buka **Kamikaze FPV** dari Start. Untuk versi portabel, ekstrak seluruh ZIP terlebih dahulu. Biarkan Kamikaze.exe dan Kamikaze.pck berdampingan.
2. Pilih **Misi bantuan**. Tahan W, lalu lepas sekitar 6 meter sebelum penanda agar drone sempat melambat.
3. Jaga jarak kurang dari 5 meter dari pusat pos dengan laju di bawah 4 meter per detik selama 1,2 detik. Lingkaran putih menunjukkan kemajuan. Jika keluar, hitungan pos itu diulang.
4. Ikuti penanda berikutnya. Benturan keras menambah 3 detik. Pilih **Terbang bebas** untuk mencoba kamera, menjelajahi hutan atau melihat lalu lintas tanpa penalti.

Game ini menggunakan gerak arkade dengan bantuan melayang. Seluruh lingkungan dan tugas bersifat fiktif. Tidak ada fungsi tempur, koneksi ke drone fisik atau model aerodinamika tervalidasi. Dibutuhkan Windows x64 dan dukungan OpenGL 3.3. Berkas Windows belum ditandatangani secara digital.

## Galeri

<details open>
<summary><b>Kokpit FPV dan terbang bebas</b></summary>

![Pos pertama dari kamera FPV](dok/fpv.png)
![Kamera luar di kamp bantuan](dok/bebas.png)
![Terbang saat senja](dok/senja.png)
</details>

<details>
<summary><b>Menu, panduan dan pengendali HP</b></summary>

![Halaman utama](dok/menu.png)
![Panduan kendali](dok/panduan.png)
![Halaman QR dengan alamat contoh](dok/hp.png)

QR ini memakai alamat contoh. Pindai kode yang muncul di komputer saat bermain.
</details>

<details>
<summary><b>Jeda, hasil misi dan tentang game</b></summary>

![Jeda](dok/jeda.png)
![Hasil simulasi pengujian](dok/selesai.png)
![Tentang Kamikaze](dok/tentang.png)
</details>

## Kendali

| Aksi | Keyboard | Stik dengan pemetaan PlayStation | HP |
| --- | --- | --- | --- |
| Maju, mundur, geser | W S A D | Analog kanan | Stik kanan |
| Naik dan turun | Spasi dan Shift | Analog kiri vertikal | Stik kiri vertikal |
| Putar pandangan | Q dan E | Analog kiri horizontal | Stik kiri horizontal |
| Pilih dan kembali | Enter dan Esc | Silang dan bulat | Mulai untuk misi |
| Ganti kamera | C | Kotak | Kamera |
| Ulang | R | Segitiga | Ulang |
| Jeda | Esc atau P | Start | Jeda |
| Ganti cahaya | T | L1 | Lewat komputer |
| Panel QR | H | R1 | Pindai layar |
| Pilih menu | Panah atas dan bawah atau klik | D-pad vertikal | Lewat komputer |
| Volume | Panah kiri dan kanan | D-pad horizontal | Lewat komputer |
| Panduan dan layar penuh | F1 dan F11 | Panduan melalui menu | Lewat komputer |

Stik pertama yang dikenali Godot digunakan. PS3 dan PS4 bergantung pada pemetaan dan driver Windows. Uji tombol dilakukan dengan input sintetis. Perangkat fisik belum diuji.

### HP dan QR

Hubungkan PC dan HP ke Wi-Fi pribadi yang sama. Tekan **H**. Jika PC punya beberapa alamat, pilih adaptor Wi-Fi dengan tombol kiri dan kanan. Pindai QR dengan kamera HP. Pilih **Mulai** di HP, lalu gunakan kedua ibu jari. Tekan H dan Backspace untuk menutup sesi. Esc hanya menyembunyikan panel.

Game menyajikan halaman lokal lewat HTTP pada port TCP 8793, tanpa enkripsi. Gunakan jaringan tepercaya dan jangan bagikan QR. Bila tidak tersambung, periksa izin firewall untuk jaringan privat, alamat adaptor dan isolasi klien Wi-Fi. Input HP kembali netral jika tidak ada paket selama 350 milidetik.

Jika kamera hanya menyalin tautan, buka **[Kendali HP di Vercel](https://kamikaze-fpv-hairift.vercel.app)** dan tempel tautan QR. Halaman publik memeriksa format alamat di HP, lalu membuka stik dari game melalui Wi-Fi. Konfigurasi opsional dijelaskan di [rancangan](dok/RANCANGAN.md). Rilis ini menggunakan koneksi lokal langsung. Situs publik tidak diperlukan.

## Pengembangan

Buka project.godot di Godot 4.5.1 Standard dan jalankan dengan F5. Untuk membuat rilis, pasang template ekspor Windows yang sesuai, rcedit dan Inno Setup 6. Sesuaikan lokasi executable bila belum ada di PATH.

~~~powershell
godot --headless --import --verbose
godot --headless --script res://uji/kendali.gd --quit-after 600
godot --audio-driver Dummy --script res://uji/pratinjau.gd --quit-after 220
.\rilis.ps1 -Godot godot -Rcedit rcedit -Iscc ISCC
~~~

Jika impor pertama terhenti saat memuat font, ulangi perintah impor di atas. Uji kedua memerlukan layar grafis dan menulis ulang PNG galeri. Hasil ekspor ada di folder build. Rekor dan volume tersimpan di `%APPDATA%\Godot\app_userdata\Kamikaze FPV\pilot.cfg`.

**[Rancangan, rumus dan skenario uji](dok/RANCANGAN.md)** · **[Panduan ringkas](Panduan.txt)** · **[Kredit aset](KREDIT.md)**

Hak cipta 2026 hairift. Kode game dan halaman kendali memakai [lisensi MIT](LICENSE). Lisensi aset, pustaka dan mesin tercantum dalam kredit.

