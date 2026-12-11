import React, { useEffect, useMemo, useState } from 'react';
import { api } from '../utils/api';
import { useEmpresa, nombreEmpresa } from '../hooks/useEmpresa';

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
};

export default function Citas() {
  const empresa = useEmpresa();
  const [servicios, setServicios] = useState([]);
  const [form, setForm] = useState(inicial);
  const [enviando, setEnviando] = useState(false);
  const [ok, setOk] = useState(null);
  const [error, setError] = useState('');

  useEffect(() => {
    let vivo = true;
    (async () => {
      const res = await api.get('servicios');
      if (!vivo) return;
      if (res?.success) setServicios(Array.isArray(res.datos) ? res.datos : []);
    })();
    return () => { vivo = false; };
  }, []);

  const nombreNegocio = nombreEmpresa(empresa);
  const telefonoEmpresa = normalizarTelefono(empresa?.telefono || (Array.isArray(empresa?.telefonos) ? empresa.telefonos[0] : ''));
  const domingo = esDomingo(form.fecha);

  const servicioSeleccionado = useMemo(
    () => servicios.find((s) => String(s.id) === String(form.servicio_id)),
    [servicios, form.servicio_id]
  );

  const set = (k, v) => setForm((prev) => ({ ...prev, [k]: v }));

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
    e.preventDefault();
    setError('');
    setOk(null);
    if (!form.nombre_cliente.trim()) return setError('El nombre es obligatorio.');
    if (!form.telefono.trim()) return setError('El teléfono es obligatorio.');
    if (!form.fecha) return setError('Selecciona una fecha.');
    if (!form.hora) return setError('Selecciona una hora.');
    if (form.hora < '08:00' || form.hora > '17:00') return setError('El horario de atención es de 8:00 AM a 5:00 PM.');

    setEnviando(true);
    const payload = {
      nombre_cliente: form.nombre_cliente.trim(),
      telefono: form.telefono.trim(),
      email: form.email.trim(),
      servicio_id: form.servicio_id ? Number(form.servicio_id) : null,
      fecha: form.fecha,
      hora: form.hora,
      notas: form.notas.trim(),
    };
    const res = await api.post('citas/solicitar', payload);
    setEnviando(false);
    if (!res?.success) {
      setError(res?.error || 'No se pudo enviar la solicitud.');
      return;
    }
    setOk(res?.datos?.mensaje || 'Solicitud enviada correctamente.');
    setForm((prev) => ({ ...inicial, nombre_cliente: prev.nombre_cliente, telefono: prev.telefono, email: prev.email }));
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 pb-10">
      <section className="animate-rise relative overflow-hidden rounded-[2rem] border border-cream-200/80 bg-gradient-to-br from-cream-50 via-peach-100/70 to-lavender-100/80 p-6 shadow-[0_30px_70px_-45px_rgba(74,47,59,0.6)] sm:p-10 dark:border-plum-700/70 dark:from-plum-800 dark:via-plum-800/90 dark:to-plum-700/80">
        <div aria-hidden="true" className="pointer-events-none absolute -right-10 -top-16 h-56 w-56 rounded-full bg-blush-300/30 blur-2xl dark:bg-blush-500/10" />
        <div className="relative grid gap-7 lg:grid-cols-[1fr_1fr] lg:items-start">
          <div className="lg:pl-8">
            <span className="inline-flex items-center gap-2 rounded-full border border-blush-300/60 bg-white/70 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.24em] text-blush-600 dark:border-blush-400/30 dark:bg-plum-900/40 dark:text-blush-300">
              Agenda tu cita
            </span>
            <h1 className="mt-4 font-display text-2xl font-semibold leading-tight text-plum-800 sm:text-3xl lg:text-4xl dark:text-cream-50">
              Bienvenida a{' '}
              <span className="font-black tracking-tight text-blush-600 dark:text-blush-300">WO</span>
              <span className="ml-1 font-semibold italic tracking-wide text-plum-700 dark:text-cream-100">Fisio-Stetic</span>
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
                  {servicios.map((s) => <option key={s.id} value={s.id}>{s.nombre}</option>)}
                </select>
              </div>
              <div className="grid gap-4 sm:grid-cols-2">
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Fecha *</label>
                  <input type="date" value={form.fecha} onChange={(e) => set('fecha', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" />
                </div>
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-plum-700 dark:text-cream-100">Hora *</label>
                  <input type="time" min="08:00" max="17:00" value={form.hora} onChange={(e) => set('hora', e.target.value)} className="w-full rounded-xl border border-cream-200 bg-white px-3 py-2.5 text-sm text-plum-800 outline-none focus:border-blush-400 focus:ring-4 focus:ring-blush-300/20 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50" />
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

              {error ? <div className="rounded-xl border border-rose-200 bg-rose-50 px-3 py-2 text-xs text-rose-700 dark:border-rose-500/30 dark:bg-rose-500/10 dark:text-rose-200">{error}</div> : null}
              {ok ? (
                <div className="rounded-xl border border-emerald-200 bg-emerald-50 px-3 py-3 text-sm text-emerald-800 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200">
                  <p>{ok}</p>
                  <button type="button" onClick={() => abrirWhatsApp(form)} className="mt-3 inline-flex rounded-full bg-emerald-600 px-4 py-2 text-xs font-semibold text-white hover:bg-emerald-700">
                    Confirmar por WhatsApp
                  </button>
                </div>
              ) : null}

              <div className="flex flex-wrap gap-3">
                <button type="submit" disabled={enviando} className="inline-flex items-center justify-center rounded-full bg-gradient-to-r from-blush-500 to-blush-400 px-5 py-2.5 text-sm font-semibold text-white shadow-lg shadow-blush-500/25 transition hover:-translate-y-0.5 disabled:opacity-60">
                  {enviando ? 'Enviando...' : 'Solicitar cita'}
                </button>
                <button type="button" onClick={() => abrirWhatsApp(form)} className="inline-flex items-center justify-center rounded-full border border-cream-200 bg-white px-5 py-2.5 text-sm font-semibold text-plum-700 hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-900/40 dark:text-cream-100">
                  Consultar por WhatsApp
                </button>
              </div>
            </form>
          </div>
        </div>
      </section>
    </div>
  );
}
