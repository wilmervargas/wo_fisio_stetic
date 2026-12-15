import React, { useEffect, useMemo, useState } from 'react';
import { api } from '../utils/api';
import { useEmpresa, nombreEmpresa } from '../hooks/useEmpresa';
import { useAuth } from '../context/AuthContext';
import ModalAuth from '../components/ModalAuth';
import { formatearUSD } from '../utils/formato';
import { useCarrito } from '../context/CarritoContext';

function normalizarTelefono(valor) {
  const digitos = String(valor || '').replace(/\D/g, '');
  if (!digitos) return '';
  if (digitos.startsWith('58')) return digitos;
  if (digitos.startsWith('0')) return '58' + digitos.slice(1);
  if (digitos.length === 10) return '58' + digitos;
  return digitos;
}

function esDomingo(fecha) {
  if (!fecha) return false;
  const d = new Date(fecha + 'T00:00:00');
  return d.getDay() === 0;
}

const inicial = {
  nombre_cliente: '',
  telefono: '',
  email: '',
  servicio_id: '',
  fecha: '',
  hora: '',
  notas: '',
  alergias: '',
  tratamientos_previos: '',
  patologias: '',
  consentimiento_aceptado: false,
  firma_digital: '',
};

const SLOTS = [];
for (let h = 8; h <= 17; h++) {
  for (const m of [0, 30]) {
    if (h === 17 && m > 0) continue;
    const hh = String(h).padStart(2, '0');
    const mm = String(m).padStart(2, '0');
    SLOTS.push(`${hh}:${mm}`);
  }
}

function formatearHoraAmPm(hora) {
  if (!hora) return '';
  const [h, m] = String(hora).split(':');
  let hh = Number(h);
  const suf = hh >= 12 ? 'PM' : 'AM';
  hh = hh % 12 || 12;
  return `${hh}:${m} ${suf}`;
}

export default function Citas() {
  const empresa = useEmpresa();
  const { esCliente, sesion } = useAuth();
  const { agregarAlCarrito } = useCarrito();
  const [servicios, setServicios] = useState([]);
  const [form, setForm] = useState(inicial);
  const [enviando, setEnviando] = useState(false);
  const [ok, setOk] = useState(null);
  const [error, setError] = useState('');
  const [ocupadas, setOcupadas] = useState([]);
  const [cargandoHoras, setCargandoHoras] = useState(false);
  const [programadas, setProgramadas] = useState([]);
  const [cargandoProgramadas, setCargandoProgramadas] = useState(false);
  const [authAbierto, setAuthAbierto] = useState(false);
  const [pendienteEnviar, setPendienteEnviar] = useState(false);

  const cargarProgramadas = async (vivoRef) => {
    setCargandoProgramadas(true);
    try {
      const res = await api.get('citas/programadas');
      if (vivoRef && !vivoRef.current) return;
      setProgramadas(res?.success && Array.isArray(res.datos) ? res.datos : []);
    } catch {
      if (!vivoRef || vivoRef.current) setProgramadas([]);
    } finally {
      if (!vivoRef || vivoRef.current) setCargandoProgramadas(false);
    }
  };

  useEffect(() => {
    let vivo = true;
    (async () => {
      const res = await api.get('servicios');
      if (!vivo) return;
      if (res?.success) setServicios(Array.isArray(res.datos) ? res.datos : []);
    })();
    return () => { vivo = false; };
  }, []);

  useEffect(() => {
    const vivoRef = { current: true };
    cargarProgramadas(vivoRef);
    return () => { vivoRef.current = false; };
  }, []);

  useEffect(() => {
    let vivo = true;
    if (!form.fecha) { setOcupadas([]); return () => { vivo = false; }; }
    (async () => {
      setCargandoHoras(true);
      try {
        const res = await api.get('citas/disponibilidad', `fecha=${encodeURIComponent(form.fecha)}`);
        if (!vivo) return;
        setOcupadas(res?.success && Array.isArray(res.datos?.ocupadas) ? res.datos.ocupadas : []);
      } catch {
        if (vivo) setOcupadas([]);
      } finally {
        if (vivo) setCargandoHoras(false);
      }
    })();
    return () => { vivo = false; };
  }, [form.fecha]);

  useEffect(() => {
    if (esCliente && pendienteEnviar) {
      setPendienteEnviar(false);
      setAuthAbierto(false);
      enviar();
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [esCliente, pendienteEnviar]);

  const nombreNegocio = nombreEmpresa(empresa);
  const telefonoEmpresa = normalizarTelefono(empresa?.telefono || (Array.isArray(empresa?.telefonos) ? empresa.telefonos[0] : ''));
  const domingo = esDomingo(form.fecha);

  const servicioSeleccionado = useMemo(
    () => servicios.find((s) => String(s.id) === String(form.servicio_id)),
    [servicios, form.servicio_id]
  );

  const esPasada = (cita) => {
    const fecha = String(cita?.fecha || '').slice(0, 10);
    const hora = String(cita?.hora || '00:00').slice(0, 5);
    if (!fecha) return false;
    const dt = new Date(`${fecha}T${hora}:00`);
    if (Number.isNaN(dt.getTime())) return false;
    return dt < new Date();
  };

  const programadasPorFecha = useMemo(() => {
    const ordenadas = [...programadas].sort((a, b) => {
      const fa = String(a.fecha || '').slice(0, 10);
      const fb = String(b.fecha || '').slice(0, 10);
      if (fa !== fb) return fb.localeCompare(fa); // fechas: más nuevo al más viejo
      const ha = String(a.hora || '00:00').slice(0, 5);
      const hb = String(b.hora || '00:00').slice(0, 5);
      return ha.localeCompare(hb); // horas: más temprano a más tarde
    });;
    const map = new Map();
    for (const c of ordenadas) {
      const k = String(c.fecha || '').slice(0, 10);
      if (!map.has(k)) map.set(k, []);
      map.get(k).push(c);
    }
    return Array.from(map.entries());
  }, [programadas]);

  const estadoCitaLabel = (estado) => {
    const labels = { pendiente: 'Pendiente', confirmada: 'Confirmada', completada: 'Completada', cancelada: 'Cancelada', no_asistio: 'No asistió' };
    return labels[estado] || estado || '';
  };
  const estadoCitaCls = (estado) => {
    const map = {
      pendiente: 'bg-amber-100 text-amber-700 dark:bg-amber-500/15 dark:text-amber-300',
      confirmada: 'bg-blue-100 text-blue-700 dark:bg-blue-500/15 dark:text-blue-300',
      completada: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/15 dark:text-emerald-300',
      cancelada: 'bg-rose-100 text-rose-700 dark:bg-rose-500/15 dark:text-rose-300',
      no_asistio: 'bg-slate-200 text-slate-700 dark:bg-slate-700 dark:text-slate-200',
    };
    return map[estado] || 'bg-cream-100 text-plum-600 dark:bg-plum-700 dark:text-cream-100';
  };
  const formatearFechaLarga = (fecha) => {
    if (!fecha) return '';
    const d = new Date(String(fecha).slice(0, 10) + 'T00:00:00');
    if (Number.isNaN(d.getTime())) return fecha;
    return d.toLocaleDateString('es-VE', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });
  };

  const set = (k, v) => setForm((prev) => {
    const next = { ...prev, [k]: v };
    if (k === 'fecha' && prev.hora) next.hora = '';
    return next;
  });

  const abrirWhatsApp = (datos) => {
    const fecha = datos.fecha ? datos.fecha.split('-').reverse().join('/') : '';
    const hora = datos.hora || '';
    const srv = servicioSeleccionado?.nombre ? `\nServicio: ${servicioSeleccionado.nombre}` : '';
    const msg = `Hola, quiero agendar una cita en ${nombreNegocio}.\nNombre: ${datos.nombre_cliente}\nTeléfono: ${datos.telefono}\nFecha: ${fecha}\nHora: ${hora}${srv}${datos.notas ? `\nNotas: ${datos.notas}` : ''}`;
    const url = telefonoEmpresa
      ? `https://wa.me/${telefonoEmpresa}?text=${encodeURIComponent(msg)}`
      : `https://wa.me/?text=${encodeURIComponent(msg)}`;
    window.open(url, '_blank', 'noopener,noreferrer');
  };

  const enviar = async (e) => {
    if (e) e.preventDefault();
    setError('');
    setOk(null);
    if (!form.nombre_cliente.trim()) return setError('El nombre es obligatorio.');
    if (!form.telefono.trim()) return setError('El teléfono es obligatorio.');
    if (!form.fecha) return setError('Selecciona una fecha.');
    if (!form.hora) return setError('Selecciona una hora.');
    if (form.hora < '08:00' || form.hora > '17:00') return setError('El horario de atención es de 8:00 AM a 5:00 PM.');
    if (ocupadas.includes(form.hora)) return setError('Ese horario ya está ocupado. Selecciona otra hora.');
    if (!form.alergias.trim()) return setError("Indica tus alergias (o escribe 'Ninguna').");
    if (!form.tratamientos_previos.trim()) return setError("Indica tratamientos realizados anteriormente (o escribe 'Ninguno').");
    if (!form.patologias.trim()) return setError("Indica patologías/condiciones médicas (o escribe 'Ninguna').");
    if (!form.consentimiento_aceptado) return setError('Debes aceptar el consentimiento informado para continuar.');
    if (!form.firma_digital.trim()) return setError('Escribe tu nombre completo como firma digital.');

    if (!esCliente) {
      try { localStorage.setItem('prefill_registro', JSON.stringify({ nombre: form.nombre_cliente.trim(), telefono: form.telefono.trim(), email: form.email.trim() })); } catch(_) {}
      setPendienteEnviar(true);
      setAuthAbierto(true);
      return;
    }

    try { localStorage.setItem('prefill_registro', JSON.stringify({ nombre: form.nombre_cliente.trim(), telefono: form.telefono.trim(), email: form.email.trim() })); } catch(_) {}
    setEnviando(true);
    const servicioSel = servicios.find((s) => String(s.id) === String(form.servicio_id));
    const hcResumen = [
      `--- Historia Clínica ---`,
      `Alergias: ${form.alergias.trim()}`,
      `Tratamientos anteriores: ${form.tratamientos_previos.trim()}`,
      `Patologías/condiciones: ${form.patologias.trim()}`,
      `--- Consentimiento (digital) ---`,
      `Aceptado: Sí`,
      `Firma (nombre): ${form.firma_digital.trim()}`,
      `Texto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).`,
    ].join('\n');
    const notasFinal = [form.notas.trim(), hcResumen].filter(Boolean).join('\n\n');
    const payload = {
      nombre_cliente: form.nombre_cliente.trim(),
      telefono: form.telefono.trim(),
      email: form.email.trim(),
      servicio_id: form.servicio_id ? Number(form.servicio_id) : null,
      duracion_min: servicioSel?.duracion_min ? Number(servicioSel.duracion_min) : 30,
      fecha: form.fecha,
      hora: form.hora,
      notas: notasFinal,
      historia_clinica: {
        alergias: form.alergias.trim(),
        tratamientos_previos: form.tratamientos_previos.trim(),
        patologias: form.patologias.trim(),
      },
      consentimiento: {
        aceptado: true,
        firma_nombre: form.firma_digital.trim(),
        texto: 'Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).',
      },
    };
    const res = await api.post('citas/solicitar', payload);
    setEnviando(false);
    if (!res?.success) {
      setError(res?.error || 'No se pudo enviar la solicitud.');
      return;
    }
    setOk(res?.datos?.mensaje || 'Solicitud enviada correctamente.');
    setForm((prev) => ({ ...inicial, nombre_cliente: prev.nombre_cliente, telefono: prev.telefono, email: prev.email }));
    cargarProgramadas({ current: true });
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 pb-10">
      <section className="animate-rise relative overflow-hidden rounded-[2rem] border border-cream-200/80 bg-gradient-to-br from-cream-50 via-peach-100/70 to-lavender-100/80 p-5 shadow-[0_30px_70px_-45px_rgba(74,47,59,0.6)] sm:p-8 dark:border-plum-700/70 dark:from-plum-800 dark:via-plum-800/90 dark:to-plum-700/80">
        <div aria-hidden="true" className="pointer-events-none absolute -right-10 -top-16 h-56 w-56 rounded-full bg-blush-300/30 blur-2xl dark:bg-blush-500/10" />
        <div className="relative grid gap-7 lg:grid-cols-[1fr_1fr] lg:items-start">
          <div className="lg:pl-2">
            <span className="inline-flex items-center gap-2 rounded-full border border-blush-300/60 bg-white/70 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.24em] text-blush-600 dark:border-blush-400/30 dark:bg-plum-900/40 dark:text-blush-300">
              Agenda tu cita
            </span>
            <h1 className="mt-4 font-display text-2xl font-semibold leading-tight text-plum-800 sm:text-3xl lg:text-4xl dark:text-cream-50">
              Bienvenida a{' '}
              <span
                className="ml-1 inline-block whitespace-nowrap text-[1.2em] leading-none tracking-wide text-[#C9A227] drop-shadow-[0_1px_1px_rgba(74,47,59,0.15)] sm:text-[1.35em] dark:text-[#E6C968]"
                style={{ fontFamily: '"Brush Script MT", "Segoe Script", "Bradley Hand", cursive', fontWeight: 400 }}
              >
                WO Fisio-Stetic
              </span>
            </h1>
            <p className="mt-3 max-w-xl text-sm leading-relaxed text-plum-500 dark:text-cream-200/70">
              Reserva tu espacio en {nombreNegocio}. Completa el formulario y te confirmaremos la cita.
            </p>

            <div className="mt-6 space-y-3">
              <div className="rounded-2xl border border-cream-200 bg-white/80 p-4 dark:border-plum-700 dark:bg-plum-900/40">
                <p className="text-[10px] font-bold uppercase tracking-[0.2em] text-plum-400 dark:text-cream-200/60">Horario de atención</p>
                <p className="mt-2 text-sm font-semibold text-plum-800 dark:text-cream-50">Lunes a Sábado</p>
                <p className="text-sm text-plum-500 dark:text-cream-200/70">8:00 AM a 5:00 PM</p>
                <p className="mt-2 text-sm font-semibold text-plum-800 dark:text-cream-50">Domingos</p>
                <p className="text-sm text-blush-600 dark:text-blush-300">Previa cita</p>
              </div>
            </div>
          </div>

          <div className="card-soft p-5 sm:p-6">
            <h2 className="font-display text-xl font-semibold text-plum-800 dark:text-cream-50">Solicitar cita</h2>
            <p className="mt-1 text-sm text-plum-500 dark:text-cream-200/70">Déjanos tus datos y el horario que prefieres.</p>

            <form onSubmit={enviar} className="mt-5 space-y-4">
              <div>
                <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Nombre y apellido *</label>
                <input value={form.nombre_cliente} onChange={(e) => set('nombre_cliente', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Tu nombre" />
              </div>
              <div className="grid gap-4 sm:grid-cols-2">
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Teléfono *</label>
                  <input value={form.telefono} onChange={(e) => set('telefono', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="0414..." />
                </div>
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Correo</label>
                  <input type="email" value={form.email} onChange={(e) => set('email', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="correo@ejemplo.com" />
                </div>
              </div>
              <div>
                <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Servicio</label>
                <select value={form.servicio_id} onChange={(e) => set('servicio_id', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50">
                  <option value="">Seleccionar servicio (opcional)</option>
                  {servicios.map((s) => <option key={s.id} value={s.id}>{s.nombre} — {formatearUSD(s.precio || 0)}</option>)}
                </select>
              </div>
              <div className="grid gap-4 sm:grid-cols-2">
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Fecha *</label>
                  <input type="date" value={form.fecha} onChange={(e) => set('fecha', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" />
                </div>
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Hora *</label>
                  <select value={form.hora} onChange={(e) => set('hora', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50">
                    <option value="">{cargandoHoras ? 'Cargando horarios...' : 'Selecciona una hora'}</option>
                    {SLOTS.map((slot) => {
                      const ocupada = ocupadas.includes(slot);
                      return (
                        <option key={slot} value={slot} disabled={ocupada}>
                          {formatearHoraAmPm(slot)}{ocupada ? ' (Ocupado)' : ''}
                        </option>
                      );
                    })}
                  </select>
                  <p className="mt-1 text-[11px] text-plum-400 dark:text-cream-200/60">Los horarios ocupados se bloquean automáticamente.</p>
                </div>
              </div>
              {domingo ? (
                <div className="rounded-xl border border-amber-200 bg-amber-50 px-3 py-2 text-xs text-amber-800 dark:border-amber-500/30 dark:bg-amber-500/10 dark:text-amber-200">
                  Los domingos la atención es <strong>previa cita</strong>. Tu solicitud quedará pendiente de confirmación.
                </div>
              ) : null}
              <div>
                <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Notas</label>
                <textarea rows={3} value={form.notas} onChange={(e) => set('notas', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Cuéntanos el motivo de tu cita (opcional)" />
              </div>

              <div className="rounded-2xl border border-cream-200 bg-cream-50/60 p-4 dark:border-plum-700 dark:bg-plum-900/30">
                <p className="text-[10px] font-bold uppercase tracking-[0.2em] text-blush-600 dark:text-blush-300">Historia Clínica</p>
                <p className="mt-1 text-xs text-plum-500 dark:text-cream-200/70">Información necesaria antes del servicio. Si no aplica, escribe <span className="font-semibold">Ninguna</span> / <span className="font-semibold">Ninguno</span>.</p>
                <div className="mt-3 space-y-3">
                  <div>
                    <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Alergias *</label>
                    <textarea rows={2} value={form.alergias} onChange={(e) => set('alergias', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Medicamentos, alimentos, látex, etc." />
                  </div>
                  <div>
                    <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Tratamientos realizados anteriormente *</label>
                    <textarea rows={2} value={form.tratamientos_previos} onChange={(e) => set('tratamientos_previos', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Procedimientos, cirugías o tratamientos previos relevantes" />
                  </div>
                  <div>
                    <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Patologías / condiciones médicas *</label>
                    <textarea rows={2} value={form.patologias} onChange={(e) => set('patologias', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Diabetes, hipertensión, lesiones, embarazo, etc." />
                  </div>
                </div>
              </div>

              <div className="rounded-2xl border border-blush-200/70 bg-blush-50/40 p-4 dark:border-blush-500/20 dark:bg-blush-500/10">
                <p className="text-[10px] font-bold uppercase tracking-[0.2em] text-blush-600 dark:text-blush-300">Consentimiento informado (digital)</p>
                <p className="mt-2 text-xs leading-relaxed text-plum-600 dark:text-cream-200/80">
                  Declaro que la información proporcionada en mi Historia Clínica es veraz. Entiendo que los servicios/tratamientos pueden implicar riesgos y <span className="font-semibold">acepto realizarlos bajo mi propia responsabilidad</span>, asumiendo los posibles riesgos asociados (“corro mi propio riesgo”).
                </p>
                <label className="mt-3 flex items-start gap-2 text-xs text-plum-700 dark:text-cream-100">
                  <input type="checkbox" checked={form.consentimiento_aceptado} onChange={(e) => set('consentimiento_aceptado', e.target.checked)} className="mt-0.5 h-4 w-4 rounded border-cream-300 text-blush-500 focus:ring-blush-400" />
                  <span>Leí y acepto el consentimiento informado. *</span>
                </label>
                <div className="mt-3">
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Firma digital (escriba su nombre completo) *</label>
                  <input value={form.firma_digital} onChange={(e) => set('firma_digital', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" placeholder="Nombre y apellido" />
                </div>
                <p className="mt-2 text-[11px] text-plum-400 dark:text-cream-200/60">Al marcar la casilla y escribir su nombre, se registra su aceptación de forma digital en esta solicitud.</p>
              </div>

              {error ? <div className="rounded-xl border border-rose-200 bg-rose-50 px-3 py-2 text-xs text-rose-700 dark:border-rose-500/30 dark:bg-rose-500/10 dark:text-rose-200">{error}</div> : null}
              {ok ? (
                <div className="rounded-xl border border-emerald-200 bg-emerald-50 px-3 py-3 text-sm text-emerald-800 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200">
                  <p>{ok}</p>
                  <p className="mt-2 text-xs text-emerald-900/80 dark:text-emerald-100/80">¿Desea pagar la consulta ahora? Si no paga ahora, quedará <span className="font-semibold">pendiente</span> para el día de la consulta.</p>
                  <div className="mt-3 flex flex-wrap gap-2">
                    <button type="button" onClick={() => abrirWhatsApp(form)} className="inline-flex rounded-full bg-emerald-600 px-4 py-2 text-xs font-semibold text-white hover:bg-emerald-700">
                      Pagar/coordinar por WhatsApp
                    </button>
                  </div>
                </div>
              ) : null}

              <div className="flex flex-wrap gap-3">
                <button type="submit" disabled={enviando} className="inline-flex items-center justify-center rounded-full bg-gradient-to-r from-blush-500 to-blush-400 px-5 py-2.5 text-sm font-semibold text-white shadow-lg shadow-blush-500/25 transition hover:-translate-y-0.5 disabled:opacity-60">
                  {enviando ? 'Enviando...' : 'Solicitar cita'}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    const s = servicios.find((x) => String(x.id) === String(form.servicio_id));
                    if (!s) { setError('Selecciona un servicio para añadir al carrito.'); return; }
                    agregarAlCarrito({ id: `s_${s.id}`, tipo: 'servicio', servicio_id: s.id, nombre: s.nombre, precio: Number(s.precio || 0), imagen: s.imagen || null, duracion_min: s.duracion_min || null, descripcion: s.descripcion || '' }, 1);
                    window.dispatchEvent(new CustomEvent('open-cart'));
                  }}
                  className="inline-flex items-center justify-center rounded-full border border-cream-200 bg-white px-5 py-2.5 text-sm font-semibold text-plum-700 hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-900/40 dark:text-cream-100"
                >
                  Añadir al carrito
                </button>
              </div>
            </form>
          </div>
        </div>
      </section>

      <section className="card-soft p-5 sm:p-6">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div>
            <span className="inline-flex items-center gap-2 rounded-full border border-blush-300/60 bg-white/70 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.24em] text-blush-600 dark:border-blush-400/30 dark:bg-plum-900/40 dark:text-blush-300">
              Agenda
            </span>
            <h2 className="mt-3 font-display text-xl font-semibold text-plum-800 dark:text-cream-50">Citas programadas</h2>
            <p className="mt-1 text-sm text-plum-500 dark:text-cream-200/70">Horarios ya reservados. Estos espacios aparecen bloqueados al agendar.</p>
          </div>
          <div className="rounded-full bg-cream-100 px-3 py-1 text-xs font-semibold text-plum-600 dark:bg-plum-800 dark:text-cream-100">
            {programadas.length} {programadas.length === 1 ? 'cita' : 'citas'}
          </div>
        </div>

        {cargandoProgramadas ? (
          <p className="mt-5 text-sm text-plum-500 dark:text-cream-200/70">Cargando citas...</p>
        ) : programadas.length === 0 ? (
          <div className="mt-5 rounded-2xl border border-dashed border-cream-300 bg-cream-50/60 px-4 py-6 text-center text-sm text-plum-500 dark:border-plum-700 dark:bg-plum-900/30 dark:text-cream-200/70">
            No hay citas programadas por ahora.
          </div>
        ) : (
          <div className="mt-5 space-y-4">
            {programadasPorFecha.map(([fecha, citasDia]) => (
              <div key={fecha} className="rounded-2xl border border-cream-200 bg-white/70 p-4 dark:border-plum-700 dark:bg-plum-900/30">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <p className="text-sm font-semibold capitalize text-plum-800 dark:text-cream-50">{formatearFechaLarga(fecha)}</p>
                  <span className="text-[11px] text-plum-400 dark:text-cream-200/60">{citasDia.length} {citasDia.length === 1 ? 'horario' : 'horarios'}</span>
                </div>
                <div className="mt-3 grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
                  {citasDia.map((c) => {
                    const pasada = esPasada(c);
                    const cancelada = c.estado === 'cancelada' || c.estado === 'no_asistio';
                    const realizada = pasada && !cancelada;
                    return (
                      <div key={c.id} className={`rounded-xl border px-3 py-2 ${realizada ? 'border-sage-200 bg-sage-500/5 dark:border-sage-500/20 dark:bg-sage-500/10' : 'border-cream-200 bg-cream-50/70 dark:border-plum-700 dark:bg-plum-800/60'}`}>
                        <div className="flex items-start justify-between gap-3">
                          <div className="min-w-0">
                            <p className={`text-sm font-semibold ${realizada ? 'text-plum-700 dark:text-cream-100' : 'text-plum-800 dark:text-cream-50'}`}>{formatearHoraAmPm(c.hora)}</p>
                            <p className="truncate text-[11px] text-plum-500 dark:text-cream-200/70">{c.servicio_nombre || 'Cita'}</p>
                            <p className="text-[10px] text-plum-400 dark:text-cream-200/60">{Number(c.duracion_min || 30)} min</p>
                          </div>
                          <div className="flex shrink-0 flex-col items-end gap-1">
                            <span className={`rounded-full px-2 py-0.5 text-[10px] font-semibold ${estadoCitaCls(c.estado)}`}>
                              {estadoCitaLabel(c.estado)}
                            </span>
                            {realizada ? (
                              <span className="rounded-full bg-sage-500/15 px-2 py-0.5 text-[10px] font-semibold text-sage-600 dark:bg-sage-500/20 dark:text-emerald-300">
                                Cita realizada
                              </span>
                            ) : null}
                          </div>
                        </div>
                        <div className="mt-2 border-t border-cream-200/70 pt-2 text-[11px] text-plum-600 dark:border-plum-700/70 dark:text-cream-200/80">
                          <p className="truncate"><span className="font-semibold">Cliente:</span> {c.nombre_cliente || '—'}</p>
                          {c.telefono ? <p className="truncate"><span className="font-semibold">Tel:</span> {c.telefono}</p> : null}
                          {c.email ? <p className="truncate"><span className="font-semibold">Correo:</span> {c.email}</p> : null}
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            ))}
          </div>
        )}
      </section>

      <ModalAuth
        abierto={authAbierto}
        contexto="pago"
        onCerrar={() => { setAuthAbierto(false); setPendienteEnviar(false); }}
        onExito={(tipo) => {
          if (tipo === 'cliente') {
            setAuthAbierto(false);
            // pendienteEnviar effect will trigger submit
          }
        }}
      />
    </div>
  );
}
