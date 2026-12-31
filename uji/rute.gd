extends SceneTree
var g
var gagal=false
func _initialize():
	jalan.call_deferred()

func ke(x,z):
	var titik=Vector2(x,z)
	var lama=g.pemain.position
	for i in 540:
		var arah=titik-Vector2(g.pemain.position.x,g.pemain.position.z)
		if arah.length()<0.06: break
		g.melangkah(1.0/60,Vector3(arah.x,0,arah.y).normalized()*2.52)
		if i%45==44:
			if lama.distance_to(g.pemain.position)<0.04: break
			lama=g.pemain.position
	for i in 10: g.melangkah(1.0/60,Vector3.ZERO)
	var p=g.pemain.position
	if Vector2(p.x,p.z).distance_to(titik)>0.15:
		print("MACET ",p," ke ",titik)
		gagal=true
	else: print("OK ",p)

func pakai(i):
	g.tinggi=g.pemain.position.y+1.51
	g.kamera()
	g.mata.look_at(g.sasaran(i))
	g.terdekat()
	print("aksi ",i," hasil ",g.aktif)
	if i!=g.aktif:
		gagal=true
		return
	g.interaksi()
	if g.halaman=="saluran":
		g.saluran=17
		var e=InputEventKey.new()
		e.pressed=true
		e.keycode=KEY_E
		g._input(e)
	if g.halaman=="baca":g.kembali()

func jalan():
	Engine.set_meta("uji",true)
	g=load("res://utama.tscn").instantiate()
	root.add_child(g)
	g.set_physics_process(false)
	g.baca=0
	g.mulai(0)
	await physics_frame
	await physics_frame
	ke(-57.8,-94.75)
	pakai(0)
	ke(-45.5,-99)
	ke(-45.6,-104.2)
	ke(-50.2,-104.35)
	pakai(1)
	ke(-52.75,-104.22)
	pakai(8)
	ke(-50.2,-104.35)
	ke(-28.48,-104.25)
	ke(-28.48,-116.65)
	pakai(2)
	ke(-28.48,-121)
	ke(-25.3,-120.4)
	pakai(3)
	ke(-28.48,-121)
	ke(-30.72,-121)
	pakai(9)
	ke(-28.48,-121)
	ke(-28.48,-126.5)
	ke(-35.75,-126.5)
	if g.pemain.position.y<3: gagal=true
	ke(-36,-134.09)
	ke(-33.2,-134.09)
	ke(-32.3,-132.25)
	pakai(4)
	ke(-33.2,-134.09)
	ke(-36,-134.09)
	ke(-35.75,-126.5)
	ke(-28.48,-126.5)
	ke(-28.48,-128.3)
	ke(-35.85,-128.3)
	ke(-35.85,-126.5)
	ke(-29.48,-126.5)
	ke(-29.48,-123.65)
	pakai(10)
	ke(-29.48,-130.5)
	ke(-35.9,-130.5)
	pakai(5)
	if g.tahap!=6: gagal=true
	ke(-29.48,-130.5)
	ke(-29.48,-126.5)
	ke(-35.85,-126.5)
	ke(-35.85,-128.3)
	ke(-28.48,-128.3)
	ke(-28.48,-116)
	ke(-28.48,-104.22)
	ke(-46,-104.22)
	ke(-46,-101.9)
	pakai(7)
	if g.akhir!=1 or g.halaman!="akhir": gagal=true
	g.mulai(6)
	g.tempatkan(Vector3(-46,-1.24,-101.9),g.TITIK[0])
	ke(-45.5,-99)
	ke(-57.8,-94.75)
	pakai(6)
	if g.akhir!=0 or g.halaman!="akhir": gagal=true
	g.mulai(6)
	g.tempatkan(Vector3(-50.2,-1.23,-104.35),g.TITIK[1])
	if g.baca!=7: gagal=true
	g.baca=3
	g.terdekat()
	if g.aktif==1: gagal=true
	g.baca=7
	pakai(1)
	if g.akhir!=2 or g.halaman!="akhir": gagal=true
	await create_timer(0.4).timeout
	g.queue_free()
	await create_timer(0.65).timeout
	print("GAGAL" if gagal else "LULUS")
	quit(1 if gagal else 0)



