extends SceneTree
func _initialize():
	var p = load("res://seni/rumah.glb").instantiate()
	root.add_child(p)
	for i in p.find_children("*","MeshInstance3D",true,false):
		if i.name.begins_with("Casa") or i.name in ["Puerta","Telefono","Patio","Plane_069","E","Arboles","Piso_001","Carretera"]:
			print(i.name, " ", i.transform*i.get_aabb()," ",i.mesh.get_surface_count())
	var s = load("res://seni/sosok.glb").instantiate()
	root.add_child(s)
	for i in s.find_children("*","AnimationPlayer",true,false):print(i.get_animation_list())
	load("res://seni/gagang.svg").get_image().save_png("res://logo.png")
	quit()
