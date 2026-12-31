extends SceneTree
func _initialize():
	jalankan.call_deferred()

func foto(nama):
	for i in 4: await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://dok/"+nama+".png")

func jalankan():
	var gim = load("res://utama.tscn").instantiate()
	root.add_child(gim)
	gim.layar.LOGO.get_image().save_png("res://dok/logo.png")
	assert(gim.lembah.lalu_lintas[8][0].find_children("*","AnimationPlayer",true,false)[0].is_playing())
	await foto("menu")
	gim.aksi("bantuan")
	await foto("panduan")
	gim.aksi("tentang")
	await foto("tentang")
	gim.mulai(false)
	await foto("fpv")
	gim.aksi("kamera")
	gim.aksi("jeda")
	await foto("jeda")
	gim.aksi("jeda")
	gim.lembah.suasana(true)
	gim.drone.position=Vector3(2,11,20)
	await foto("senja")
	gim.mulai(true)
	gim.lembah.suasana(false)
	gim.drone.position=Vector3(0,5,12)
	await foto("bebas")
	gim.halaman="hp"
	gim.hp.alamat="192.168.1.7:8793"
	var qr := QrCode.new()
	gim.hp.kode=qr.get_texture("http://192.168.1.7:8793/00000000000000000000000000000000")
	qr.free()
	await foto("hp")
	gim.hp.tutup()
	gim.mulai(false)
	gim.rekor=0.01
	gim.set_physics_process(false)
	for titik in gim.POS:
		var awal = gim.pos
		for i in 1800:
			var beda = titik-gim.drone.position
			var cepat = beda.limit_length(11.0)
			gim.hp.sumbu=Vector4(0,-cepat.y/8,cepat.x/18,cepat.z/18).clamp(Vector4.ONE * -1,Vector4.ONE)
			gim._physics_process(1.0/60)
			if gim.pos>awal: break
		print("Pos ",gim.pos," waktu ",gim.durasi)
		assert(gim.pos>awal)
	assert(gim.halaman=="selesai")
	gim.rekor=gim.durasi
	await foto("selesai")
	gim.queue_free()
	await create_timer(0.35).timeout
	print("LULUS")
	quit()




