extends SceneTree

func _initialize():
	jalankan.call_deferred()

func tekan(gim,kode):
	var tombol:=InputEventKey.new()
	tombol.keycode=kode
	tombol.pressed=true
	gim._input(tombol)

func jalankan():
	Engine.set_meta("uji",true)
	var gim=load("res://utama.tscn").instantiate()
	root.add_child(gim)
	gim.simpan=-1
	gim.santai=false
	tekan(gim,KEY_ENTER)
	assert(gim.halaman=="jalan" and gim.tahap==0)
	tekan(gim,KEY_F)
	assert(not gim.senter.visible)
	tekan(gim,KEY_ESCAPE)
	var waktu=gim.waktu
	await create_timer(0.12).timeout
	assert(gim.halaman=="jeda" and gim.waktu==waktu)
	tekan(gim,KEY_ESCAPE)
	gim.mulai(3)
	gim.ganti("saluran")
	tekan(gim,KEY_E)
	assert(gim.tahap==3)
	for i in 5: tekan(gim,KEY_D)
	tekan(gim,KEY_E)
	assert(gim.tahap==4 and gim.halaman=="baca")
	gim.set_physics_process(false)
	gim.kembali()
	gim.tempatkan(Vector3(-28.48,-0.19,-122.7),Vector3(-28.5,1.2,-128))
	gim.hantu(0.02)
	assert(gim.dunia.sosok.visible)
	gim.hantu(2.0)
	gim.hantu(0.02)
	assert(not gim.dunia.sosok.visible)
	gim.mulai(6)
	gim.hantu(0.02)
	assert(gim.dunia.sosok.visible)
	for i in 750: gim.hantu(1.0/60)
	assert(not gim.mengejar and gim.tunda==0)
	gim.pemain.position.x+=4.5
	gim.kamera()
	gim.hantu(0.15)
	assert(gim.dunia.sosok.visible and gim.mengejar)
	gim.pemain.position=gim.dunia.sosok.position
	gim.kamera()
	gim.hantu(0.1)
	assert(gim.tunda==5.0 and not gim.dunia.sosok.visible)
	gim.nomor=2
	gim.ubah(1)
	gim.pemain.position.x+=5
	gim.kamera()
	gim.hantu(11)
	assert(gim.santai and not gim.mengejar)
	gim.volume=7
	gim.atur_volume()
	gim.musik=7
	gim.ganti("judul")
	for efek in gim.suara.values(): efek.stop()
	gim.dunia.bisik.stop()
	await create_timer(0.3).timeout
	var puncak=-200.0
	for i in 30:
		await create_timer(0.035).timeout
		puncak=maxf(puncak,AudioServer.get_bus_peak_volume_left_db(0,0))
	print("Puncak bus ",puncak," dB")
	assert(puncak> -45.0 and puncak<0.0)
	assert(gim.dunia.musik.playing and gim.dunia.suara_malam.playing)
	gim.musik=0
	gim.dunia.campur(0.1,0,0,"jalan")
	assert(gim.dunia.musik.volume_linear<0.0001)
	gim.volume=0
	gim.atur_volume()
	assert(AudioServer.is_bus_mute(0))
	gim.queue_free()
	await create_timer(0.45).timeout
	print("LULUS: menu, jeda, senter, teka-teki, mode santai, pengejaran, pemulihan")
	quit()

