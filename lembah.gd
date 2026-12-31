extends Node3D

var pustaka := {}
var ukuran := {}
var lalu_lintas := []
var matahari := DirectionalLight3D.new()
var lingkungan := Environment.new()
var waktu := 0.0

# Semua model berasal dari GLB. Pusatkan titik pijak agar skala paket berbeda tetap cocok.
func batas(node: Node3D, induk := Transform3D.IDENTITY) -> AABB:
	var ruang := AABB()
	var lokal := induk * node.transform
	if node is MeshInstance3D:
		ruang = lokal * node.get_aabb()
	for anak in node.get_children():
		if anak is Node3D:
			var bagian := batas(anak,lokal)
			if bagian.size.length()>0:
				ruang = bagian if ruang.size.length()==0 else ruang.merge(bagian)
	return ruang

func pasang(nama: String, titik: Vector3, panjang: float, arah:=0.0, padat:=false) -> Node3D:
	if not pustaka.has(nama):
		pustaka[nama] = load("res://aset/"+nama+".glb")
	var benda = pustaka[nama].instantiate()
	var wadah := Node3D.new()
	add_child(wadah)
	wadah.add_child(benda)
	if not ukuran.has(nama):
		ukuran[nama] = batas(benda)
	var kotak: AABB = ukuran[nama]
	var skala := panjang / kotak.size[kotak.size.max_axis_index()]
	benda.scale *= skala
	benda.position -= Vector3(kotak.get_center().x,kotak.position.y,kotak.get_center().z)*skala
	wadah.position = titik
	wadah.rotation_degrees.y = arah
	if padat:
		var badan := StaticBody3D.new()
		wadah.add_child(badan)
		var bentuk := CollisionShape3D.new()
		badan.add_child(bentuk)
		bentuk.shape = BoxShape3D.new()
		var sisi := kotak.size*skala
		bentuk.shape.size = sisi*Vector3(0.83,1,0.83)
		bentuk.position.y = sisi.y/2
	return wadah

func warnai(wadah,warna):
	var bahan := StandardMaterial3D.new()
	bahan.albedo_color = Color(warna)
	bahan.roughness = 1.0
	for bagian in wadah.find_children("*","MeshInstance3D",true,false):
		bagian.material_override = bahan

func suasana(senja:bool):
	var langit = lingkungan.sky.sky_material
	langit.sky_curve = 0.22
	langit.sky_top_color = Color("343059" if senja else "2674aa")
	langit.sky_horizon_color = Color("ffaf76" if senja else "c2e4f2")
	langit.ground_horizon_color = langit.sky_horizon_color
	matahari.light_color = Color("ffad78" if senja else "fff1d5")
	matahari.rotation_degrees = Vector3(-17 if senja else -42,-38,0)
	lingkungan.fog_light_color = Color("ef9971" if senja else "9cbacf")
	lingkungan.ambient_light_color = Color("b1a2d9" if senja else "cee0ff")

func _ready():
	var dunia := WorldEnvironment.new()
	lingkungan.background_mode = Environment.BG_SKY
	lingkungan.sky = Sky.new()
	lingkungan.sky.sky_material = ProceduralSkyMaterial.new()
	lingkungan.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	lingkungan.ambient_light_energy = 0.32
	lingkungan.fog_enabled = true
	lingkungan.fog_density = 0.004
	dunia.environment = lingkungan
	add_child(dunia)
	matahari.shadow_enabled = true
	matahari.directional_shadow_max_distance = 95
	matahari.light_energy = 0.32
	add_child(matahari)
	suasana(false)
	var acak := RandomNumberGenerator.new()
	acak.seed = 824
	var dasar := pasang("ground_grass",Vector3.ZERO,500)
	warnai(dasar,"849654")
	dasar.scale.y = 0.003
	dasar.position.y = -ukuran.ground_grass.size.y*1.5/ukuran.ground_grass.size.x
	for i in 54:
		var sudut := i*TAU/54
		var tempat := Vector3(cos(sudut),0,sin(sudut))*acak.randf_range(148,183)
		pasang("rock_tallA" if i%3 else "rock_largeA",tempat-Vector3.UP*18,acak.randf_range(43,77),i*37)
	for i in 530:
		var x := acak.randf_range(-134,134)
		var z := acak.randf_range(-134,134)
		if (abs(x)<43 and (abs(x)<19 or i%4!=0 or abs(z)<10 or abs(z)>77)) or abs(z)<7:
			continue
		if abs(x)<43: x=sign(x)*21
		var jenis = ["tree_pineDefaultA","tree_pineTallA_detailed","tree_pineRoundC","survival/tree-autumn-tall","rock_largeA"][i%5]
		pasang(jenis,Vector3(x,0,z),acak.randf_range(4,16),i*83,true)
	for i in 320:
		var x := acak.randf_range(-48,48)
		var z := acak.randf_range(-112,112)
		if absf(x)<6: continue
		pasang(["grass_large","flower_yellowA","survival/patch-grass-large"][i%3],Vector3(x,0.02,z),acak.randf_range(0.6,3.7),i*29)
	# Jalan memanjang melewati pos bantuan dan kompleks industri.
	for i in range(-6,6):
		var jalan := pasang("roadStraightLong",Vector3(0,0.01,12+i*24),24)
		var sisi:Vector3 = ukuran.roadStraightLong.size
		if sisi.x>sisi.z: jalan.rotation_degrees.y = 90
		warnai(jalan,"323d48")
		jalan.scale.y = 0.055
	for i in range(-5,6):
		for s in [-1,1]:
			var z := i*21.0
			var x:float = s*32
			if (i+s)%3==0:
				pasang("city-industrial/chimney-large",Vector3(x,0,z),22,0,true)
				pasang("city-industrial/detail-tank",Vector3(x+7,0,z),7,0,true)
			elif (i+s)%3==1 or i<0:
				pasang("city-industrial/building-"+["a","f","l"][abs(i+s)%3],Vector3(x,0,z),17,90*s,true)
			else:
				for j in 4:
					pasang("tree_pineTallA_detailed",Vector3(x+acak.randf_range(-6,6),0,z+j*4),acak.randf_range(7,14),i*61,true)
			pasang("lightPostModern",Vector3(6*s,0,z+4),6,90*s,true)
			pasang("barrierRed",Vector3(5*s,0,z+1),3,90,true)
	for z in [-84,0,84]:
		pasang("tent_detailedOpen",Vector3(14,0,z),7,-90,true)
		pasang("radarEquipment",Vector3(19,0,z+6),6,0,true)
		pasang("flagCheckers",Vector3(10,0,z+5),4)
		pasang("car/firetruck",Vector3(-13,0,z),7,90,true)
		pasang("car/ambulance",Vector3(13,0,z-7),5,0,true)
	for i in 8:
		var jenis = ["ambulance","truck","kart-oobi","firetruck"][i%4]
		var mobil := pasang("car/"+jenis,Vector3.ZERO,2.5 if i%4==2 else 5.4)
		lalu_lintas.append([mobil,i])
	for i in 12:
		var orang := pasang("mini-characters/character-"+("male-b" if i%2 else "female-a"),Vector3.ZERO,1.8)
		var gerak = orang
		var animasi = gerak.find_children("*","AnimationPlayer",true,false)
		if animasi.size() and animasi[0].has_animation("walk"):
			animasi[0].get_animation("walk").loop_mode = Animation.LOOP_LINEAR
			animasi[0].play("walk")
		lalu_lintas.append([orang,i+8])
	bergerak(0)

func bergerak(delta):
	waktu += delta
	for data in lalu_lintas:
		var unit = data[0]
		var i:int = data[1]
		if i<8:
			var arah := 1 if i%2 else -1
			unit.position = Vector3(2*arah,0.03,arah*(fposmod(waktu*8+i*32,256)-128))
			unit.rotation.y = PI if arah<0 else 0.0
		else:
			var fase := fposmod(waktu*1.4+i*7,38)
			unit.position = Vector3(8 if i%2 else -8,0,(i-13.5)*16+absf(fase-19)-9)
			unit.rotation.y = PI if fase<19 else 0.0


