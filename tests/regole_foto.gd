## Foto del regolamento: indice e alcuni capitoli. FOTO_RES=WxH xvfb-run godot --path . -s res://tests/regole_foto.gd -- 0,20,30
extends SceneTree

func _init() -> void:
	var args := OS.get_cmdline_user_args()
	var res := OS.get_environment("FOTO_RES")
	var dim := Vector2i(1366, 1024) if res == "" else Vector2i(int(res.split("x")[0]), int(res.split("x")[1]))
	DisplayServer.window_set_size(dim)
	root.size = dim
	var main = load("res://scenes/main.tscn").instantiate()
	root.add_child(main)
	await _attendi(10)
	_scatta("menu")
	main._apri_regolamento(-1)
	await _attendi(10)
	_scatta("indice")
	var tot := 0
	for k in Regolamento.CAPITOLI.size():
		main._reg_capitolo(k, 0)
		await _attendi(6)
		tot += main._reg_npag()
		print(k, " ", Regolamento.CAPITOLI[k]["titolo"], ": ", main._reg_npag(), " pagine, ", main.reg_colonne.size(), " colonne")
		if args.size() > 0 and str(k) in args[0].split(","):
			_scatta("cap%d" % k)
	print("pagine totali ", tot)
	quit()

func _scatta(nome: String) -> void:
	var img := root.get_viewport().get_texture().get_image()
	img.save_png("/tmp/reg_%s.png" % nome)

func _attendi(n: int) -> void:
	for k in n:
		await process_frame
