# Rancangan The Last Receiver

## Janji permainan

Pemain diberi waktu untuk mendengar dan mengamati sebelum harus mengambil keputusan. Tidak ada senjata, inventaris rumit atau batas waktu global. Bilik merah menjadi tanda awal dan salah satu tujuan akhir. Cahaya monitor menandai van, bohlam kuning menandai teras, dan lampu merah kecil menandai panel listrik.

Cerita berlangsung di lokasi fiktif. Hujan, kabut, cahaya yang sesekali berkedip dan derit dari belakang mengubah suasana. Model rumah, jalan, halaman, perabot dan bilik berasal dari satu paket [Abandoned House](https://elbolilloduro.itch.io/abandoned-house). Penataan cahaya, respons interaksi, jalur sosok dan cerita dikerjakan di Godot.

## Alur

~~~mermaid
flowchart TD
   A[Telepon umum] --> B[Radio di dekat van]
   B --> C[Pintu utama]
   C --> D[Saluran televisi]
   D --> E[Peti di kamar atas]
   E --> F[Sakelar ruang bawah tanah]
   F --> G{Pilihan pulang}
   G --> H[Telepon]
   G --> I[Van]
   G -->|Tiga catatan| J[Putar pita mundur]
~~~

Tiga catatan opsional ada di papan petugas, meja di ruang kiri, dan layar pengawas bawah tanah. Koleksinya tetap tersimpan bila pemain menamatkan cerita. Bila ketiganya sudah terbaca, meja radio kembali aktif setelah listrik padam. Telepon dan van tetap bisa dipilih.

<details>
<summary><b>Panduan lengkap bila tersesat. Mengandung bocoran.</b></summary>

1. Dekati sisi terbuka bilik merah. Angkat gagang, lalu seberangi jalan ke meja monitor di belakang van.
2. Ingat tanggal rekaman. Ikuti trotoar ke jalan setapak menuju teras bercahaya kuning.
3. Buka pintu dan masuk ke ruang kanan. Televisi berada dekat tembok depan. Pilih saluran **17**, lalu tekan E.
4. Keluar ke tengah rumah, naik tangga, belok kanan, dan cari pintu di sebelah kanan mendekati ujung lorong. Lihat ke bawah di dekat peti.
5. Turun ke lantai dasar. Berjalan lewat dapur menuju ujung seberang tangga pertama. Susuri tangga sempit yang turun di bawah tangga tadi. Cari kabel di tembok dan panel kecil yang berdenyut merah.
6. Setelah menarik sakelar, kembali lewat tangga yang sama. Dalam mode biasa, sosok menyusuri rute yang baru dilewati pemain. Sorot dengan senter untuk memperlambatnya atau berlari menjauh. Bila tertangkap, pemain kembali ke tahap terakhir.
7. Jawab telepon di bilik atau berinteraksi dengan bagian belakang van di sisi jalan. Pilihan ketiga ada di meja monitor setelah tiga catatan terkumpul. Semua tersedia di mode santai.

</details>

## Struktur kode

| Berkas | Tanggung jawab |
| --- | --- |
| utama.gd | Pemain, kamera, pengaturan, tahap cerita, catatan, penyimpanan dan pengejaran |
| dunia.gd | Model GLB, pencahayaan, suara spasial, pintu, kabut dan permukaan tabrakan |
| layar.gd | Menu, panduan, jurnal, dialog dan penunjuk dalam bidang 1280 × 720 |
| film.gdshader | Butiran gambar, hujan, penggelapan tepi dan gangguan visual |
| uji/rute.gd | Pengujian fisika dan interaksi dari jalan sampai ketiga akhir |
| uji/perilaku.gd | Pengujian menu, senter, jeda, saluran, pengejaran dan mode santai |
| uji/foto.gd | Pengambilan gambar viewport tanpa menimpa simpanan pemain |
| uji/ukur.gd dan uji/cek.gd | Pemeriksaan ketinggian tangga serta nama dan ukuran model |
| rilis.ps1 dan pasang.iss | Ekspor, ikon, paket portabel, installer Windows dan checksum |

## Rumus

**Gerak.** Vektor masukan horizontal dibatasi panjangnya menjadi satu agar diagonal tidak lebih cepat. Vektor diputar mengikuti arah kamera. Laju berjalan 2,52 unit per detik dan laju lari 4,65. Gravitasi permainan mengurangi kecepatan vertikal sebesar $18\Delta t$ per langkah. Saat bertemu penghalang, pemain menguji ruang kepala, gerak ke depan dan pijakan turun sebelum menaiki anak tangga hingga 0,32 unit.

**Peredaman kamera.** Tinggi mata mengikuti posisi kaki dengan bobot $a=1-e^{-17\Delta t}$. Rumus $y_{baru}=y_{lama}+a(y_{kaki}+1.51-y_{lama})$ mengurangi hentakan tangga. Ayunan mata maksimum 0,026 unit mengikuti jarak tempuh, sehingga tidak berlanjut saat pemain berhenti.

**Interaksi.** Jarak antara mata dan benda dihitung dengan $d=\lVert p_{benda}-p_{mata}\rVert$. Jarak benda utama harus kurang dari 2,15 unit dan catatan kurang dari 1,65 unit. Hasil kali titik antara arah pandang dan arah ke benda harus melebihi 0,33. Pengujian ini memakai arah dan jarak, sehingga benda yang dekat dengan sekat tipis kadang bisa dipilih dari samping.

**Pengejaran.** Jejak diambil setiap 0,12 detik bila posisi telah bergeser lebih dari 0,2 unit. Sosok muncul sesaat ketika lorong terlihat tanpa penghalang. Setelah listrik mati, pengejaran baru aktif setelah lima detik bermain dan saat pemain berjarak minimal empat unit dari titik awal. Dinding menghalangi sorot dan tangkapan. Lajunya 2,16 unit per detik atau 0,28 saat disorot dari jarak di bawah 12 unit. Gangguan gambar mengikuti $\max(0,1-d/9)$ hingga nilai satu. Mode santai mematikan pengejaran, sedangkan penampakan cerita tetap ada.

**Audio.** Musik berulang sejak menu. Dengan ancaman $a$ antara 0 dan 1, faktor kecepatan menuju $0.62+0.24a$ dan volume dasar menuju $-9+4a$ dB. Pilihan musik mengalikan amplitudo dengan nilai pengaturan dibagi tujuh. Saat membaca, musik mereda 5 dB. Suasana malam turun 11 dB saat masuk rumah.

**Simpanan.** File lokal berada di `%APPDATA%\Godot\app_userdata\The Last Receiver\sambungan.cfg`. Nilai tahap menyimpan titik pemeriksaan. Tiga bit untuk catatan dan tiga bit untuk akhir menyimpan koleksi pemain. Mulai baru mengganti tahap. Uji otomatis menonaktifkan penulisan file ini.

## Batas pengujian

Rute pengujian menggunakan gerak dan tabrakan permainan dengan titik antara yang ditentukan. Ia menguji ketiga pilihan akhir secara terpisah di bagian luar. Perilaku pengejaran diuji secara terpisah dari rute. Galeri memakai posisi kamera terpilih untuk memperlihatkan ruangan. Hasil ini tidak mengukur waktu bermain manusia, kenyamanan pengguna, atau performa semua perangkat.

