extends Node3D

const TITIK := [
	Vector3(-57.8,0,-93.07),Vector3(-50.22,-0.03,-105.4),
	Vector3(-28.48,0.93,-117.97),Vector3(-25.1,0.75,-119.18),
	Vector3(-31.58,3.91,-131.02),Vector3(-36.86,-2.5,-130.35)]
const TUJUAN := [
	"Angkat telepon merah di seberang jalan.",
	"Cari radio di meja di belakang van.",
	"Masuki rumah lewat pintu dengan lampu kuning.",
	"Cari televisi menyala di ruang kanan.",
	"Naik ke lantai dua. Buka peti di dekat ranjang.",
	"Turun ke ruang bawah tanah. Putuskan listrik.",
	"Kembali ke bilik telepon atau pergi dengan van."]
const PETUNJUK := [
	"Ikuti dering dari bilik di trotoar seberang.",
	"Meja monitor ada di trotoar sisi rumah.",
	"Ikuti jalan setapak lurus ke teras.",
	"Dari pintu depan, belok kanan, lalu lihat ke belakang.",
	"Naiki tangga, belok kanan, lalu masuk pintu kanan di ujung lorong.",
	"Lewat dapur di lantai dasar. Tangga turun ada di balik tangga naik.",
	"Sorot sosok dengan senter untuk memperlambatnya."]
const AKSI := ["Angkat gagang","Putar rekaman","Buka pintu","Atur saluran","Buka peti","Tarik sakelar","Jawab panggilan","Tinggalkan rumah"]
const CERITA := [
	["Giliran jaga","Dua ketukan pendek. Satu panjang. Kode kami waktu kecil.",
	"Kak, kok belum cari aku? Aku sudah hitung sampai tujuh.",
	"Tujuh tahun tak kudengar suara Sari. Lalu ia menyuruhku",
	"memutar kaset Bapak di meja radio dekat van."],
	["Pita sisi B","Suara Bapak, 17 November 1989. Malam Sari hilang.",
	"Aku sudah cabut kabelnya. Telepon itu masih menirukan anakku.",
	"Rekaman kamar kusimpan di televisi. Pilih tanggal hari ini.",
	"Di ujung pita, terdengar tanganku memutar kunci."],
	["Petak umpet","Di layar, aku menutup peti. Sari tertawa dari dalam.",
	"Baru hitungan ketiga, ia sudah memanggilku dari bawah.",
	"Aku berlari menyusulnya. Kamera tetap menghadap peti.",
	"Dua ketukan pendek. Satu panjang."],
	["Goresan di tutup","Di bawah selimut ada gagang telepon. Kabelnya menembus lantai.",
	"Lima. Suaranya kini tepat di belakangku. Kunci itu ada di tanganku.",
	"Di balik tutup peti ada tulisan Sari.",
	"Kak, kalau aku yang di luar, siapa yang di sini?"],
	["Hitungan ketujuh","Lampu panel mati. Dari ujung tangga terdengar suaraku sendiri.",
	"Enam.",
	"Telepon di seberang jalan mulai berdering.",
	"Aku masih memegang kunci van."]]
const CATATAN := [
	[Vector3(-53,-0.13,-104.9),"Papan petugas","Pita B masih bisa diputar balik di meja radio. Simpan dua ketukan pertama."],
	[Vector3(-32,0.72,-120.6),"Buku tamu","Catatan Ibu. Suara itu bisa meniru kata-kata, tapi tak pernah membalas ketukan."],
	[Vector3(-28.86,-2.6,-122.54),"Layar pengawas","Bapak mematikan listrik, lalu memutar pita mundur. Kunci peti berputar sendiri."]]
const AKHIR := [
	["Giliranmu","Aku menjawab, Tujuh. Seketika gagang di tanganku berubah dingin.",
	"Dari celah tutup peti, kulihat Sari menyeberangi jalan.",
	"Kuketuk kayu dua kali. Ia mengangkat telepon."],
	["Jalan pulang","Kukunci semua pintu van. Sampai fajar kursi di sebelahku kosong.",
	"Di kaca spion, kulihat diriku duduk di belakang.",
	"Mulutnya bergerak mendahuluiku. Tujuh."],
	["Pita kosong","Kuputar pita mundur. Dua ketukan pendek. Kubalas satu panjang.",
	"Dari lantai atas terdengar kunci jatuh. Lalu langkah kaki kecil.",
	"Sari menggenggam tanganku. Kak, kenapa kamu sudah besar?"]]
const AWAL := Vector3(-48.8,-1.26,-97.0)
var dunia := preload("res://dunia.gd").new()
var pemain := CharacterBody3D.new()
var mata := Camera3D.new()
var senter := SpotLight3D.new()
var layar := preload("res://layar.gd").new()
var lapis := ColorRect.new()
var berkas := ConfigFile.new()
var suara := {}
var halaman := "judul"
var asal := "judul"
var nomor := 0
var tahap := 0
var aktif := -1
var isi := []
var saluran := 12
var santai := false
var bantuan := true
var volume := 7
var musik := 7
var sensitif := 1.0
var waktu := 0.0
var jam := 0.0
var langkah := 0.0
var jarak_langkah := 0.0
var jeda := 0.0
var pesan := ""
var akhir := -1

var jejak: Array[Vector3] = []
var tunda := 0.0
var kejut := 0.0
var ancaman := 0.0

var waktu_jejak := 0.0
var penampakan := 0.0
var terlihat := false
var mengejar := false
var asal_jejak := Vector3.ZERO

var arah := 0.0
var dongak := 0.0
var tinggi := 0.0
var simpan := -1
var tamat := 0
var baca := 0

var transisi := 0.0

func _ready():
	berkas.load("user://sambungan.cfg")
	baca=berkas.get_value("kisah","surat",0)
	tamat=berkas.get_value("kisah","akhir",0)
	simpan=berkas.get_value("kisah","tahap",-1)
	volume=berkas.get_value("opsi","volume",7)
	musik=berkas.get_value("opsi","musik",7)
	sensitif=berkas.get_value("opsi","sensitif",1.0)
	santai=berkas.get_value("opsi","santai",false)
	bantuan=berkas.get_value("opsi","bantuan",true)
	atur_volume()
	AudioServer.add_bus_effect(0,AudioEffectLimiter.new())
	add_child(dunia)
	dunia.musik.volume_linear*=musik/7.0
	add_child(pemain)
	var bentuk:=CollisionShape3D.new()
	bentuk.shape=CapsuleShape3D.new()
	bentuk.shape.radius=0.205
	bentuk.shape.height=1.64
	bentuk.position.y=0.825
	pemain.add_child(bentuk)
	pemain.floor_snap_length=0.34
	pemain.floor_max_angle=deg_to_rad(52)
	pemain.floor_constant_speed=true
	pemain.position=AWAL
	add_child(mata)
	mata.current=true
	mata.near=0.035
	mata.far=125
	mata.add_child(senter)
	senter.spot_range=15
	senter.spot_angle=29
	senter.spot_angle_attenuation=1.6
	senter.spot_attenuation=0.45
	senter.light_color=Color("fff1c9")
	senter.light_energy=0.67
	senter.shadow_enabled=true
	senter.position=Vector3(0.1,-0.11,-0.04)
	senter.visible=false
	for nama in ["bookFlip1","cloth1","creak1","creak3","metalClick","metalLatch","doorOpen_1","doorClose_1","wood_000","wood_001","grass_000","grass_001"]:
		var bunyi:=AudioStreamPlayer.new()
		bunyi.stream=load("res://suara/"+nama+".ogg")
		add_child(bunyi)
		suara[nama]=bunyi
	var bidang := CanvasLayer.new()
	add_child(bidang)
	bidang.add_child(lapis)
	lapis.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	lapis.mouse_filter=Control.MOUSE_FILTER_IGNORE
	lapis.material=ShaderMaterial.new()
	lapis.material.shader=preload("res://film.gdshader")
	bidang.add_child(layar)
	get_tree().auto_accept_quit=false
	ganti("judul")
	kamera()

func _notification(apa):
	if apa==NOTIFICATION_WM_CLOSE_REQUEST: keluar()
	if apa==NOTIFICATION_APPLICATION_FOCUS_OUT and halaman=="jalan": ganti("jeda")

func keluar():
	if not is_inside_tree(): return
	var pohon=get_tree()
	queue_free()
	pohon.create_timer(0.25).timeout.connect(pohon.quit)

func bunyi(nama, nada:=1.0, daya:=-7.0):
	var audio=suara[nama]
	audio.pitch_scale=nada
	audio.volume_db=daya
	audio.play()

func atur_volume():
	AudioServer.set_bus_mute(0,volume==0)
	AudioServer.set_bus_volume_db(0,linear_to_db(pow(volume/10.0,1.5)))

func catat():
	if Engine.has_meta("uji"): return
	for nama in ["volume","musik","sensitif","santai","bantuan"]:
		berkas.set_value("opsi",nama,get(nama))
	berkas.set_value("kisah","tahap",simpan)
	berkas.set_value("kisah","akhir",tamat)
	berkas.set_value("kisah","surat",baca)
	berkas.save("user://sambungan.cfg")

func data_menu():
	if halaman=="opsi":
		return ["Volume     %02d"%volume,"Kepekaan     %.1f"%sensitif,"Mode santai     "+("Ya" if santai else "Tidak"),"Penunjuk arah     "+("Ya" if bantuan else "Tidak"),"Layar penuh     "+("Ya" if get_window().mode==Window.MODE_FULLSCREEN else "Tidak"),"Musik     %02d"%musik,"Kembali"]
	if halaman=="jeda": return ["Lanjutkan","Ulang dari pos","Panduan","Pengaturan","Menu utama"]
	var daftar=["Mulai baru","Pengaturan","Panduan","Kredit","Keluar"]
	if simpan>=0: daftar.push_front("Lanjutkan")
	return daftar

func ganti(nama):
	if nama=="jalan": aktif=-1
	halaman=nama
	nomor=0
	Input.mouse_mode=Input.MOUSE_MODE_CAPTURED if nama=="jalan" else Input.MOUSE_MODE_VISIBLE
	dunia.telepon.stream_paused=nama!="jalan"
	if nama=="judul":
		dunia.buka(false)
		dunia.sosok.visible=false
		senter.visible=false
		dunia.telepon.stop()
		ancaman=0.0
		kejut=0.0
		

func tempatkan(titik:Vector3,tujuan:Vector3):
	pemain.position=titik
	pemain.velocity=Vector3.ZERO
	tinggi=titik.y+1.51
	var lihat=tujuan-(titik+Vector3.UP*1.51)
	arah=atan2(-lihat.x,-lihat.z)
	dongak=clampf(asin(lihat.normalized().y),-1.35,1.35)
	langkah=0.0
	kamera()

func mulai(ke):
	aktif=-1
	tahap=ke
	asal="jalan"
	waktu=0
	senter.visible=true
	dunia.buka(tahap>=3)
	dunia.sosok.visible=false
	ancaman=0
	
	kejut=0
	jeda=0
	transisi=0.8
	jejak.clear()
	saluran=12
	ganti("jalan")
	var posisi=[AWAL,Vector3(-57.7,-1.22,-94.5),Vector3(-49,-1.23,-104.2),Vector3(-28.5,-0.14,-119.5),Vector3(-28.48,-0.15,-124.7),Vector3(-28.48,-0.15,-124.7),Vector3(-35.5,-3.73,-130.4)]
	var tujuan=[TITIK[0],TITIK[1],TITIK[2],Vector3(-27,1,-121.3),Vector3(-31,1.6,-126.6),Vector3(-28.5,1,-129),Vector3(-30,-2.15,-130)]
	tempatkan(posisi[ke],tujuan[ke])
	perbarui()

func perbarui():
	simpan=tahap
	catat()
	if tahap in [0,6]:
		dunia.telepon.play()
	else: dunia.telepon.stop()
	atur_sosok()

func atur_sosok():
	dunia.sosok.visible=false
	dunia.bisik.stop()
	terlihat=false
	penampakan=0
	mengejar=false
	ancaman=0
	if tahap==6:
		asal_jejak=pemain.position
		tunda=5.0
		waktu_jejak=0.0
		jejak.clear()
		dunia.sosok.visible=false

func pilih():
	bunyi("metalClick",0.85,-16)
	if halaman=="opsi":
		ubah(1)
		return
	var nama=data_menu()[nomor]
	match nama:
		"Mulai baru": mulai(0)
		"Lanjutkan":
			if halaman=="judul": mulai(simpan)
			else: ganti("jalan")
		"Ulang dari pos": mulai(tahap)
		"Pengaturan","Panduan","Kredit":
			asal=halaman
			ganti({"Pengaturan":"opsi","Panduan":"panduan","Kredit":"kredit"}[nama])
		"Menu utama": ganti("judul")
		"Keluar": keluar()

func ubah(sisi):
	match nomor:
		0:
			volume=clampi(volume+sisi,0,10)
			atur_volume()
		1: sensitif=clampf(sensitif+sisi*0.1,0.3,2.5)
		2:
			santai=not santai
			if tahap==6: atur_sosok()
		3: bantuan=not bantuan
		4: layar_penuh()
		5: musik=clampi(musik+sisi,0,10)
		6: ganti(asal)
	catat()

func layar_penuh():
	get_window().mode=Window.MODE_FULLSCREEN if get_window().mode!=Window.MODE_FULLSCREEN else Window.MODE_WINDOWED

func info(teks,lama:=3.0):
	pesan=teks
	jeda=lama

func baca_teks(data):
	isi=data
	ganti("baca")
	bunyi("bookFlip1",0.8,-9)

func interaksi():
	terdekat()
	if aktif<0:
		info(PETUNJUK[tahap])
		return
	if aktif>=8:
		var i=aktif-8
		baca|=1<<i
		catat()
		baca_teks(CATATAN[i].slice(1))
		return
	match tahap:
		0,1:
			tahap+=1
			perbarui()
			baca_teks(CERITA[tahap-1])
		2:
			dunia.buka(true)
			bunyi("doorOpen_1",0.72)
			tahap=3
			perbarui()
			info("Ada suara dari ruang kanan.")
		3: ganti("saluran")
		4,5:
			tahap+=1
			perbarui()
			baca_teks(CERITA[tahap-2])
			bunyi("metalLatch",0.57)
		6:
			akhir=2 if aktif==1 else aktif-6
			tamat|=1<<akhir
			simpan=-1
			catat()
			dunia.telepon.stop()
			bunyi("doorClose_1",0.45)
			ganti("akhir")

func kembali():
	match halaman:
		"jalan": ganti("jeda")
		"jeda","baca","saluran","jurnal": ganti("jalan")
		"akhir": ganti("judul")
		"judul": nomor=data_menu().size()-1
		_: ganti(asal)

func _input(e):
	if e is InputEventMouseMotion:
		if halaman=="jalan":
			arah-=e.relative.x*0.0023*sensitif
			dongak=clampf(dongak-e.relative.y*0.0023*sensitif,-1.38,1.38)
		elif halaman in ["judul","opsi","jeda"]:
			var baris=layar.pilihan_mouse(e.position)
			if baris>=0: nomor=baris
		return
	if not (e is InputEventKey or e is InputEventJoypadButton or e is InputEventMouseButton) or not e.is_pressed() or e.is_echo(): return
	var tombol=0
	if e is InputEventKey: tombol=e.keycode
	elif e is InputEventJoypadButton:
		tombol={JOY_BUTTON_A:KEY_ENTER,JOY_BUTTON_B:KEY_ESCAPE,JOY_BUTTON_START:KEY_ESCAPE,JOY_BUTTON_X:KEY_F,JOY_BUTTON_Y:KEY_J,JOY_BUTTON_DPAD_UP:KEY_UP,JOY_BUTTON_DPAD_DOWN:KEY_DOWN,JOY_BUTTON_DPAD_LEFT:KEY_LEFT,JOY_BUTTON_DPAD_RIGHT:KEY_RIGHT}.get(e.button_index,0)
	else:
		if e.button_index!=MOUSE_BUTTON_LEFT: return
		if halaman in ["judul","opsi","jeda"]:
			var baris=layar.pilihan_mouse(e.position)
			if baris<0: return
			nomor=baris
		tombol=KEY_ENTER
	if tombol==KEY_F11: layar_penuh()
	elif tombol==KEY_ESCAPE: kembali()
	elif halaman=="jalan":
		match tombol:
			KEY_F:
				senter.visible=not senter.visible
				bunyi("metalClick")
			KEY_J: ganti("jurnal")
			KEY_E,KEY_ENTER: interaksi()
			KEY_H: info(PETUNJUK[tahap],5)
	elif halaman in ["judul","opsi","jeda"]:
		if tombol in [KEY_W,KEY_S,KEY_UP,KEY_DOWN]:
			nomor=posmod(nomor+(-1 if tombol in [KEY_W,KEY_UP] else 1),data_menu().size())
			bunyi("metalClick",1.25,-19)
		elif tombol in [KEY_ENTER,KEY_E,KEY_SPACE]: pilih()
		elif halaman=="opsi" and tombol in [KEY_LEFT,KEY_RIGHT]: ubah(1 if tombol==KEY_RIGHT else -1)
	elif halaman=="saluran":
		if tombol in [KEY_LEFT,KEY_A,KEY_RIGHT,KEY_D]:
			saluran=1+posmod(saluran-1+(-1 if tombol in [KEY_LEFT,KEY_A] else 1),31)
			bunyi("metalClick")
		elif tombol in [KEY_ENTER,KEY_E]:
			if saluran==17:
				tahap=4
				perbarui()
				baca_teks(CERITA[2])
			else:
				bunyi("creak3",0.5)
				info("Hanya desis. Coba tanggal dari kaset.",2.0)
	elif tombol in [KEY_ENTER,KEY_E,KEY_J,KEY_SPACE]:
		if halaman=="baca" and tahap in [4,6] and isi.size()>2:
			dunia.kilat=1.0
			kejut=0.85
			bunyi("creak1",0.48)
		kembali()

func stik(sumbu):
	var daftar=Input.get_connected_joypads()
	if daftar.is_empty(): return 0.0
	var nilai=Input.get_joy_axis(daftar[0],sumbu)
	return nilai if abs(nilai)>0.16 else 0.0

func kamera():
	if halaman=="judul" or (halaman in ["opsi","panduan","kredit"] and asal=="judul"):
		mata.fov=56
		mata.position=Vector3(-55.7+sin(jam*0.09)*0.22,0.05,-96.1)
		mata.look_at(Vector3(-56.05,0.00,-92.65))
		return
	mata.fov=72
	mata.position=Vector3(pemain.position.x,tinggi+sin(langkah)*0.026,pemain.position.z)
	mata.rotation=Vector3(dongak,arah,cos(langkah*0.5)*0.006)

func sasaran(indeks):
	if indeks==6: return TITIK[0]
	if indeks==7: return Vector3(-47.4,-0.1,-101.9)
	if indeks>=8: return CATATAN[indeks-8][0]
	return TITIK[indeks]

func pita_terbuka():
	return tahap==6 and baca==7

func terdekat():
	aktif=-1
	var calon=[6,7] if tahap==6 else [tahap]
	if pita_terbuka(): calon.append(1)
	calon.append_array([8,9,10])
	for i in calon:
		var beda=sasaran(i)-mata.position
		if beda.length()<(2.15 if i<8 else 1.65) and abs(beda.y)<1.9 and -mata.basis.z.dot(beda.normalized())>0.33:
			aktif=i
			break

# Langkah pendek menaiki anak tangga. Periksa ruang kepala sebelum berpindah.
func melangkah(delta,gerak):
	var asal_badan=pemain.global_transform
	if pemain.is_on_floor() and gerak.length()>0.1 and pemain.test_move(asal_badan,gerak*delta):
		var atas=Vector3.UP*0.32
		if not pemain.test_move(asal_badan,atas) and not pemain.test_move(asal_badan.translated(atas),gerak*delta):
			var hasil=KinematicCollision3D.new()
			if pemain.test_move(asal_badan.translated(atas+gerak*delta),-atas,hasil) and hasil.get_normal().y>0.58:
				pemain.position+=atas+gerak*delta+hasil.get_travel()
				pemain.apply_floor_snap()
				return
	pemain.velocity=gerak+Vector3.UP*(pemain.velocity.y-18*delta if not pemain.is_on_floor() else -0.5)
	pemain.move_and_slide()

func _physics_process(delta):
	if halaman!="jalan": return
	waktu+=delta
	arah-=stik(2)*delta*2.4*sensitif
	dongak=clampf(dongak-stik(3)*delta*1.85*sensitif,-1.38,1.38)
	var gerak=Vector3(float(Input.is_key_pressed(KEY_D))-float(Input.is_key_pressed(KEY_A))+stik(0),0,float(Input.is_key_pressed(KEY_S))-float(Input.is_key_pressed(KEY_W))+stik(1)).limit_length().rotated(Vector3.UP,arah)
	var lari=Input.is_key_pressed(KEY_SHIFT) or stik(5)>0.45
	var awal=pemain.position
	melangkah(delta,gerak*(4.65 if lari else 2.52))
	var titik=pemain.position
	if titik.y< -5 or abs(titik.x+40)>93 or titik.z< -152 or titik.z> -52:
		mulai(tahap)
		info("Kembali ke titik terakhir.")
		return
	var jarak=Vector2(awal.x-titik.x,awal.z-titik.z).length()
	tinggi=lerpf(tinggi,titik.y+1.51,1-exp(-17*delta))
	langkah+=jarak*5.1
	jarak_langkah+=jarak
	if jarak_langkah>1.34:
		jarak_langkah=0
		bunyi(("wood" if titik.z< -116 and titik.z> -139 else "grass")+["_000","_001"][randi()%2],randf_range(0.76,0.96),-10 if lari else -14)
	kamera()
	terdekat()
	hantu(delta)

func jalur_bersih(titik):
	var sinar=PhysicsRayQueryParameters3D.create(mata.global_position,titik,1,[pemain.get_rid()])
	return get_world_3d().direct_space_state.intersect_ray(sinar).is_empty()

# Tunggu sampai lorong masuk pandangan. Satu kilasan per kunjungan.
func tampakkan(delta,titik):
	var wujud=dunia.sosok
	var dada=titik+Vector3.UP
	var arah_lihat=dada-mata.position
	if not terlihat and arah_lihat.length()>2.3 and arah_lihat.length()<9.0:
		if -mata.basis.z.dot(arah_lihat.normalized())>0.72 and jalur_bersih(dada):
			terlihat=true
			penampakan=1.45
			wujud.position=titik
			wujud.rotation.y=atan2(arah_lihat.x,arah_lihat.z)
			dunia.kilat=0.62
			kejut=0.38
			bunyi("creak3",0.54,-5)
			info("Empat." if tahap==4 else "Enam.",1.5)
	penampakan=maxf(0,penampakan-delta)
	if arah_lihat.length()<1.6: penampakan=0
	wujud.visible=penampakan>0

func hantu(delta):
	if tahap==4:
		tampakkan(delta,Vector3(-28.48,-0.18,-127.4))
		return
	if tahap!=6: return
	var wujud=dunia.sosok
	if not mengejar:
		tampakkan(delta,Vector3(-30.1,-3.74,-130.5))
	if santai: return
	# Jeda aktif dan jarak aman wajib terpenuhi, termasuk setelah memuat pos.
	tunda=maxf(0,tunda-delta)
	waktu_jejak-=delta
	if waktu_jejak<=0:
		waktu_jejak=0.12
		if jejak.is_empty() or jejak.back().distance_to(pemain.position)>0.2: jejak.append(pemain.position)
	if not mengejar:
		if tunda>0 or penampakan>0 or pemain.position.distance_to(asal_jejak)<4.0: return
		mengejar=true
		wujud.position=asal_jejak
		wujud.visible=true
		bunyi("doorClose_1",0.63)
		info("Sorot dia dengan senter. Jangan berhenti.",3.5)
	var dada=wujud.position+Vector3.UP
	var beda=dada-mata.position
	var dekat=beda.length()<1.0
	var disorot=senter.visible and -mata.basis.z.dot(beda.normalized())>0.93 and beda.length()<12
	var bebas=(dekat or disorot) and jalur_bersih(dada)
	ancaman=clampf(1.0-beda.length()/9,0,1)
	if not jejak.is_empty():
		var tujuan=jejak.front()
		if wujud.position.distance_to(tujuan)>0.02:
			var datar=tujuan-wujud.position
			wujud.rotation.y=atan2(-datar.x,-datar.z)
			wujud.position=wujud.position.move_toward(tujuan,delta*(0.28 if disorot and bebas else 2.16))
		else: jejak.pop_front()
	dunia.bisik.position=dada
	if not dunia.bisik.playing and ancaman>0.14:
		dunia.bisik.pitch_scale=randf_range(0.42,0.65)
		dunia.bisik.play()
	if dekat and bebas:
		bunyi("creak3",0.35,-2)
		mulai(6)
		info("Ia menyusulmu. Lari ke luar atau nyalakan mode santai.",5)

func _process(delta):
	jam+=delta
	dunia.campur(delta,musik,ancaman if halaman=="jalan" else 0.0,halaman)
	jeda=maxf(0,jeda-delta)
	transisi=maxf(0,transisi-delta)
	kejut=maxf(0,kejut-delta)
	var judul=halaman=="judul" or (asal=="judul" and halaman in ["opsi","panduan","kredit"])
	if judul: kamera()
	if judul or halaman=="jalan":
		dunia.hidup(delta,0 if judul else tahap,not judul and pemain.position.z< -117)
		if not judul and randf()<0.055*delta and tahap!=6:
			dunia.kilat=0.75
			dunia.bisik.position=pemain.position+mata.basis.z*3
			dunia.bisik.play()
	lapis.material.set_shader_parameter("hujan",1.0 if judul or pemain.position.z> -115.6 else 0.0)
	lapis.material.set_shader_parameter("menu",1.0 if judul else 0.0)
	lapis.material.set_shader_parameter("gangguan",maxf(kejut,ancaman*0.62) if halaman!="saluran" else 0.65)
	lapis.material.set_shader_parameter("gelap",maxf(transisi,0.67 if halaman not in ["judul","jalan"] else 0))
	layar.queue_redraw()



