extends Node2D

const JUDUL=preload("res://seni/BodoniModa.ttf")
const KETIK=preload("res://seni/ketik.ttf")
const GADING=Color("f2e3c8")
const MERAH=Color("ff765a")
const KUSAM=Color("bfb7a2")
@onready var gim=get_parent().get_parent()

func tulis(x,y,isi,tinggi:=20,warna:=GADING,besar:=false,tengah:=false):
	var huruf=JUDUL if besar else KETIK
	if tengah: x-=huruf.get_string_size(isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi).x*0.5
	draw_string_outline(huruf,Vector2(x,y),isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi,3,Color("07080a92"))
	draw_string(huruf,Vector2(x,y),isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi,warna)

func garis(x,y,p,warna:=KUSAM):
	draw_line(Vector2(x,y),Vector2(x+p,y),warna,1.0)

func pilihan_mouse(titik):
	var awal=390 if gim.halaman=="judul" else 252
	var x=95 if gim.halaman=="judul" else 402
	var baris=floori((titik.y-awal+26)/43)
	return baris if titik.x>x-38 and titik.x<x+420 and baris in range(gim.data_menu().size()) else -1

func daftar():
	var judul=gim.halaman=="judul"
	var x=95 if judul else 402
	var y=390 if judul else 252
	if judul:
		tulis(94,94,"K A L I W U N G U      1 9 9 6",16,KUSAM)
		garis(95,117,76,MERAH)
		tulis(87,219,"THE LAST",86,GADING,true)
		tulis(85,319,"RECEIVER",92,GADING,true)
		tulis(95,677,"HAIRIFT     MMXXVI",14,KUSAM)
		tulis(1070,676,"%d dari 3 akhir"%((gim.tamat&1)+((gim.tamat>>1)&1)+((gim.tamat>>2)&1)),16,KUSAM)
	else:
		tulis(x,168,"Jeda" if gim.halaman=="jeda" else "Pengaturan",56,GADING,true)
		garis(x,199,459)
		tulis(x,625,"Esc   Kembali",17,KUSAM)
		if gim.halaman=="opsi":
			tulis(x,578,"Gunakan panah kiri dan kanan untuk mengubah.",16,KUSAM)
			if gim.nomor==2:tulis(x,547,"Mode santai meniadakan pengejaran.",16,MERAH)
	var baris=gim.data_menu()
	for i in baris.size():
		var dipilih=i==gim.nomor
		if dipilih:
			garis(x-37,y+43*i-9,25,MERAH)
			draw_circle(Vector2(x-12,y+43*i-9),3.2,MERAH)
		tulis(x+5 if dipilih else x,y+i*43,baris[i],25 if dipilih else 22,GADING if dipilih else KUSAM)

func petunjuk():
	var beda=gim.sasaran(gim.tahap)-gim.mata.position
	if gim.pita_terbuka(): beda=gim.sasaran(1)-gim.mata.position
	if gim.tahap==6 and not gim.pita_terbuka() and gim.sasaran(7).distance_to(gim.mata.position)<beda.length(): beda=gim.sasaran(7)-gim.mata.position
	var lokal=gim.mata.basis.inverse()*beda
	var sudut=atan2(lokal.x,-lokal.z)
	var titik=Vector2(640+sin(sudut)*410,360-cos(sudut)*237)
	var arah=Vector2(sin(sudut),-cos(sudut))
	var sisi=arah.orthogonal()
	draw_line(titik+arah*7,titik+sisi*6,MERAH,2,true)
	draw_line(titik+arah*7,titik-sisi*6,MERAH,2,true)
	var lantai="  atas" if beda.y>2 else "  bawah" if beda.y< -2.6 else ""
	tulis(titik.x,titik.y+26,"%d m"%ceil(beda.length())+lantai,16,GADING,false,true)

func _draw():
	match gim.halaman:
		"judul","opsi","jeda": daftar()
		"jalan":
			draw_circle(Vector2(640,360),2.1,GADING)
			if gim.aktif>=0:
				var nama=gim.AKSI[gim.aktif] if gim.aktif<8 else "Baca catatan"
				if gim.aktif==1 and gim.pita_terbuka(): nama="Putar pita mundur"
				tulis(640,421,"[ E ]   "+nama,22,GADING,false,true)
			elif gim.bantuan: petunjuk()
			if gim.bantuan or gim.waktu<6:
				tulis(54,57,"SAMBUNGAN   0%d"%(gim.tahap+1),15,MERAH)
				tulis(54,89,gim.TUJUAN[gim.tahap],19)
				if gim.pita_terbuka(): tulis(54,119,"Atau putar pita mundur di meja radio.",18,MERAH)
			if gim.jeda>0: tulis(640,623,gim.pesan,20,GADING,false,true)
			if gim.waktu<9 and gim.tahap==0: tulis(640,671,"WASD   Berjalan       F   Senter       J   Jurnal       H   Petunjuk",16,GADING,false,true)
			if gim.santai: tulis(1125,58,"SANTAI",15,KUSAM)
		"saluran":
			tulis(640,181,"Tentukan saluran",46,GADING,true,true)
			tulis(640,245,"Tanggal pada rekaman kaset",20,KUSAM,false,true)
			for i in 31:
				var x=340+i*20
				var panjang=28 if i+1==gim.saluran else 14 if i%5==0 else 8
				draw_line(Vector2(x,325-panjang),Vector2(x,325),MERAH if panjang==28 else KUSAM,2)
			tulis(640,448,"<   %02d   >"%gim.saluran,75,GADING,true,true)
			if gim.jeda>0: tulis(640,515,gim.pesan,20,MERAH,false,true)
			tulis(640,597,"A dan D   Putar kenop       E   Pilih       Esc   Batal",18,KUSAM,false,true)
		"baca","akhir":
			var selesai=gim.halaman=="akhir"
			var isi=gim.AKHIR[gim.akhir] if selesai else gim.isi
			tulis(640,165,("AKHIR   0%d"%(gim.akhir+1)) if selesai else "17 NOVEMBER 1996",18,MERAH,false,true)
			tulis(640,263,isi[0],58,GADING,true,true)
			garis(569,299,142,MERAH)
			for i in range(1,isi.size()): tulis(640,335+43*i,isi[i],21,GADING,false,true)
			tulis(640,600,"[ Enter ]   Menu utama" if selesai else "[ E ]   Lanjutkan",18,KUSAM,false,true)
		"jurnal":
			tulis(139,126,"Jurnal operator",51,GADING,true)
			garis(141,158,972)
			tulis(141,215,gim.TUJUAN[gim.tahap],22)
			tulis(141,257,gim.PETUNJUK[gim.tahap],18,KUSAM)
			if gim.tahap>=2: tulis(141,298,"Kaset petugas       17 November 1989",18,MERAH)
			for i in 3:
				var sudah=gim.baca&(1<<i)
				tulis(141,363+i*72,gim.CATATAN[i][1] if sudah else "Catatan belum ditemukan",19,MERAH if sudah else KUSAM)
				if sudah: tulis(141,393+i*72,gim.CATATAN[i][2],18)
			tulis(141,630,"J   Tutup jurnal",18,KUSAM)
		"panduan","kredit":
			var panduan=gim.halaman=="panduan"
			tulis(196,150,"Panduan" if panduan else "Kredit",53,GADING,true)
			garis(196,183,846)
			var baris=["WASD     Berjalan          Mouse     Melihat sekeliling","Shift    Berlari           F         Senter","E        Berinteraksi      Esc       Jeda dan kembali","J        Jurnal            H         Petunjuk lokasi","A dan D  Ubah saluran      F11       Layar penuh","Stik kiri untuk berjalan. Stik kanan untuk melihat.","Silang untuk memilih, kotak untuk senter, segitiga untuk jurnal.","Mode santai di Pengaturan mematikan pengejaran."] if panduan else ["Cerita dan permainan    hairift","Abandoned House         Elbolilloduro","Sosok                   Cesium","Langkah dan benda       Kenney","Suasana malam           DidntGoToFilmSchool","Musik                   HorrorPen","Nada telepon            Android Open Source Project","Huruf                   Bodoni Moda dan Special Elite","Mesin                   Godot 4.5.1"]
			for i in baris.size(): tulis(196,240+i*42,baris[i],19)
			tulis(196,640,"Esc   Kembali",18,MERAH)


