## Gioca la partita guidata attraverso l'interfaccia vera, seguendo i consigli, e scatta foto.
## FOTO_RES=1366x1024 xvfb-run godot --path . -s res://tests/guida_foto.gd -- [foto: i0,i3,p0,n13,...] [max_frame]
extends SceneTree

func _init() -> void:
	var args := OS.get_cmdline_user_args()
	var foto: Array = args[0].split(",") if args.size() > 0 else []
	var max_frame := int(args[1]) if args.size() > 1 else 20000
	var res := OS.get_environment("FOTO_RES")
	var dim := Vector2i(1366, 1024) if res == "" else Vector2i(int(res.split("x")[0]), int(res.split("x")[1]))
	DisplayServer.window_set_size(dim)
	root.size = dim
	var main = load("res://scenes/main.tscn").instantiate()
	root.add_child(main)
	await process_frame
	main._avvia_guidata()
	main.velocita = 40.0
	await _attendi(10)
	var visti := {}
	var note := 0
	for f in max_frame:
		await process_frame
		if main.m.s["fine"]:
			break
		if main.guida_blocco:
			var chiave := ("i%d" % main.guida_intro) if main.guida_intro >= 0 else ("n%d" % int(main.m.s["decisioni"]))
			if not visti.has(chiave):
				visti[chiave] = true
				note += 1
				print("blocco ", chiave, " pagine ", main.guida_pagine.size(), " script ", main.guida_script)
				if chiave in foto:
					await _attendi(25)
					_scatta(chiave)
			main.guida_pag = main.guida_pagine.size() - 1
			main._guida_continua()
			continue
		var a: Dictionary = main.m.attesa()
		if a.is_empty():
			continue
		var n: int = main.m.s["decisioni"]
		if main.umano(a["g"]) and main.mostrata == n:
			await _attendi(3)
			var chiave := "p%d" % n
			print("passo ", n, " consiglio ", main.guida_cons, " pagine ", main.guida_pagine.size(), " script ", main.guida_script)
			if chiave in foto:
				await _attendi(25)
				_scatta(chiave)
			if int(main.m.s["capitolo"]) > 1:
				break
			var devia := OS.get_environment("DEVIA")
			if devia != "" and int(devia) == n:
				main._decidi((main.guida_cons + 1) % a["opzioni"].size())
			else:
				main._decidi(main.guida_cons)
	print("FINE capitolo ", main.m.s["capitolo"], " script ", main.guida_script, " potere ", [main.m.s["g"][0]["potere"], main.m.s["g"][1]["potere"], main.m.s["g"][2]["potere"]], " note ", note)
	quit()

func _scatta(nome: String) -> void:
	var img := root.get_viewport().get_texture().get_image()
	img.save_png("/tmp/guida_%s.png" % nome)
	print("foto ", nome)

func _attendi(n: int) -> void:
	for k in n:
		await process_frame
