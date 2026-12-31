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
	gim.mulai(6)
	gim.santai=true
	gim.hantu(11)
	assert(not gim.dunia.sosok.visible)
	gim.santai=false
	gim.hantu(0.1)
	gim.pemain.position.x+=3.0
	gim.kamera()
	gim.tunda=0
	gim.hantu(0.15)
	assert(gim.dunia.sosok.visible)
	gim.pemain.position=gim.dunia.sosok.position
	gim.kamera()
	gim.hantu(0.1)
	assert(gim.tunda==9.0 and not gim.dunia.sosok.visible)
	await create_timer(0.45).timeout
	gim.queue_free()
	await create_timer(0.45).timeout
	print("LULUS: menu, jeda, senter, teka-teki, mode santai, pengejaran, pemulihan")
	quit()

