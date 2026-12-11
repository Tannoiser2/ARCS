## Verifica la partita guidata: ripete i passi preparati e controlla domande e opzioni.
## xvfb-run godot --headless --path . -s res://tests/guida_test.gd
extends SceneTree

func _init() -> void:
	var m := Motore.new()
	m.nuova_partita({"n": Guida.GIOCATORI, "nomi": ["Tu", "Rivale 1", "Rivale 2"], "ia": [false, true, true], "leader": false,
		"seme": Guida.SEME, "prep": -1, "facile": false, "campagna": false})
	var errori := 0
	for k in 200:
		var a := m.attesa()
		if a.is_empty() or int(m.s["capitolo"]) > 1:
			break
		var n: int = m.s["decisioni"]
		var pref := ""
		if Guida.PASSI.has(n):
			if not str(a["testo"]).begins_with(Guida.PASSI[n]["q"]):
				print("ERRORE domanda ", n, ": ", a["testo"])
				errori += 1
			pref = Guida.PASSI[n]["o"]
		elif Guida.IA_FORZATE.has(n):
			pref = Guida.IA_FORZATE[n]
		else:
			print("ERRORE nessun passo per ", n, " g", a["g"], " ", a["testo"])
			errori += 1
		var idx := -1
		for i in a["opzioni"].size():
			if str(a["opzioni"][i]["t"]).begins_with(pref):
				idx = i
				break
		if idx < 0:
			print("ERRORE opzione ", n, " '", pref, "'")
			errori += 1
			idx = 0
		if n == 53:
			for g in 3:
				print("risorse ", g, ": ", m.s["g"][g]["risorse"], " carte ", m.s["g"][g]["carte"])
		m.scegli(idx)
	print("capitolo ", m.s["capitolo"], " potere ", [m.s["g"][0]["potere"], m.s["g"][1]["potere"], m.s["g"][2]["potere"]], " colore Tu ", m.s["g"][0]["colore"])
	print("ERRORI: ", errori)
	quit()
