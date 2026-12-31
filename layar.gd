extends Node2D

const BESAR = preload("res://aset/barlowcondensed.ttf")
const BIASA = preload("res://aset/barlow.ttf")
const LOGO = preload("res://aset/logo.svg")
const EMAS = Color("ffcd40")
const TINTA = Color("0d202a")
const PUTIH = Color("f8fcf9")
const PUDAR = Color("afc9cc")
const GELAP = Color("081924ec")
@onready var gim = get_parent()

func teks(x,y,isi,tinggi:=20,warna:=PUTIH,tebal:=false,tengah:=false):
	var jenis = BESAR if tebal else BIASA
	var titik := Vector2(x,y)
	if tengah: titik.x-=jenis.get_string_size(isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi).x/2
	if gim.halaman=="main":
		draw_string_outline(jenis,titik,isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi,5,TINTA)
	draw_string(jenis,titik,isi,HORIZONTAL_ALIGNMENT_LEFT,-1,tinggi,warna)

func pita(x,y,w,h,warna):
	draw_colored_polygon(PackedVector2Array([Vector2(x+10,y),Vector2(x+w,y),Vector2(x+w-10,y+h),Vector2(x,y+h)]),warna)

func cap():
	draw_texture_rect(LOGO,Rect2(78,58,42,42),false)
	teks(135,84,"SKUADRON   07      •      LEMBAH ARUNA",16,PUDAR)

func _draw():
	if gim.halaman=="main":
		instrumen()
		return
	if gim.halaman in gim.PANEL:
		draw_colored_polygon(PackedVector2Array([Vector2.ZERO,Vector2(588,0),Vector2(430,720),Vector2(0,720)]),GELAP)
		draw_line(Vector2(594,0),Vector2(436,720),EMAS,2)
		cap()
		teks(68,204,"KAMIKAZE" if gim.halaman=="menu" else "JEDA",106,PUTIH,true)
		pita(76,222,98,34,EMAS)
		teks(98,249,"FPV",29,TINTA,true)
		teks(186,246,"OPERASI   SAR",19,PUTIH)
		for i in 6:
			var y = 286+i*49
			var aktif = i==gim.pilihan
			if aktif: pita(66,y,356,45,EMAS)
			teks(89,y+29,"0"+str(i+1),16,TINTA if aktif else PUDAR)
			teks(130,y+31,gim.daftar()[i].to_upper(),27,TINTA if aktif else PUTIH,true)
			if aktif: teks(380,y+31,">",26,TINTA,true)
		teks(78,627,"VOLUME",15,PUDAR)
		for i in 10: pita(155+i*17,614,21,13,EMAS if i<gim.volume else Color("415059"))
		teks(340,627,"<   >",16)
		teks(78,672,"ENTER   Pilih       T   Cahaya       F11   Layar penuh",15)
		pita(920,620,320,60,GELAP)
		teks(947,646,"LEMBAH ARUNA",22,PUTIH,true)
		teks(947,667,"SENJA" if gim.senja else "SIANG",15,EMAS)
		teks(1145,657,"1.0.0",21,PUDAR)
		return
	draw_rect(Rect2(0,0,1280,720),Color("07182190"))
	pita(185,80,910,560,GELAP)
	pita(199,80,235,8,EMAS)
	var judul = {"hp":"HUBUNGKAN HP","bantuan":"KENDALI TERBANG","tentang":"TENTANG","selesai":"SEMUA POS AKTIF"}
	teks(255,164,judul[gim.halaman],58,EMAS,true)
	match gim.halaman:
		"bantuan":
			var baris = [["Gerak","W A S D","Stik kanan"],["Naik dan turun","Spasi dan Shift","Stik kiri vertikal"],["Putar","Q dan E","Stik kiri horizontal"],["Kamera","C","Kotak"],["Ulang","R","Segitiga"],["Jeda","Esc","Start"],["Pilih dan kembali","Enter dan Esc","Silang dan bulat"]]
			for i in baris.size():
				for j in 3: teks(256+j*263,219+i*41,baris[i][j],20,PUTIH if j else PUDAR)
			teks(256,526,"Dekati penanda kuning. Lepaskan stik dan tahan posisi selama 1,2 detik.",20,EMAS)
			teks(256,556,"Aktifkan sembilan pos secepat mungkin. Benturan keras menambah 3 detik.",19)
		"hp":
			if gim.hp.kode:
				draw_rect(Rect2(252,215,296,296),PUTIH)
				var sisi:int = gim.hp.kode.get_width()
				var ukuran:float = sisi*floorf(252.0/sisi)
				texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
				draw_texture_rect(gim.hp.kode,Rect2(400-ukuran/2,363-ukuran/2,ukuran,ukuran),false)
			teks(596,260,"TERSAMBUNG" if gim.hp.aktif() else "PINDAI KODE QR",33,EMAS,true)
			teks(596,305,"Gunakan Wi-Fi pribadi yang sama.",20)
			teks(596,338,"Buka tautan dengan kamera HP.",20)
			teks(596,394,gim.hp.alamat,20,PUDAR)
			teks(596,435,"Kiri dan kanan    Ganti jaringan",18)
			teks(596,466,"Backspace    Putuskan sesi",18)
		"tentang":
			for i in 6:
				teks(256,235+i*55,["KAMIKAZE FPV     1.0.0     •     hairift","Lembah Aruna kehilangan kontak setelah badai.","Bantu relawan menyambungkan sembilan pos dari udara.","Godot 4.5.1     •     Kode game berlisensi MIT","Model   amvlab dan Kenney      Musik   HorrorPen","Kredit lengkap di KREDIT.md     •     github.com/hairift/Kamikaze"][i],21)
		"selesai":
			teks(256,252,"Jalur komunikasi para relawan sudah pulih.",26)
			teks(256,376,"%.2f DETIK"%gim.durasi,80,PUTIH,true)
			teks(256,438,"Rekor pribadi     %.2f detik"%gim.rekor,26,EMAS)
			teks(256,530,"ENTER    Coba lagi",22)
	teks(256,600,"ESC    Kembali",18,PUDAR)

func instrumen():
	var laju = gim.drone.velocity.length()
	var pusat := Vector2(640,360)
	pita(32,28,293,73,GELAP)
	teks(56,57,"TERBANG BEBAS" if gim.bebas else "SAMBUNGKAN POS",24,EMAS,true)
	teks(56,85,"Lembah Aruna" if gim.bebas else "%02d dari 09 aktif"%gim.pos,19)
	pita(1000,28,248,73,GELAP)
	teks(1026,58,"%02d:%05.2f"%[int(gim.durasi/60),fmod(gim.durasi,60)],28,PUTIH,true)
	teks(1026,84,"KAMERA LUAR" if gim.luar else "FPV",16,EMAS)
	teks(1167,82,"HP" if gim.hp.aktif() else "ON",17,PUTIH)
	draw_circle(Vector2(1153,76),5,Color("ff654a"))
	for i in range(-6,7):
		var x = 640+i*31
		draw_line(Vector2(x,36),Vector2(x,47 if i%3 else 55),TINTA,3)
		if not i%3: teks(x,78,"%03d"%posmod(roundi(-rad_to_deg(gim.putaran))+i*5,360),16,EMAS if i==0 else PUTIH,false,true)
	for sisi in [-1,1]:
		var tepi := pusat+Vector2(41*sisi,0)
		draw_line(tepi,tepi+Vector2(39*sisi,0),TINTA,5)
		draw_line(tepi,tepi+Vector2(39*sisi,0),PUTIH,2)
		draw_line(tepi,tepi+Vector2(0,10),PUTIH,2)
	draw_circle(pusat,3,PUTIH)
	if not gim.bebas:
		var titik = gim.POS[gim.pos]
		var jarak = gim.drone.position.distance_to(titik)
		var sudut:Vector3 = gim.kamera.to_local(titik)
		var lokasi:Vector2 = gim.kamera.unproject_position(titik) if sudut.z< -0.1 else Vector2(1200 if sudut.x>0 else 80,360)
		lokasi = lokasi.clamp(Vector2(90,152),Vector2(1190,545))
		if sudut.z>=-0.1 and jarak>=5:
			teks(640,550,"PUTAR KANAN" if sudut.x>0 else "PUTAR KIRI",24,EMAS,true,true)
		if jarak<5:
			lokasi=pusat
			teks(640,470,"TAHAN POSISI" if laju<4 else "PERLAMBAT",26,EMAS,true,true)
		draw_arc(lokasi,31,0,TAU,48,TINTA,7,true)
		draw_arc(lokasi,31,0,TAU,48,EMAS,4,true)
		if gim.isi>0: draw_arc(lokasi,38,-PI/2,-PI/2+TAU*gim.isi/1.2,48,PUTIH,5,true)
		teks(lokasi.x,lokasi.y-48,"POS %02d    %d m"%[gim.pos+1,jarak],19,EMAS,false,true)
	pita(32,610,238,78,GELAP)
	pita(1010,610,238,78,GELAP)
	teks(58,663,"%03d"%roundi(laju*3.6),48,PUTIH,true)
	teks(150,660,"km per jam",18,EMAS)
	teks(1036,663,"%04.1f"%gim.drone.position.y,46,PUTIH,true)
	teks(1140,660,"meter",19,EMAS)
	teks(640,671,"F1   Kendali      C   Kamera      H   HP      Esc   Jeda",18,PUTIH,false,true)
	if gim.kebal>0: teks(640,575,"BENTURAN" if gim.bebas else "BENTURAN   +3 DETIK",30,EMAS,true,true)


