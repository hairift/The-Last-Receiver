extends Node

signal tombol(nama: String)
var peladen := TCPServer.new()
var daftar: Array[String] = []
var sambungan := {}
var jalur := ""
var sumbu := Vector4.ZERO
var terakhir := -1000
var nomor := 0
var kode: ImageTexture
var alamat := ""

func aktif():
	return Time.get_ticks_msec() - terakhir < 350

func buka():
	if peladen.is_listening():
		return
	daftar.clear()
	for ip in IP.get_local_addresses():
		if ip.contains(":"):
			continue
		if ip.begins_with("192.168.") or ip.begins_with("10.") or (ip.begins_with("172.") and int(ip.get_slice(".",1)) in range(16,32)):
			daftar.append(ip)
	if daftar.is_empty():
		alamat = "Wi-Fi belum terhubung"
		return
	nomor = 0
	pilih()

func pilih():
	tutup()
	alamat = daftar[nomor] + ":8793"
	if peladen.listen(8793, daftar[nomor]) != OK:
		alamat = "Port 8793 tidak tersedia"
		return
	jalur = "/" + Crypto.new().generate_random_bytes(16).hex_encode()
	var pembuat := QrCode.new()
	var situs := ProjectSettings.get_setting("kendali/situs", "") as String
	var tautan := ("http://" if situs.is_empty() else situs + "/#") + alamat + jalur
	kode = pembuat.get_texture(tautan)
	pembuat.free()

func tutup():
	peladen.stop()
	for klien in sambungan:
		klien.disconnect_from_host()
	sambungan.clear()
	kode = null
	terakhir = -1000
	sumbu = Vector4.ZERO

func _process(_delta):
	if not aktif():
		sumbu = Vector4.ZERO
	if not peladen.is_listening():
		return
	if peladen.is_connection_available() and sambungan.size() < 12:
		var baru := peladen.take_connection()
		sambungan[baru] = ["",Time.get_ticks_msec()]
	for klien in sambungan.keys():
		klien.poll()
		var data = sambungan[klien]
		if Time.get_ticks_msec()-data[1]>1500 or klien.get_status()!=StreamPeerTCP.STATUS_CONNECTED:
			sambungan.erase(klien)
			continue
		var jumlah = klien.get_available_bytes()
		if jumlah > 0:
			data[0] += klien.get_string(mini(4096,jumlah))
		if data[0].length()>4096:
			sambungan.erase(klien)
		elif data[0].contains("\r\n\r\n"):
			layani(klien,data[0].get_slice("\r\n",0))
			sambungan.erase(klien)

func layani(klien, baris: String):
	var rute := baris.get_slice(" ",1)
	var isi := ""
	var jenis := "text/plain"
	if rute==jalur and baris.begins_with("GET "):
		jenis = "text/html"
		isi = FileAccess.get_file_as_string("res://web/index.html")
	elif rute.begins_with(jalur+"?") and baris.begins_with("POST "):
		var nilai := rute.get_slice("?",1).split(",")
		if nilai.size()==5:
			for i in 4:
				if not nilai[i].is_valid_float() or not is_finite(float(nilai[i])):
					return
			for i in 4:
				sumbu[i] = clampf(float(nilai[i]),-1,1)
			terakhir = Time.get_ticks_msec()
			isi = "Tersambung"
			if nilai[4] in ["mulai","kamera","jeda","ulang"]:
				tombol.emit.call_deferred(nilai[4])
	var status := "404 Not Found" if isi.is_empty() else "200 OK"
	klien.put_data(("HTTP/1.1 "+status+"\r\nCache-Control: no-store\r\nReferrer-Policy: no-referrer\r\nConnection: close\r\nContent-Type: "+jenis+"; charset=utf-8\r\nContent-Length: "+str(isi.to_utf8_buffer().size())+"\r\n\r\n"+isi).to_utf8_buffer())
