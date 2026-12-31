extends SceneTree
func _initialize():
	jalan.call_deferred()
func foto(nama):
	if root.get_child(0).halaman=="jalan":root.get_child(0).terdekat()
	for i in 4: await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://dok/"+nama+".png")

func jalan():
	Engine.set_meta("uji",true)
	var g=load("res://utama.tscn").instantiate()
	root.add_child(g)
	g.simpan=-1
	g.baca=0
	g.musik=7
	g.volume=7
	g.tamat=0
	g.bantuan=true
	g.santai=false
	g.set_physics_process(false)
	await foto("judul")
	g.mulai(0)
	g.transisi=0
	await foto("awal")
	g.tempatkan(Vector3(-57.4,-1.28,-94.98),g.TITIK[0])
	g.terdekat()
	await foto("bilik")
	g.interaksi()
	await foto("cerita")
	g.mulai(1)
	g.transisi=0
	g.tempatkan(Vector3(-54.5,-1.28,-97.7),Vector3(-50,0,-102))
	await foto("van")
	g.mulai(2)
	g.transisi=0
	g.tempatkan(Vector3(-32,-1.15,-106.8),Vector3(-31,1.8,-120))
	await foto("rumah")
	g.mulai(3)
	g.transisi=0
	g.tempatkan(Vector3(-27,-0.18,-121.55),g.TITIK[3])
	await foto("ruang")
	g.ganti("saluran")
	await foto("saluran")
	g.mulai(4)
	g.transisi=0
	g.tempatkan(Vector3(-28.48,-0.19,-126.6),Vector3(-32,1.95,-126.8))
	await foto("tangga")
	g.tempatkan(Vector3(-33.95,3.38,-133.52),g.TITIK[4])
	await foto("kamar")
	g.mulai(5)
	g.transisi=0
	g.tempatkan(Vector3(-32.4,-3.74,-129.6),g.TITIK[5])
	await foto("bawah")
	g.mulai(4)
	g.transisi=0
	g.tempatkan(Vector3(-28.5,-0.19,-122.7),Vector3(-28.5,1.2,-128))
	g.hantu(0.02)
	await foto("sosok")
	g.ganti("jurnal")
	await foto("jurnal")
	g.ganti("jeda")
	await foto("jeda")
	g.ganti("opsi")
	await foto("opsi")
	g.queue_free()
	await create_timer(0.3).timeout
	quit()



