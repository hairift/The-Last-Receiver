extends SceneTree
func _initialize():
	mulai.call_deferred()
func mulai():
	var dunia=load("res://dunia.gd").new()
	root.add_child(dunia)
	await physics_frame
	await physics_frame
	dunia.buka(true)
	for z in [-114,-115,-115.7,-116.5,-117.97,-119,-122,-124,-125,-126,-127,-128]:
		print(z," ",ukur(-28.5,z,1.5))
	for i in 22:
		var x=-36+i*0.35
		print(x," ",ukur(x,-126.5,3.3)," ",ukur(x,-126.5,0.1))
	for titik in [Vector2(-57.8,-94),Vector2(-46,-99),Vector2(-27,-116),Vector2(-28.4,-109),Vector2(-28.5,-105),Vector2(-28.5,-108)]:
		print(titik," ",ukur(titik.x,titik.y,1.0))
	quit()
func ukur(x,z,y):
	var p=Vector3(x,y,z)
	var h=root.world_3d.direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(p,p-Vector3.UP*10))
	return snappedf(h.position.y,0.01) if h else -99
