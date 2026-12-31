# Rancangan Operasi SAR

## Alur permainan

Pemain mengendalikan satu drone pembawa perlengkapan. Tiga kamp di tepi jalan, deretan pabrik dan hutan pinus membantu pemain mengenali posisi. Lampu jalan dan menara menjadi penghalang. Warga berjalan bolak-balik, sedangkan ambulans, truk, pemadam dan kart berpengemudi menyusuri dua lajur. Kendaraan bergerak dan warga berfungsi sebagai latar dan tidak mempunyai tabrakan. Penghalang statis memakai kotak pendekatan. Pos di udara adalah penanda antarmuka.

~~~mermaid
flowchart LR
  A[Menu utama] --> B[Misi bantuan]
  A --> C[Terbang bebas]
  B --> D{Pos stabil}
  D -->|Belum| B
  D -->|Sudah| E{Sembilan pos}
  E -->|Belum| B
  E -->|Sudah| F[Hasil dan rekor]
  F --> A
  C --> G[Jeda]
  B --> G
  G --> A
  G --> H[Lanjutkan sesi]
~~~

| Modul | Tanggung jawab |
| --- | --- |
| utama.tscn dan utama.gd | Keadaan menu, putaran fisika, pembacaan input, kamera, pemutar suara dan penyimpanan |
| lembah.gd | Menyusun GLB, menyesuaikan skala, menanam pohon memakai seed 824, mengatur cahaya dan animasi |
| layar.gd | Menggambar panel dan instrumen pada bidang 1280 × 720 dengan skala proporsional |
| ponsel.gd dan web/index.html | Menyajikan halaman dua stik, memeriksa jalur sesi dan membaca empat sumbu |
| qr | Pustaka QR dari Greaby, kode asli pihak ketiga |
| rilis.ps1 dan pasang.iss | Ekspor game, ikon Windows, installer per pengguna, ZIP dan checksum |

## Matematika gerak dalam game

Semua angka berikut adalah parameter permainan. Satu unit dunia ditampilkan sebagai satu meter. Model ini mengatur kecepatan secara langsung, dengan ketinggian stabil saat stik dilepas. Tidak ada simulasi motor individual, massa, gaya angkat, turbulensi atau konsumsi baterai.

| Besaran | Nilai | Efek |
| --- | --- | --- |
| Kecepatan mendatar | 18 unit per detik | Panjang vektor input dibatasi satu agar diagonal tidak lebih cepat |
| Kecepatan vertikal | 8 unit per detik | Terpisah dari kecepatan mendatar |
| Kecepatan putar | 2,1 radian per detik | Arah input mendatar mengikuti sudut pandang |
| Respons gerak | 3,5 per detik | Menentukan seberapa cepat laju menyesuaikan input |
| Batas area | X ±122, Z ±124, Y 0,6 hingga 64 | Drone memantul kecil di pinggir area |
| Peredam benturan | −0,25 | Membalik arah kecepatan dan menyisakan seperempat besarannya |

### Inersia

Pada setiap langkah waktu $\Delta t$, game menghitung bobot peralihan dan kecepatan baru.

$$
a = 1-e^{-3.5\Delta t}, \qquad
\vec v_{baru}=\vec v_{lama}+a(\vec v_{tujuan}-\vec v_{lama})
$$

Perpindahan yang diminta ke CharacterBody3D adalah $\vec v_{baru}\Delta t$. Mesin memeriksa tabrakan sepanjang perpindahan. Pada 60 langkah per detik, $a$ sekitar 0,0567. Saat W dilepas dari laju 18, setelah 0,5 detik laju tinggal sekitar 3,13 unit per detik. Inilah alasan drone masih meluncur saat mendekati pos. Coba ubah angka 3,5 menjadi 6 di salinan proyek untuk membandingkan jarak berhenti.

### Instrumen dan skor

Kecepatan tampil dalam kilometer per jam dengan rumus $3.6\lVert\vec v\rVert$. Lingkaran pos dihitung dari proyeksi titik dunia ke layar. Pos aktif bila jarak Euclidean $\lVert p-p_{pos}\rVert<5$ dan laju kurang dari 4 selama 1,2 detik berturut-turut. Jika salah satu syarat gagal, waktu stabil kembali nol.

$$
t_{hasil}=t_{bermain}+3N_{benturan}
$$

Benturan dihitung hanya pada laju lebih dari 5 dengan jeda penalti 1,2 detik. Waktu berhenti di menu jeda. Rekor diganti hanya bila hasil baru lebih kecil.

## Koneksi HP

Game memilih alamat IPv4 privat. Saat sesi baru, 16 byte acak dikodekan sebagai 32 karakter heksadesimal untuk jalur URL. Browser menerima HTML dari PC, lalu mengirim empat nilai sumbu dan satu aksi sekitar 32 milidetik setelah permintaan sebelumnya selesai. Pengendali mengabaikan input nonnumerik dan membatasi tiap sumbu ke rentang −1 sampai 1. Server menangani maksimal 12 koneksi bersamaan. Sesi berhenti saat alamat diganti, Backspace ditekan di panel QR, atau game ditutup.

### Halaman opsional Vercel

Halaman [Kendali HP](https://kamikaze-fpv-hairift.vercel.app) menerima tautan dari QR lokal. Untuk membuat salinan sendiri, publikasikan direktori web sebagai proyek statis tanpa proses build. Tambahkan bagian berikut ke project.godot sebelum ekspor. Ganti domain contoh dengan domain deployment yang sebenarnya.

~~~ini
[kendali]
situs="https://nama-proyek.vercel.app"
~~~

QR kemudian membuka halaman tersebut dengan alamat lokal dan jalur sesi pada fragmen URL. JavaScript memeriksa format alamat privat dan mengalihkan browser ke halaman lokal yang dijalankan game. Browser dapat meminta izin akses jaringan lokal atau menolak perpindahan ke HTTP. Kosongkan pengaturan untuk kembali ke QR langsung. Vercel hanya berfungsi sebagai halaman pengantar, tanpa relay jarak jauh.

## Verifikasi

| Skenario | Metode |
| --- | --- |
| Gerakan W dan jeda | Masukkan event keyboard, periksa perpindahan dan posisi selama jeda |
| Stik | Kirim tombol silang sintetis untuk melanjutkan |
| Kendali HP | GET dan POST dengan klien HTTP pada loopback, cek sumbu, kamera, penolakan jalur salah dan batas waktu |
| Misi penuh | Jalankan langkah fisika dengan input virtual menuju sembilan pos dan periksa halaman hasil |
| Galeri | Ambil gambar viewport setelah frame selesai. QR memakai alamat dan token contoh |

Pengujian otomatis tidak mengukur kenyamanan terbang, latensi Wi-Fi antargawai, kompatibilitas setiap driver atau kualitas suara di setiap speaker. Model dan animasi bergaya low-poly. Efek mesin berasal dari sampel kendaraan yang diubah tinggi nadanya.

