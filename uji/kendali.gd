extends SceneTree

func _initialize():
	uji.call_deferred()

func uji():
	var gim = load("res://utama.tscn").instantiate()
	root.add_child(gim)
	gim.mulai(true)
	var tombol := InputEventKey.new()
	tombol.keycode=KEY_W
	tombol.pressed=true
	Input.parse_input_event(tombol)
	await create_timer(0.65).timeout
	assert(gim.drone.position.z<106)
	tombol.pressed=false
	Input.parse_input_event(tombol)
	gim.aksi("jeda")
	var awal = gim.drone.position
	await create_timer(0.1).timeout
	assert(gim.drone.position==awal)
	var stik := InputEventJoypadButton.new()
	stik.button_index=JOY_BUTTON_A
	stik.pressed=true
	gim._input(stik)
	assert(gim.halaman=="main")
	gim.hp.daftar.append("127.0.0.1")
	gim.hp.pilih()
	var klien := HTTPRequest.new()
	klien.timeout=3
	root.add_child(klien)
	var url = "http://"+gim.hp.alamat+gim.hp.jalur
	klien.request(url)
	var hasil = await klien.request_completed
	assert(hasil[1]==200 and hasil[3].get_string_from_utf8().contains("KAMIKAZE FPV"))
	klien.request(url+"?0,0,1,0,kamera",[],HTTPClient.METHOD_POST)
	hasil=await klien.request_completed
	assert(hasil[1]==200 and gim.hp.sumbu.z==1 and gim.luar)
	await create_timer(0.45).timeout
	assert(gim.hp.sumbu==Vector4.ZERO)
	klien.request(url+"salah")
	hasil=await klien.request_completed
	assert(hasil[1]==404)
	gim.hp.tutup()
	gim.queue_free()
	await create_timer(0.3).timeout
	print("LULUS: keyboard, jeda, stik sintetis, HTTP, kamera, putus sambungan, jalur salah")
	quit()

