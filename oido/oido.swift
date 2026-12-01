// Oído del asistente del kit «Tu propio Jarvis». Es un ayudante: una mini app aparte que la página abre con «open»,
// así macOS le pide los permisos a ella (micrófono, Calendario, Contactos) y no a Claude.
// Escucha: abre el micrófono, detecta cuándo hablás y cuándo te callás, y guarda cada frase como un archivo de audio.
//   No reconoce palabras: eso lo hace la página mandando el audio a ElevenLabs.
//   Escribe una línea JSON por evento en --salida: {"listo":true} · {"n":0.2} nivel · {"voz":true} empezaste a hablar ·
//   {"audio":"ruta.wav","seg":2.4} frase terminada · {"voz":false} era ruido.
//   Obedece el archivo --mando (primera palabra: pausa · sigue · fin); si nadie lo toca en 20 segundos, se apaga sola.
// Calendario: --agenda AAAA-MM-DD · --agendar "título" --inicio AAAA-MM-DDTHH:MM --minutos 60.
// Contactos: --contacto "nombre" (nombre, teléfonos y correos de quienes coinciden; solo lee).
// --prueba: contesta {"ok":true} y termina (para comprobar que arranca en esta Mac). --estado: estado del micrófono.
// Las consultas escriben el resultado en --salida y terminan.
import Foundation
import AVFoundation
import EventKit
import Contacts

let args = CommandLine.arguments
func valor(_ n: String) -> String? { if let i = args.firstIndex(of: n), i + 1 < args.count { return args[i + 1] }; return nil }
let salida: FileHandle? = { guard let p = valor("--salida") else { return nil }; FileManager.default.createFile(atPath: p, contents: nil); return FileHandle(forWritingAtPath: p) }()
let carpeta = valor("--carpeta") ?? NSTemporaryDirectory()
let candado = NSLock()
func emitir(_ d: [String: Any]) {
  guard let j = try? JSONSerialization.data(withJSONObject: d), let s = String(data: j, encoding: .utf8) else { return }
  candado.lock(); defer { candado.unlock() }
  if let f = salida { f.write((s + "\n").data(using: .utf8)!) } else { print(s); fflush(stdout) }
}
if args.contains("--estado") {
  var mic = "sin-pedir"
  switch AVCaptureDevice.authorizationStatus(for: .audio) { case .authorized: mic = "concedido"; case .denied: mic = "negado"; case .restricted: mic = "restringido"; default: break }
  emitir(["microfono": mic]); exit(0)
}
if args.contains("--prueba") {
  #if arch(arm64)
  let arq = "arm64"
  #else
  let arq = "x86_64"
  #endif
  emitir(["ok": true, "arq": arq]); exit(0)
}

func guardar(_ m: [Int16], _ hz: Int) -> String? {
  let ruta = carpeta + "/frase-" + String(Int(Date().timeIntervalSince1970 * 1000)) + ".wav"
  var d = Data(); let n = UInt32(m.count * 2)
  func u32(_ v: UInt32) { var x = v.littleEndian; d.append(Data(bytes: &x, count: 4)) }
  func u16(_ v: UInt16) { var x = v.littleEndian; d.append(Data(bytes: &x, count: 2)) }
  d.append("RIFF".data(using: .ascii)!); u32(36 + n); d.append("WAVEfmt ".data(using: .ascii)!); u32(16); u16(1); u16(1); u32(UInt32(hz)); u32(UInt32(hz * 2)); u16(2); u16(16)
  d.append("data".data(using: .ascii)!); u32(n); m.withUnsafeBufferPointer { d.append(Data(buffer: $0)) }
  return FileManager.default.createFile(atPath: ruta, contents: d) ? ruta : nil
}

final class Oido {
  let motor = AVAudioEngine()
  let cola = DispatchQueue(label: "oido")
  var enPausa = false, hablando = false
  var previo: [Int16] = [], frase: [Int16] = []
  var ruido: Float = 0.004, arriba = 0, silencio = 0.0, conVoz = 0.0, ultimoNivel = Date()
  var hz = 16000, paso = 1

  func soltar() { hablando = false; frase = []; previo = []; arriba = 0; silencio = 0; conVoz = 0 }
  func arrancar() throws {
    let entrada = motor.inputNode, formato = entrada.outputFormat(forBus: 0), tasa = Int(formato.sampleRate)
    paso = max(1, tasa / 16000); hz = tasa / paso
    entrada.installTap(onBus: 0, bufferSize: 1024, format: formato) { [weak self] buf, _ in
      guard let yo = self, let c = buf.floatChannelData?[0] else { return }
      let n = Int(buf.frameLength); if n == 0 { return }
      var s: Float = 0; var trozo = [Int16](); trozo.reserveCapacity(n / yo.paso + 1)
      var i = 0
      while i < n { let v = c[i]; s += v * v; if i % yo.paso == 0 { trozo.append(Int16(max(-1, min(1, v)) * 32767)) }; i += 1 }
      let rms = (s / Float(n)).squareRoot(), dt = Double(n) / formato.sampleRate
      yo.cola.async { yo.oir(trozo, rms, dt) }
    }
    motor.prepare(); try motor.start()
  }
  func oir(_ trozo: [Int16], _ rms: Float, _ dt: Double) {
    if enPausa { return }
    if Date().timeIntervalSince(ultimoNivel) > 0.09 { ultimoNivel = Date(); emitir(["n": Double((min(1, rms * 9) * 100).rounded() / 100)]) }
    let umbral = max(0.010, ruido * 2.2)
    if !hablando {
      previo.append(contentsOf: trozo); let tope = hz * 45 / 100; if previo.count > tope { previo.removeFirst(previo.count - tope) }
      if rms > umbral { arriba += 1 } else { arriba = 0; ruido = min(0.012, ruido * 0.97 + rms * 0.03) }
      if arriba >= 3 { hablando = true; frase = previo; previo = []; silencio = 0; conVoz = 0; emitir(["voz": true]) }
      return
    }
    frase.append(contentsOf: trozo)
    if rms > umbral * 0.7 { silencio = 0; conVoz += dt } else { silencio += dt }
    let dur = Double(frase.count) / Double(hz)
    if silencio > 0.85 || dur > 25 {
      let m = frase, largo = dur, voz = conVoz; soltar()
      if voz < 0.14 { emitir(["voz": false]); return }
      if let r = guardar(m, hz) { emitir(["audio": r, "seg": (largo * 10).rounded() / 10]) } else { emitir(["error": "no pude guardar el audio"]) }
    }
  }
  func pausa(_ si: Bool) { cola.async { self.enPausa = si; self.soltar() } }
}
var relojes: [DispatchSourceTimer] = []

// ---- Calendario ----
func fecha(_ t: String, _ formato: String) -> Date? { let f = DateFormatter(); f.locale = Locale(identifier: "en_US_POSIX"); f.timeZone = TimeZone.current; f.dateFormat = formato; return f.date(from: t) }
func conCalendario(_ hacer: @escaping (EKEventStore) -> Void) {
  let tienda = EKEventStore()
  let sigue: (Bool, Error?) -> Void = { ok, _ in if ok { hacer(tienda) } else { emitir(["error": "calendario-negado"]); exit(8) } }
  if #available(macOS 14.0, *) { tienda.requestFullAccessToEvents(completion: sigue) } else { tienda.requestAccess(to: .event, completion: sigue) }
}
if let dia = valor("--agenda") {
  guard let d0 = fecha(String(dia.prefix(10)), "yyyy-MM-dd") else { emitir(["error": "fecha"]); exit(9) }
  conCalendario { tienda in
    let d1 = Calendar.current.date(byAdding: .day, value: 1, to: d0)!, hora = DateFormatter(); hora.dateFormat = "HH:mm"
    let ev = tienda.events(matching: tienda.predicateForEvents(withStart: d0, end: d1, calendars: nil)).sorted { $0.startDate < $1.startDate }
    emitir(["eventos": ev.prefix(30).map { ["hora": $0.isAllDay ? "todo el día" : hora.string(from: $0.startDate), "titulo": $0.title ?? "", "calendario": $0.calendar.title] }])
    exit(0)
  }
  RunLoop.main.run()
}
if let titulo = valor("--agendar") {
  guard let ini = fecha(String((valor("--inicio") ?? "").prefix(16)), "yyyy-MM-dd'T'HH:mm") else { emitir(["error": "fecha"]); exit(9) }
  conCalendario { tienda in
    let e = EKEvent(eventStore: tienda); e.title = titulo; e.startDate = ini; e.endDate = ini.addingTimeInterval(Double(Int(valor("--minutos") ?? "60") ?? 60) * 60)
    guard let c = tienda.defaultCalendarForNewEvents else { emitir(["error": "sin-calendario"]); exit(10) }
    e.calendar = c
    do { try tienda.save(e, span: .thisEvent); emitir(["creado": true, "calendario": c.title]); exit(0) } catch { emitir(["error": "guardar: " + String(describing: error).prefix(120)]); exit(11) }
  }
  RunLoop.main.run()
}
// ---- Contactos: solo lee ----
if let quien = valor("--contacto") {
  let tienda = CNContactStore()
  tienda.requestAccess(for: .contacts) { ok, _ in
    guard ok else { emitir(["error": "contactos-negado"]); exit(12) }
    let claves = [CNContactGivenNameKey, CNContactFamilyNameKey, CNContactNicknameKey, CNContactOrganizationNameKey, CNContactPhoneNumbersKey, CNContactEmailAddressesKey] as [CNKeyDescriptor]
    let lista = (try? tienda.unifiedContacts(matching: CNContact.predicateForContacts(matchingName: quien), keysToFetch: claves)) ?? []
    func rotulo(_ l: String?) -> String { guard let l = l else { return "" }; return CNLabeledValue<NSString>.localizedString(forLabel: l) }
    let salida: [[String: Any]] = lista.prefix(8).map { c in
      var nombre = [c.givenName, c.familyName].filter { !$0.isEmpty }.joined(separator: " ")
      if nombre.isEmpty { nombre = c.organizationName }
      if !c.nickname.isEmpty { nombre += " (" + c.nickname + ")" }
      let tels: [[String: String]] = c.phoneNumbers.prefix(6).map { ["etiqueta": rotulo($0.label), "numero": $0.value.stringValue] }
      let correos: [[String: String]] = c.emailAddresses.prefix(4).map { ["etiqueta": rotulo($0.label), "correo": String($0.value)] }
      return ["nombre": nombre, "telefonos": tels, "correos": correos]
    }
    emitir(["contactos": salida]); exit(0)
  }
  RunLoop.main.run()
}
AVCaptureDevice.requestAccess(for: .audio) { ok in
  guard ok else { emitir(["error": "microfono-negado"]); exit(5) }
  let o = Oido()
  do { try o.arrancar() } catch { emitir(["error": "motor: " + String(describing: error).prefix(120)]); exit(6) }
  emitir(["listo": true, "hz": o.hz])
  guard let mando = valor("--mando") else { return }
  var anterior = ""
  let vigia = DispatchSource.makeTimerSource(queue: DispatchQueue.global())
  vigia.schedule(deadline: .now() + 0.15, repeating: 0.15)
  vigia.setEventHandler {
    guard let at = try? FileManager.default.attributesOfItem(atPath: mando), let m = at[.modificationDate] as? Date, Date().timeIntervalSince(m) < 20 else { emitir(["fin": "sin-mando"]); exit(0) }
    let c = ((try? String(contentsOfFile: mando, encoding: .utf8)) ?? "").split(separator: " ").first.map(String.init) ?? ""
    if c == anterior { return }; anterior = c
    if c == "pausa" { o.pausa(true) } else if c == "sigue" { o.pausa(false) } else if c == "fin" { emitir(["fin": "pedido"]); exit(0) }
  }
  vigia.resume(); relojes.append(vigia)
}
RunLoop.main.run()
