extends Node3D

var lingkungan := Environment.new()
var bulan := DirectionalLight3D.new()
var bilik: OmniLight3D
var teras: OmniLight3D
var televisi: OmniLight3D
var sekering: OmniLight3D
var lorong: OmniLight3D
var pintu: Node3D
var sosok: Node3D
var waktu := 0.0
var kilat := 0.0
var terbuka := false
var rumah: Node3D
var musik := AudioStreamPlayer.new()
var suara_malam: AudioStreamPlayer
var telepon := AudioStreamPlayer3D.new()
var bisik := AudioStreamPlayer3D.new()

func _ready():
	rumah = preload("res://seni/rumah.glb").instantiate()
	add_child(rumah)
	# GLB rumah hanya memuat pintu dan roda. Bodi dari berkas Blender memakai koordinat yang sama.
	var bodi = preload("res://seni/van.glb").instantiate()
	add_child(bodi)
	for bagian in bodi.find_children("*","MeshInstance3D",true,false):
		atur_kaca(bagian)
	# Abaikan jaring, tirai, rumput, dan detail yang bisa menjebak pemain.
	for benda in rumah.find_children("*","MeshInstance3D",true,false):
		var nama := str(benda.name)
		if nama.begins_with("Puerta_"): atur_kaca(benda)
		if nama=="Telefono":
			var pusat=Vector3(-57.795,0,-92.675)
			benda.global_transform=Transform3D(Basis(Vector3.UP,PI),pusat*2)*benda.global_transform
		if nama=="Puerta":
			pintu=benda
			continue
		if nama.begins_with("Fondo"): benda.visible=false
		for awal in ["Casa","Piso","Plane_06","Carretera","Patio","Muro","Barandal","Columnas","Pared","Escalera","Pisina","Mesa","Librero","Estanteria","Estufa","Refrigerador","Sillon","Cama","Cofre","Closet","Ventana","Telefono","Poste","Rueda","Puerta_","Bote"]:
			if nama.begins_with(awal) or nama=="E":
				pasang_tabrakan(benda)
				break
	# Batas van dan daun pintu terpisah dari detail dekorasi.
	penghalang(Vector3(-50.09,0,-101.92),Vector3(5.82,2.32,2.36))
	penghalang(Vector3(-28.49,0.88,-117.97),Vector3(0.96,2.15,0.05)).name="Kunci"
	var langit := ProceduralSkyMaterial.new()
	langit.sky_top_color=Color("050818")
	langit.sky_horizon_color=Color("495965")
	langit.ground_horizon_color=langit.sky_horizon_color
	langit.sky_curve=0.22
	lingkungan.background_mode=Environment.BG_SKY
	lingkungan.sky=Sky.new()
	lingkungan.sky.sky_material=langit
	lingkungan.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR
	lingkungan.ambient_light_color=Color("97a9c7")
	lingkungan.ambient_light_energy=0.22
	lingkungan.fog_enabled=true
	lingkungan.fog_light_color=Color("526373")
	lingkungan.fog_light_energy=0.72
	lingkungan.fog_density=0.028
	var dunia := WorldEnvironment.new()
	dunia.environment=lingkungan
	add_child(dunia)
	add_child(bulan)
	bulan.rotation_degrees=Vector3(-40,-35,0)
	bulan.light_color=Color("a9c9ff")
	bulan.shadow_enabled=true
	bulan.directional_shadow_max_distance=52
	bulan.light_energy=0.16
	bilik=cahaya(Vector3(-57.8,0.57,-93.42),"ff5133",4,2.2)
	teras=cahaya(Vector3(-27.5,1.58,-117.26),"ffa358",7,2.6)
	televisi=cahaya(Vector3(-25.1,1,-119.9),"88deff",4,0.1)
	sekering=cahaya(Vector3(-36.32,-2.35,-130.39),"ff351f",4,1.1)
	lorong=cahaya(Vector3(-31.8,5.68,-126.6),"ff8144",7,0.6)
	cahaya(Vector3(-50.3,0.4,-105.1),"82faff",4.2,1.3)
	cahaya(Vector3(-32,4.75,-130),"ffc170",4,1.3)
	cahaya(Vector3(-31.7,1.9,-120.6),"ff9a50",5,0.8)
	cahaya(Vector3(-25.5,5.31,-121.2),"ff9141",6,1.4)
	cahaya(Vector3(-29,-2,-123),"4bbfc9",5,0.6)
	cahaya(Vector3(-35,0.85,-126.5),"6eddd5",4,0.47)
	cahaya(Vector3(-29.4,1.45,-128.6),"ee7928",6,0.85)
	for x in [-72,-43,-17,9]:
		cahaya(Vector3(x,4.7,-96),"ffd298",10,0.65)
	var figur = preload("res://seni/sosok.glb").instantiate()
	sosok=Node3D.new()
	add_child(sosok)
	sosok.add_child(figur)
	var hitam:=StandardMaterial3D.new()
	hitam.albedo_color=Color("070608")
	hitam.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
	for bagian in figur.find_children("*","MeshInstance3D",true,false):
		bagian.material_override=hitam
	for gerak in figur.find_children("*","AnimationPlayer",true,false):
		gerak.get_animation("Animation").loop_mode=Animation.LOOP_LINEAR
		gerak.play("Animation")
		gerak.speed_scale=0.55
	sosok.scale=Vector3(1.2,1.45,1.2)
	sosok.visible=false
	suara_malam=AudioStreamPlayer.new()
	add_child(suara_malam)
	suara_malam.stream=preload("res://suara/malam.ogg")
	suara_malam.stream.loop=true
	suara_malam.volume_db=-4
	suara_malam.play()
	add_child(musik)
	musik.stream=preload("res://suara/hutan.ogg")
	musik.stream.loop=true
	musik.pitch_scale=0.62
	musik.volume_db=-9
	musik.play()
	add_child(telepon)
	telepon.stream=preload("res://suara/dering.ogg")
	telepon.stream.loop=true
	telepon.position=Vector3(-57.8,0,-93)
	telepon.unit_size=6
	telepon.volume_db=-10
	telepon.pitch_scale=0.80
	telepon.max_distance=56
	add_child(bisik)
	bisik.stream=preload("res://suara/creak3.ogg")
	bisik.unit_size=4
	bisik.pitch_scale=0.48

func pasang_tabrakan(benda):
	var badan := StaticBody3D.new()
	add_child(badan)
	var bentuk:=CollisionShape3D.new()
	var segitiga = benda.mesh.create_trimesh_shape()
	segitiga.backface_collision=true
	bentuk.shape=segitiga
	badan.add_child(bentuk)
	badan.global_transform=benda.global_transform

func penghalang(titik,sisi):
	var badan:=StaticBody3D.new()
	add_child(badan)
	badan.position=titik
	var bentuk:=CollisionShape3D.new()
	bentuk.shape=BoxShape3D.new()
	bentuk.shape.size=sisi
	badan.add_child(bentuk)
	return badan

func cahaya(titik,warna,jarak,daya):
	var lampu:=OmniLight3D.new()
	add_child(lampu)
	lampu.position=titik
	lampu.light_color=Color(warna)
	lampu.light_energy=daya
	lampu.omni_range=jarak
	lampu.omni_attenuation=1.25
	lampu.light_specular=0.25
	return lampu

func buka(ya:bool):
	terbuka=ya
	pintu.visible=not ya
	$Kunci.collision_layer=0 if ya else 1

func hidup(delta, tahap, di_dalam):
	waktu+=delta
	kilat=maxf(0,kilat-3*delta)
	bulan.light_energy=0.082+kilat*1.15
	lingkungan.fog_density=lerpf(lingkungan.fog_density,0.013 if di_dalam else 0.029,delta*3)
	lingkungan.fog_light_energy=0.72+kilat*0.5
	suara_malam.volume_db=lerpf(suara_malam.volume_db,-15 if di_dalam else -4,1-exp(-3*delta))
	televisi.light_energy=(1.25+0.3*sin(waktu*45)+0.25*cos(waktu*67)) if tahap in [2,3,5] else 0.06
	bilik.light_energy=1.45+0.5*sin(waktu*5) if tahap in [0,6] else 0.38
	teras.light_energy=2.3 if fmod(waktu,7)>0.12 else 0.08
	sekering.light_energy=0.45+0.4*sin(4*waktu) if tahap<5 else 0.04
	lorong.light_energy=1.5 if tahap>=4 else 0.34





# Perubahan nada mengikuti jarak pengejar. Jeda dan dialog tetap memiliki latar.
func campur(delta, level, ancaman, halaman):
	var redup = 5.0 if halaman in ["jeda","baca","jurnal"] else 0.0
	var bobot = 1.0-exp(-2.0*delta)
	var sasaran = db_to_linear(-9.0+4*ancaman-redup)*level/7.0
	musik.volume_linear=lerpf(musik.volume_linear,sasaran,bobot) if level>0 else 0.0
	musik.pitch_scale=lerpf(musik.pitch_scale,0.62+0.24*ancaman,bobot)

func atur_kaca(bagian):
	for i in bagian.mesh.get_surface_count():
		var bahan=bagian.mesh.surface_get_material(i)
		if bahan and bahan.resource_name.begins_with("Vidrio"):
			var kaca=bahan.duplicate()
			kaca.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
			kaca.albedo_color=Color(0.32,0.42,0.52,0.52)
			bagian.set_surface_override_material(i,kaca)
