extends Node3D

const AWAL := Vector3(0,7,110)
const POS := [Vector3(0,7,83),Vector3(-12,9,47),Vector3(13,13,0),Vector3(0,6,-42),Vector3(12,7,-84),Vector3(-18,17,-107),Vector3(-14,8,-41),Vector3(0,8,0),Vector3(13,8,84)]
const MENU := ["Misi bantuan","Terbang bebas","Panduan kendali","Hubungkan HP","Tentang","Keluar"]
const PANEL := ["menu","jeda"]
var lembah := preload("res://lembah.gd").new()
var hp := preload("res://ponsel.gd").new()
var layar := preload("res://layar.gd").new()
var drone := CharacterBody3D.new()
var kamera := Camera3D.new()
var model: Node3D
var halaman := "menu"
var asal := "menu"
var pilihan := 0
var bebas := false
var luar := false
var senja := false
var pos := 0
var durasi := 0.0
var rekor := 0.0
var isi := 0.0
var kebal := 0.0
var putaran := 0.0
var jam := 0.0
var musik: AudioStreamPlayer
var mesin: AudioStreamPlayer
var bentur: AudioStreamPlayer
var tanda: AudioStreamPlayer
var pengaturan := ConfigFile.new()
var volume := 7

func bunyi(berkas:String, db:float, ulang:=false):
	var pemutar := AudioStreamPlayer.new()
	pemutar.stream = load("res://aset/"+berkas)
	pemutar.volume_db = db
	add_child(pemutar)
	if ulang:
		if pemutar.stream is AudioStreamWAV:
			pemutar.stream.loop_end = pemutar.stream.get_length()*pemutar.stream.mix_rate
			pemutar.stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
		else:
			pemutar.stream.loop = true
		pemutar.play()
	return pemutar

func _ready():
	pengaturan.load("user://pilot.cfg")
	rekor = pengaturan.get_value("misi","rekor",0.0)
	volume = pengaturan.get_value("audio","volume",7)
	atur_suara(0)
	add_child(lembah)
	add_child(drone)
	var bentuk := CollisionShape3D.new()
	bentuk.shape = SphereShape3D.new()
	bentuk.shape.radius = 0.36
	drone.add_child(bentuk)
	model = lembah.pasang("drone",Vector3.ZERO,1.65)
	model.reparent(drone)
	drone.position = AWAL
	add_child(kamera)
	kamera.current = true
	add_child(hp)
	hp.tombol.connect(aksi)
	add_child(layar)
	musik = bunyi("musik.ogg",-13,true)
	mesin = bunyi("mesin.wav",-20,true)
	tanda = bunyi("pos.wav",-9)
	bentur = bunyi("bentur.wav",-12)
	bidik_kamera()

func atur_suara(perubahan):
	volume = clampi(volume+perubahan,0,10)
	AudioServer.set_bus_mute(0,volume==0)
	AudioServer.set_bus_volume_db(0,linear_to_db(pow(volume/10.0,2)))
	if perubahan:
		pengaturan.set_value("audio","volume",volume)
		pengaturan.save("user://pilot.cfg")

func daftar():
	return MENU if halaman=="menu" else ["Lanjutkan","Ulang dari awal","Panduan kendali","Hubungkan HP","Tentang","Menu utama"]

func mulai(latihan):
	bebas = latihan
	halaman = "main"
	pilihan = 0
	pos = 0
	durasi = 0
	isi = 0
	kebal = 0
	drone.position = AWAL
	drone.velocity = Vector3.ZERO
	drone.rotation = Vector3.ZERO
	putaran = 0
	model.position = Vector3.DOWN*0.32
	model.scale = Vector3.ONE

func aksi(nama:String):
	match nama:
		"mulai":
			if halaman=="jeda" or (halaman=="hp" and asal=="jeda"):
				halaman="main"
			elif halaman!="main":
				mulai(false)
		"ulang": mulai(bebas)
		"kamera": luar = not luar
		"jeda":
			pilihan = 0
			match halaman:
				"main": halaman="jeda"
				"jeda": halaman="main"
				"menu": pilihan=5
				"selesai": halaman="menu"
				_: halaman=asal
		"hp","bantuan","tentang":
			asal = halaman if halaman in PANEL else "jeda" if halaman=="main" else "menu"
			halaman = nama
			if nama=="hp": hp.buka()
		"pilih":
			if halaman in PANEL:
				match pilihan:
					0: aksi("mulai")
					1: mulai(true if halaman=="menu" else bebas)
					2: aksi("bantuan")
					3: aksi("hp")
					4: aksi("tentang")
					5:
						if halaman=="menu": get_tree().quit()
						else:
							halaman="menu"
							pilihan=0
			elif halaman=="selesai": mulai(false)
			elif halaman=="hp" and hp.aktif(): aksi("mulai")
			else: aksi("jeda")

func _input(e):
	if e is InputEventMouseMotion or e is InputEventMouseButton:
		if halaman in PANEL and e.position.x>60 and e.position.x<460:
			var indeks := floori((e.position.y-286)/49)
			if indeks in range(6):
				pilihan = indeks
				if e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT: aksi("pilih")
		return
	if not (e is InputEventKey or e is InputEventJoypadButton) or not e.is_pressed() or e.is_echo(): return
	var tombol = e.keycode if e is InputEventKey else {JOY_BUTTON_A:KEY_ENTER,JOY_BUTTON_B:KEY_ESCAPE,JOY_BUTTON_START:KEY_ENTER if halaman=="menu" else KEY_ESCAPE,JOY_BUTTON_X:KEY_C,JOY_BUTTON_Y:KEY_R,JOY_BUTTON_DPAD_UP:KEY_UP,JOY_BUTTON_DPAD_DOWN:KEY_DOWN,JOY_BUTTON_DPAD_LEFT:KEY_LEFT,JOY_BUTTON_DPAD_RIGHT:KEY_RIGHT,JOY_BUTTON_LEFT_SHOULDER:KEY_T,JOY_BUTTON_RIGHT_SHOULDER:KEY_H}.get(e.button_index,0)
	match tombol:
		KEY_ENTER,KEY_KP_ENTER: aksi("pilih")
		KEY_ESCAPE,KEY_P: aksi("jeda")
		KEY_H: aksi("hp")
		KEY_C: aksi("kamera")
		KEY_R: aksi("ulang")
		KEY_F1: aksi("bantuan")
		KEY_T:
			senja = not senja
			lembah.suasana(senja)
		KEY_F11:
			var jendela := get_window()
			jendela.mode = Window.MODE_FULLSCREEN if jendela.mode==Window.MODE_WINDOWED else Window.MODE_WINDOWED
		KEY_UP,KEY_W,KEY_DOWN,KEY_S:
			if halaman in PANEL: pilihan=posmod(pilihan+(-1 if tombol in [KEY_UP,KEY_W] else 1),6)
		KEY_LEFT,KEY_RIGHT:
			if halaman=="hp" and hp.daftar.size():
				hp.nomor = posmod(hp.nomor+(1 if tombol==KEY_RIGHT else -1),hp.daftar.size())
				hp.pilih()
			else: atur_suara(1 if tombol==KEY_RIGHT else -1)
		KEY_BACKSPACE:
			if halaman=="hp":
				hp.tutup()
				aksi("jeda")

func kendali() -> Vector4:
	var nilai := hp.sumbu
	var stik := Input.get_connected_joypads()
	if stik.size():
		for i in 4:
			var analog := Input.get_joy_axis(stik[0],i)
			if absf(analog)>0.14: nilai[i] = analog
	var pasangan := [[KEY_Q,KEY_E],[KEY_SPACE,KEY_SHIFT],[KEY_A,KEY_D],[KEY_W,KEY_S]]
	for i in 4:
		for j in 2:
			if Input.is_key_pressed(pasangan[i][j]): nilai[i]=j*2-1
	return nilai

func _physics_process(delta):
	if halaman!="main": return
	durasi += delta
	kebal = maxf(0,kebal-delta)
	var masukan := kendali()
	# Respons arkade dengan inersia. Arah mendatar mengikuti putaran kamera.
	putaran -= masukan.x*delta*2.1
	var datar := Vector2(masukan.z,masukan.w).limit_length()
	var laju := Vector3(datar.x*18,-masukan.y*8,datar.y*18).rotated(Vector3.UP,putaran)
	drone.velocity = drone.velocity.lerp(laju,1-exp(-3.5*delta))
	drone.rotation.y = putaran
	drone.rotation.z = lerpf(drone.rotation.z,-datar.x*0.32,1-exp(-5*delta))
	drone.rotation.x = lerpf(drone.rotation.x,datar.y*0.16,1-exp(-5*delta))
	var kena := drone.move_and_collide(drone.velocity*delta)
	var awal := drone.position
	drone.position = awal.clamp(Vector3(-122,0.6,-124),Vector3(122,64,124))
	if kena or awal!=drone.position:
		if kebal<=0 and drone.velocity.length()>5:
			bentur.play()
			kebal=1.2
			if not bebas: durasi+=3
		drone.velocity *= -0.25
	if bebas: return
	# Pemain mempertahankan posisi sampai data pos selesai dikirim.
	if drone.position.distance_to(POS[pos])<5 and drone.velocity.length()<4:
		isi += delta
		if isi>=1.2:
			tanda.play()
			isi=0
			pos+=1
			if pos==POS.size():
				halaman="selesai"
				if rekor==0 or durasi<rekor:
					rekor=durasi
					pengaturan.set_value("misi","rekor",rekor)
					pengaturan.save("user://pilot.cfg")
	else: isi=0

func bidik_kamera():
	if halaman=="menu" or (halaman in ["hp","tentang","bantuan"] and asal=="menu"):
		model.visible=true
		drone.rotation=Vector3(0.1,3.82+sin(jam*0.34)*0.48,-0.14)
		drone.position=Vector3(1.66,8+sin(jam*1.6)*0.09,80)
		model.scale=Vector3.ONE*1.74
		model.position=Vector3.DOWN*0.62
		kamera.fov=50
		kamera.position=Vector3(0,9,85)
		kamera.look_at(Vector3(0,8,80))
	else:
		kamera.fov=74
		model.visible=luar
		kamera.transform=drone.transform
		if luar:
			kamera.position+=Vector3(0,1.45,4.3).rotated(Vector3.UP,putaran)
			var cek := PhysicsRayQueryParameters3D.create(drone.position,kamera.position,1,[drone.get_rid()])
			var tabrak := get_world_3d().direct_space_state.intersect_ray(cek)
			if tabrak:
				kamera.position=drone.position.lerp(tabrak.position,0.88)
				model.visible=kamera.position.distance_to(drone.position)>1.1
			kamera.look_at(drone.position+Vector3.UP*0.3)
		else:
			kamera.rotate_object_local(Vector3.RIGHT,-0.09)

func _process(delta):
	jam+=delta
	if halaman in ["main","menu"]: lembah.bergerak(delta)
	mesin.stream_paused=halaman!="main"
	mesin.pitch_scale=1.6+drone.velocity.length()*0.055
	musik.volume_db=-22 if halaman=="main" else -13
	bidik_kamera()
	layar.queue_redraw()



