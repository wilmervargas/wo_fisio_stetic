import { useCallback, useEffect, useState } from 'react';
import { api } from '../../services/api';
import { useDebounce } from '../../hooks/useDebounce';
import { useConfirm } from '../ui/ConfirmProvider';
import { useToast } from '../ui/ToastProvider';
import Boton from '../ui/Boton';
import Modal from '../ui/Modal';
import { BarraFiltros, Buscador } from '../ui/BarraFiltros';
import { Campo, Input, Select, TextArea } from '../ui/Campo';
import { Acciones, Tabla, Td, Th } from '../ui/Tabla';
import { usePaginacion } from '../../hooks/usePaginacion';
import Paginacion from '../ui/Paginacion';

const ESTADOS = [
  { value: 'pendiente', label: 'Pendiente', cls: 'bg-amber-100 text-amber-700 dark:bg-amber-500/15 dark:text-amber-300' },
  { value: 'confirmada', label: 'Confirmada', cls: 'bg-blue-100 text-blue-700 dark:bg-blue-500/15 dark:text-blue-300' },
  { value: 'completada', label: 'Completada', cls: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/15 dark:text-emerald-300' },
  { value: 'cancelada', label: 'Cancelada', cls: 'bg-rose-100 text-rose-700 dark:bg-rose-500/15 dark:text-rose-300' },
  { value: 'no_asistio', label: 'No asistió', cls: 'bg-slate-200 text-slate-700 dark:bg-slate-700 dark:text-slate-200' },
];

const SLOTS = [];
for (let h = 8; h <= 17; h++) {
  for (const m of [0, 30]) {
    if (h === 17 && m > 0) continue;
    const hh = String(h).padStart(2, '0');
    const mm = String(m).padStart(2, '0');
    SLOTS.push(`${hh}:${mm}`);
  }
}

const estadoInfo = (v) => ESTADOS.find((e) => e.value === v) || { label: v || '—', cls: 'bg-slate-100 text-slate-600' };

const formVacio = () => ({
  nombre_cliente: '',
  telefono: '',
  email: '',
  servicio_id: '',
  fecha: '',
  hora: '',
  duracion_min: '',
  estado: 'pendiente',
  notas: '',
});

function formatearFecha(fecha) {
  if (!fecha) return '—';
  const [y, m, d] = String(fecha).split('-');
  if (!y || !m || !d) return fecha;
  return `${d}/${m}/${y}`;
}

function formatearHora(hora) {
  if (!hora) return '—';
  const [h, m] = String(hora).split(':');
  let hh = Number(h);
  const suf = hh >= 12 ? 'PM' : 'AM';
  hh = hh % 12 || 12;
  return `${hh}:${m} ${suf}`;
}

export default function ModuloCitas() {
  const confirmar = useConfirm();
  const toast = useToast();
  const [items, setItems] = useState([]);
  const [servicios, setServicios] = useState([]);
  const [cargando, setCargando] = useState(true);
  const [filtros, setFiltros] = useState({ q: '', estado: '', desde: '', hasta: '' });
  const [modalAbierto, setModalAbierto] = useState(false);
  const [editando, setEditando] = useState(null);
  const [form, setForm] = useState(formVacio());
  const [guardando, setGuardando] = useState(false);
  const [ocupadas, setOcupadas] = useState([]);
  const qDebounced = useDebounce(filtros.q);

  const cargar = useCallback(async () => {
    setCargando(true);
    const params = new URLSearchParams();
    if (qDebounced) params.append('q', qDebounced);
    if (filtros.estado) params.append('estado', filtros.estado);
    if (filtros.desde) params.append('desde', filtros.desde);
    if (filtros.hasta) params.append('hasta', filtros.hasta);
    const [res, resServ] = await Promise.all([
      api.get('citas', params.toString()),
      api.get('servicios', 'todos=1'),
    ]);
    if (res.success) setItems(res.datos || []);
    else toast.error(res.error || 'No se pudieron cargar las citas');
    if (resServ?.success) setServicios(resServ.datos || []);
    setCargando(false);
  }, [qDebounced, filtros.estado, filtros.desde, filtros.hasta, toast]);

  useEffect(() => { cargar(); }, [cargar]);

  useEffect(() => {
    let vivo = true;
    if (!modalAbierto || !form.fecha) { setOcupadas([]); return () => { vivo = false; }; }
    (async () => {
      const params = new URLSearchParams({ fecha: form.fecha });
      if (editando?.id) params.append('ignorar_id', String(editando.id));
      const res = await api.get('citas/disponibilidad', params.toString());
      if (!vivo) return;
      setOcupadas(res?.success && Array.isArray(res.datos?.ocupadas) ? res.datos.ocupadas : []);
    })();
    return () => { vivo = false; };
  }, [modalAbierto, form.fecha, editando?.id]);

  const abrirCrear = () => { setEditando(null); setForm(formVacio()); setModalAbierto(true); };
  const abrirEditar = (c) => {
    setEditando(c);
    setForm({
      nombre_cliente: c.nombre_cliente || '',
      telefono: c.telefono || '',
      email: c.email || '',
      servicio_id: c.servicio_id ? String(c.servicio_id) : '',
      fecha: c.fecha || '',
      hora: c.hora ? String(c.hora).slice(0, 5) : '',
      duracion_min: c.duracion_min ?? '',
      estado: c.estado || 'pendiente',
      notas: c.notas || '',
    });
    setModalAbierto(true);
  };

  const guardar = async (e) => {
    e.preventDefault();
    if (!form.nombre_cliente.trim()) return toast.error('El nombre del cliente es obligatorio');
    if (!form.fecha || !form.hora) return toast.error('La fecha y hora son obligatorias');
    setGuardando(true);
    const payload = {
      ...form,
      servicio_id: form.servicio_id ? Number(form.servicio_id) : null,
      duracion_min: form.duracion_min === '' ? null : Number(form.duracion_min),
    };
    const res = editando ? await api.put('citas', editando.id, payload) : await api.post('citas', payload);
    setGuardando(false);
    if (!res.success) return toast.error(res.error || 'No se pudo guardar la cita');
    toast.exito(editando ? 'Cita actualizada' : 'Cita creada');
    setModalAbierto(false);
    cargar();
  };

  const cambiarEstado = async (c, estado) => {
    const res = await api.put('citas', c.id, { estado });
    if (!res.success) return toast.error(res.error || 'No se pudo actualizar el estado');
    toast.exito('Estado actualizado');
    cargar();
  };

  const eliminar = async (c) => {
    const ok = await confirmar({ titulo: 'Eliminar cita', mensaje: `¿Eliminar la cita de "${c.nombre_cliente}"?`, variante: 'peligro', textoConfirmar: 'Sí, eliminar', detalle: ['Esta acción no se puede deshacer.'] });
    if (!ok) return;
    const res = await api.delete('citas', c.id);
    if (!res.success) return toast.error(res.error || 'No se pudo eliminar');
    toast.exito('Cita eliminada');
    cargar();
  };

  const limpiar = () => setFiltros({ q: '', estado: '', desde: '', hasta: '' });
  const hayFiltros = Object.values(filtros).some((v) => v !== '');
  const { pagina, setPagina, totalPaginas, itemsPagina, total, desde, hasta, porPagina } = usePaginacion(items, 50, JSON.stringify({ qDebounced, ...filtros }));

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h2 className="text-2xl font-bold text-slate-900 dark:text-white">Citas</h2>
          <p className="mt-1 text-sm text-slate-500 dark:text-slate-400">Agenda y solicitudes de citas. Horario: Lun-Sáb 8:00 AM a 5:00 PM. Domingos previa cita.</p>
        </div>
        <div className="flex items-center gap-2">
          <Boton variante="info" icono="refrescar" onClick={cargar} cargando={cargando}>Actualizar</Boton>
          <Boton variante="primario" icono="mas" onClick={abrirCrear}>Nueva cita</Boton>
        </div>
      </div>

      <BarraFiltros total={items.length} etiqueta="citas" onLimpiar={limpiar} puedeLimpiar={hayFiltros}>
        <Buscador valor={filtros.q} onChange={(q) => setFiltros({ ...filtros, q })} placeholder="Buscar por cliente, teléfono o servicio..." className="col-span-2 md:w-72" />
        <Select value={filtros.estado} onChange={(e) => setFiltros({ ...filtros, estado: e.target.value })} className="md:w-44">
          <option value="">Todos los estados</option>
          {ESTADOS.map((e) => <option key={e.value} value={e.value}>{e.label}</option>)}
        </Select>
        <Input type="date" value={filtros.desde} onChange={(e) => setFiltros({ ...filtros, desde: e.target.value })} className="md:w-40" />
        <Input type="date" value={filtros.hasta} onChange={(e) => setFiltros({ ...filtros, hasta: e.target.value })} className="md:w-40" />
      </BarraFiltros>

      <Tabla colSpan={7} cargando={cargando} vacio={items.length === 0} textoVacio="No hay citas para los filtros seleccionados." cabecera={<>
        <Th>Fecha / Hora</Th><Th>Cliente</Th><Th>Servicio</Th><Th>Contacto</Th><Th>Estado</Th><Th>Origen</Th><Th align="center">Acciones</Th>
      </>}>
        {itemsPagina.map((c) => {
          const est = estadoInfo(c.estado);
          return (
            <tr key={c.id} className="hover:bg-slate-50 dark:hover:bg-slate-800/40 transition-colors">
              <Td>
                <p className="font-semibold text-slate-900 dark:text-white">{formatearFecha(c.fecha)}</p>
                <p className="text-xs text-slate-500">{formatearHora(c.hora)}</p>
              </Td>
              <Td>
                <p className="font-semibold text-slate-900 dark:text-white">{c.nombre_cliente}</p>
                {c.notas ? <p className="text-xs text-slate-400 truncate max-w-[220px]">{c.notas}</p> : null}
              </Td>
              <Td className="text-slate-500 dark:text-slate-400">{c.servicio_nombre || '—'}</Td>
              <Td>
                <p className="text-sm text-slate-700 dark:text-slate-200">{c.telefono || '—'}</p>
                <p className="text-xs text-slate-400">{c.email || ''}</p>
              </Td>
              <Td><span className={`inline-flex rounded-full px-2.5 py-1 text-[11px] font-bold ${est.cls}`}>{est.label}</span></Td>
              <Td className="text-xs text-slate-500 capitalize">{c.origen || '—'}</Td>
              <Td align="center"><Acciones>
                <Boton tamano="sm" variante="neutral" icono="editar" onClick={() => abrirEditar(c)} title="Editar" aria-label="Editar"></Boton>
                {c.estado !== 'confirmada' ? <Boton tamano="sm" variante="exito" onClick={() => cambiarEstado(c, 'confirmada')} title="Confirmar">Confirmar</Boton> : null}
                {c.estado !== 'completada' ? <Boton tamano="sm" variante="info" onClick={() => cambiarEstado(c, 'completada')} title="Marcar completada">Completada</Boton> : null}
                {c.estado !== 'cancelada' ? <Boton tamano="sm" variante="advertencia" onClick={() => cambiarEstado(c, 'cancelada')} title="Cancelar">Cancelar</Boton> : null}
                <Boton tamano="sm" variante="peligro" icono="papelera" onClick={() => eliminar(c)} title="Eliminar" aria-label="Eliminar"></Boton>
              </Acciones></Td>
            </tr>
          );
        })}
      </Tabla>
      <Paginacion pagina={pagina} totalPaginas={totalPaginas} total={total} desde={desde} hasta={hasta} porPagina={porPagina} onChange={setPagina} />

      {modalAbierto && (
        <Modal titulo={editando ? 'Editar cita' : 'Nueva cita'} subtitulo={editando ? `ID #${editando.id}` : 'Agenda una cita'} icono="calendario" onClose={() => setModalAbierto(false)}
          footer={<><Boton variante="neutral" onClick={() => setModalAbierto(false)}>Cancelar</Boton><Boton type="submit" form="form-cita" variante="exito" icono="guardar" cargando={guardando}>{editando ? 'Guardar cambios' : 'Crear cita'}</Boton></>}>
          <form id="form-cita" onSubmit={guardar} className="space-y-4">
            <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
              <Campo label="Nombre del cliente" required className="sm:col-span-2">
                <Input required value={form.nombre_cliente} onChange={(e) => setForm({ ...form, nombre_cliente: e.target.value })} placeholder="Nombre y apellido" />
              </Campo>
              <Campo label="Teléfono" required>
                <Input value={form.telefono} onChange={(e) => setForm({ ...form, telefono: e.target.value })} placeholder="Ej. 0414..." />
              </Campo>
              <Campo label="Correo">
                <Input type="email" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} placeholder="correo@ejemplo.com" />
              </Campo>
              <Campo label="Servicio">
                <Select value={form.servicio_id} onChange={(e) => setForm({ ...form, servicio_id: e.target.value })}>
                  <option value="">Seleccionar servicio (opcional)</option>
                  {servicios.filter((s) => Number(s.idestatus) === 1 || String(s.id) === String(form.servicio_id)).map((s) => (
                    <option key={s.id} value={s.id}>{s.nombre}</option>
                  ))}
                </Select>
              </Campo>
              <Campo label="Estado">
                <Select value={form.estado} onChange={(e) => setForm({ ...form, estado: e.target.value })}>
                  {ESTADOS.map((e) => <option key={e.value} value={e.value}>{e.label}</option>)}
                </Select>
              </Campo>
              <Campo label="Fecha" required>
                <Input type="date" required value={form.fecha} onChange={(e) => setForm({ ...form, fecha: e.target.value, hora: '' })} />
              </Campo>
              <Campo label="Hora" required hint="Lun-Sáb 8:00 AM a 5:00 PM. Domingos previa cita. Horarios ocupados bloqueados.">
                <Select required value={form.hora} onChange={(e) => setForm({ ...form, hora: e.target.value })}>
                  <option value="">Selecciona una hora</option>
                  {SLOTS.map((slot) => {
                    const ocupada = ocupadas.includes(slot) && slot !== form.hora;
                    return <option key={slot} value={slot} disabled={ocupada}>{formatearHora(slot)}{ocupada ? ' (Ocupado)' : ''}</option>;
                  })}
                </Select>
              </Campo>
              <Campo label="Duración (min)" hint="Opcional">
                <Input type="number" min="0" value={form.duracion_min} onChange={(e) => setForm({ ...form, duracion_min: e.target.value })} />
              </Campo>
              <div className="hidden sm:block" />
              <Campo label="Notas" className="sm:col-span-2">
                <TextArea rows={3} value={form.notas} onChange={(e) => setForm({ ...form, notas: e.target.value })} placeholder="Observaciones, motivo de consulta, etc." />
              </Campo>
            </div>
          </form>
        </Modal>
      )}
    </div>
  );
}
