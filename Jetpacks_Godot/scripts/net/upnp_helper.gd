extends RefCounted
## Apertura automática del puerto UDP del host con UPnP (en un hilo: discover() bloquea un par de segundos).
##
## Pasos:
##  1. Busca el router (UPNP.discover) y toma el gateway válido (UPNPDevice).
##  2. Pide la IP pública.
##  3. Consulta si el puerto ya está mapeado (GetSpecificPortMappingEntry por SOAP al router; la API de
##     Godot no expone esa consulta):
##     - mapeado a esta PC: se reutiliza tal cual;
##     - mapeado a otra PC: error (hay que usar otro puerto);
##     - libre: se agrega el mapeo con UPNPDevice.add_port_mapping.
##  4. Si la consulta no se puede hacer, se intenta add_port_mapping igual: el router responde
##     "conflicto" si el puerto es de otra PC y acepta (renueva) si ya era de ésta.
## Si UPnP falla, el host sigue funcionando (red local o puerto abierto a mano); sólo se informa.
## El mapeo queda abierto mientras corre el juego (también entre partidas) y se borra al salir,
## salvo que ya existiera antes de abrir el juego.

signal finished(result: Dictionary)   # {ok, msg, external_ip, local_ip, reused}

const DESC := "Super Intergalactic Gang"

var _thread: Thread = null
var _device: UPNPDevice = null
var _upnp: UPNP = null
var mapped_port := 0
var created := false                 # el mapeo lo agregó este proceso (se borra al salir)
var external_ip := ""
var local_ip := ""


func busy() -> bool:
	return _thread != null and _thread.is_alive()


func open_port(port: int) -> void:
	if OS.get_cmdline_user_args().has("--net-no-upnp"):   # pruebas locales: no tocar el router
		_emit.call_deferred({"ok": false, "reused": false, "external_ip": "", "local_ip": "",
			"msg": "UPnP: disabled (--net-no-upnp)."})
		return
	# Puerto ya abierto en esta sesión (por ejemplo, el host salió del lobby y vuelve a hostear)
	if mapped_port == port and _device != null:
		_emit.call_deferred({"ok": true, "reused": true, "external_ip": external_ip, "local_ip": local_ip,
			"msg": "UPnP: port %d already open on the router (reused)." % port})
		return
	if busy():
		return
	if _thread != null:
		_thread.wait_to_finish()
	_thread = Thread.new()
	_thread.start(_work.bind(port))


func _emit(r: Dictionary) -> void:
	finished.emit(r)


func _done(r: Dictionary) -> void:
	if _thread != null:
		_thread.wait_to_finish()
		_thread = null
	finished.emit(r)


func _work(port: int) -> void:
	var r := {"ok": false, "reused": false, "external_ip": "", "local_ip": "", "msg": ""}
	var u := UPNP.new()
	var err := u.discover(2000, 2, "InternetGatewayDevice")
	if err != UPNP.UPNP_RESULT_SUCCESS:
		r["msg"] = "UPnP: no router found (%s). Others can only join over LAN or if port %d is forwarded manually." \
			% [_err(err), port]
		_done.call_deferred(r)
		return
	var dev := u.get_gateway()
	if dev == null or not dev.is_valid_gateway():
		r["msg"] = "UPnP: the router does not accept UPnP (disabled?). Forward UDP port %d manually." % port
		_done.call_deferred(r)
		return
	r["local_ip"] = dev.igd_our_addr
	r["external_ip"] = dev.query_external_address()
	# 3) ¿el puerto ya está mapeado?
	var q := _query_mapping(dev, port)
	if q.get("found", false):
		if q["client"] == dev.igd_our_addr:
			r["ok"] = true
			r["reused"] = true
			r["msg"] = "UPnP: port %d was already open for this PC (reused)." % port
			# si lo dejó el juego (por ejemplo, tras un cierre forzado) se borra al salir;
			# si es un mapeo hecho a mano, se deja como está
			_finish(u, dev, port, q["desc"] == DESC, r)
			return
		r["msg"] = "UPnP: port %d is already forwarded to another device (%s). Use another port." % [port, q["client"]]
		_done.call_deferred(r)
		return
	# 4) agregar el mapeo
	var res := dev.add_port_mapping(port, port, DESC, "UDP", 0)
	if res == UPNP.UPNP_RESULT_SUCCESS:
		r["ok"] = true
		# sin la consulta no se sabe si ya existía: si la consulta funcionó, es nuevo
		var is_new: bool = q.get("queried", false)
		r["reused"] = not is_new
		r["msg"] = "UPnP: port %d opened on the router." % port if is_new \
			else "UPnP: port %d open on the router." % port
		_finish(u, dev, port, is_new, r)
		return
	match res:
		UPNP.UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING, UPNP.UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM:
			r["msg"] = "UPnP: port %d is already forwarded to another device. Use another port." % port
		UPNP.UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED:
			r["msg"] = "UPnP: the router only accepts permanent mappings (%s)." % _err(res)
		_:
			r["msg"] = "UPnP: could not open port %d (%s). Forward it manually if others cannot join." % [port, _err(res)]
	_done.call_deferred(r)


func _finish(u: UPNP, dev: UPNPDevice, port: int, is_new: bool, r: Dictionary) -> void:
	_upnp = u
	_device = dev
	mapped_port = port
	created = is_new
	external_ip = r["external_ip"]
	local_ip = r["local_ip"]
	_done.call_deferred(r)


## Borra el mapeo al salir del juego, sólo si lo agregó este proceso
func close_port() -> void:
	if _thread != null:
		_thread.wait_to_finish()
		_thread = null
	if _device != null and created and mapped_port > 0:
		_device.delete_port_mapping(mapped_port, "UDP")
	_device = null
	mapped_port = 0
	created = false


## GetSpecificPortMappingEntry (SOAP) contra el control URL del router.
## Devuelve {queried: bool, found: bool, client: String, desc: String}.
func _query_mapping(dev: UPNPDevice, port: int) -> Dictionary:
	var out := {"queried": false, "found": false, "client": "", "desc": ""}
	var url := dev.igd_control_url
	var st := dev.igd_service_type
	if url == "" or st == "" or not url.begins_with("http://"):
		return out
	var rest := url.substr(7)
	var slash := rest.find("/")
	var hostport := rest if slash < 0 else rest.substr(0, slash)
	var path := "/" if slash < 0 else rest.substr(slash)
	var host := hostport
	var hport := 80
	if hostport.contains(":"):
		host = hostport.get_slice(":", 0)
		hport = int(hostport.get_slice(":", 1))
	var body := ('<?xml version="1.0"?>\r\n<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/" '
		+ 's:encodingStyle="http://schemas.xmlsoap.org/soap/encoding/"><s:Body>'
		+ '<u:GetSpecificPortMappingEntry xmlns:u="%s"><NewRemoteHost></NewRemoteHost>' % st
		+ '<NewExternalPort>%d</NewExternalPort><NewProtocol>UDP</NewProtocol>' % port
		+ '</u:GetSpecificPortMappingEntry></s:Body></s:Envelope>\r\n')
	var http := HTTPClient.new()
	if http.connect_to_host(host, hport) != OK:
		return out
	var t0 := Time.get_ticks_msec()
	while http.get_status() in [HTTPClient.STATUS_CONNECTING, HTTPClient.STATUS_RESOLVING]:
		http.poll()
		OS.delay_msec(10)
		if Time.get_ticks_msec() - t0 > 2000:
			return out
	if http.get_status() != HTTPClient.STATUS_CONNECTED:
		return out
	var headers := ['Content-Type: text/xml; charset="utf-8"',
		'SOAPAction: "%s#GetSpecificPortMappingEntry"' % st, "Connection: close"]
	if http.request(HTTPClient.METHOD_POST, path, headers, body) != OK:
		return out
	while http.get_status() == HTTPClient.STATUS_REQUESTING:
		http.poll()
		OS.delay_msec(10)
		if Time.get_ticks_msec() - t0 > 3000:
			return out
	if not http.has_response():
		return out
	var code := http.get_response_code()
	var resp := PackedByteArray()
	while http.get_status() == HTTPClient.STATUS_BODY:
		http.poll()
		var chunk := http.read_response_body_chunk()
		if chunk.is_empty():
			OS.delay_msec(5)
		else:
			resp.append_array(chunk)
		if Time.get_ticks_msec() - t0 > 3000:
			break
	var txt := resp.get_string_from_utf8()
	if code == 200:
		out["queried"] = true
		out["client"] = _tag(txt, "NewInternalClient")
		out["desc"] = _tag(txt, "NewPortMappingDescription")
		out["found"] = out["client"] != "" and _tag(txt, "NewEnabled") != "0"
	elif code == 500 and (txt.contains("714") or txt.contains("NoSuchEntryInArray")):
		out["queried"] = true    # 714 = no hay mapeo para ese puerto
	return out


static func _tag(xml: String, tag: String) -> String:
	var a := xml.find("<" + tag + ">")
	if a < 0:
		return ""
	a += tag.length() + 2
	var b := xml.find("</" + tag + ">", a)
	return "" if b < 0 else xml.substr(a, b - a).strip_edges()


static func _err(code: int) -> String:
	match code:
		UPNP.UPNP_RESULT_NO_GATEWAY: return "no gateway"
		UPNP.UPNP_RESULT_NO_DEVICES: return "no devices"
		UPNP.UPNP_RESULT_NO_PORT_MAPS_AVAILABLE: return "no port mappings available"
		UPNP.UPNP_RESULT_ACTION_FAILED: return "action failed"
		UPNP.UPNP_RESULT_NOT_AUTHORIZED: return "not authorized"
		UPNP.UPNP_RESULT_PORT_MAPPING_NOT_FOUND: return "mapping not found"
		UPNP.UPNP_RESULT_INCONSISTENT_PARAMETERS: return "inconsistent parameters"
		UPNP.UPNP_RESULT_SOCKET_ERROR: return "socket error"
		UPNP.UPNP_RESULT_MEM_ALLOC_ERROR: return "memory error"
		UPNP.UPNP_RESULT_INVALID_GATEWAY: return "invalid gateway"
		UPNP.UPNP_RESULT_INVALID_RESPONSE: return "invalid response"
		UPNP.UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING: return "conflict with another mapping"
		UPNP.UPNP_RESULT_HTTP_ERROR: return "HTTP error"
		UPNP.UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED: return "only permanent leases supported"
	return "error %d" % code
