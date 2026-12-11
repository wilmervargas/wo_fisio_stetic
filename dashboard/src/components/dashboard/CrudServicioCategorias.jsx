import { useCallback, useEffect, useState } from 'react';
import { api } from '../../services/api';
import { useDebounce } from '../../hooks/useDebounce';
import { useConfirm } from '../ui/ConfirmProvider';
import { useToast } from '../ui/ToastProvider';
import Boton from '../ui/Boton';
import Modal from '../ui/Modal';
import { BarraFiltros, Buscador } from '../ui/BarraFiltros';
import { Campo, Input, Select, TextArea } from '../ui/Campo';
import { Acciones, BadgeEstado, Tabla, Td, Th } from '../ui/Tabla';
import { usePaginacion } from '../../hooks/usePaginacion';
import Paginacion from '../ui/Paginacion';

const formVacio = { nombre: '', descripcion: '', idestatus: 1 };

export default function CrudServicioCategorias() {
  const confirmar = useConfirm();
  const toast = useToast();
  const [items, setItems] = useState([]);
  const [cargando, setCargando] = useState(true);
  const [filtros, setFiltros] = useState({ q: '', estatus: '' });
  const [modalAbierto, setModalAbierto] = useState(false);
  const [editando, setEditando] = useState(null);
  const [form, setForm] = useState(formVacio);
  const [guardando, setGuardando] = useState(false);
  const qDebounced = useDebounce(filtros.q);

  const cargar = useCallback(async () => {
    setCargando(true);
    const res = await api.get('servicios/categorias', 'todos=1');
    if (res.success) setItems(res.datos || []);
    else toast.error(res.error || 'No se pudieron cargar las categorías de servicios');
    setCargando(false);
  }, [toast]);

  useEffect(() => { cargar(); }, [cargar]);

  const filtrados = items.filter((c) => {
    const q = (qDebounced || '').trim().toLowerCase();
    const okQ = !q || [c.nombre, c.descripcion].some((v) => String(v || '').toLowerCase().includes(q));
    const okE = filtros.estatus === '' || String(c.idestatus) === String(filtros.estatus);
    return okQ && okE;
  });

  const abrirCrear = () => { setEditando(null); setForm(formVacio); setModalAbierto(true); };
  const abrirEditar = (c) => { setEditando(c); setForm({ nombre: c.nombre || '', descripcion: c.descripcion || '', idestatus: Number(c.idestatus) === 1 ? 1 : 2 }); setModalAbierto(true); };

  const guardar = async (e) => {
    e.preventDefault();
    if (!form.nombre.trim()) return toast.error('El nombre es obligatorio');
    setGuardando(true);
    const payload = { nombre: form.nombre.trim(), descripcion: form.descripcion.trim(), idestatus: Number(form.idestatus) };
    const res = editando ? await api.put('servicios/categorias', editando.id, payload) : await api.post('servicios/categorias', payload);
    setGuardando(false);
    if (!res.success) return toast.error(res.error || 'No se pudo guardar');
    toast.exito(editando ? 'Categoría actualizada' : 'Categoría creada');
    setModalAbierto(false);
    cargar();
  };

  const desactivar = async (c) => {
    const ok = await confirmar({ titulo: 'Desactivar categoría', mensaje: `¿Deseas desactivar "${c.nombre}"?`, variante: 'advertencia', textoConfirmar: 'Sí, desactivar' });
    if (!ok) return;
    const res = await api.put('servicios/categorias', c.id, { nombre: c.nombre, descripcion: c.descripcion || '', idestatus: 2 });
    if (!res.success) return toast.error(res.error || 'No se pudo desactivar');
    toast.exito('Categoría desactivada'); cargar();
  };

  const reactivar = async (c) => {
    const res = await api.put('servicios/categorias', c.id, { nombre: c.nombre, descripcion: c.descripcion || '', idestatus: 1 });
    if (!res.success) return toast.error(res.error || 'No se pudo reactivar');
    toast.exito('Categoría reactivada'); cargar();
  };

  const eliminar = async (c) => {
    const ok = await confirmar({ titulo: 'Eliminar categoría', mensaje: `Eliminará "${c.nombre}" permanentemente.`, variante: 'peligro', textoConfirmar: 'Sí, eliminar', detalle: ['No se puede deshacer.', 'Solo se permite si no tiene servicios vinculados.'], checkLabel: 'Entiendo que esta acción es permanente.' });
    if (!ok) return;
    const res = await api.delete('servicios/categorias', c.id);
    if (!res.success) return toast.error(res.error || 'No se pudo eliminar');
    toast.exito('Categoría eliminada'); cargar();
  };

  const limpiar = () => setFiltros({ q: '', estatus: '' });
  const hayFiltros = filtros.q !== '' || filtros.estatus !== '';
  const { pagina, setPagina, totalPaginas, itemsPagina, total, desde, hasta, porPagina } = usePaginacion(filtrados, 50, JSON.stringify({ qDebounced, estatus: filtros.estatus }));

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h2 className="text-2xl font-bold text-slate-900 dark:text-white">Categorías de servicios</h2>
          <p className="mt-1 text-sm text-slate-500 dark:text-slate-400">Organiza los servicios por categoría</p>
        </div>
        <div className="flex items-center gap-2">
          <Boton variante="info" icono="refrescar" onClick={cargar} cargando={cargando}>Actualizar</Boton>
          <Boton variante="primario" icono="mas" onClick={abrirCrear}>Nueva categoría</Boton>
        </div>
      </div>

      <BarraFiltros total={filtrados.length} etiqueta="categorías" onLimpiar={limpiar} puedeLimpiar={hayFiltros}>
        <Buscador valor={filtros.q} onChange={(q) => setFiltros({ ...filtros, q })} placeholder="Buscar por nombre o descripción..." className="col-span-2 md:w-72" />
        <Select value={filtros.estatus} onChange={(e) => setFiltros({ ...filtros, estatus: e.target.value })} className="md:w-40">
          <option value="">Todos los estados</option>
          <option value="1">Activas</option>
          <option value="2">Inactivas</option>
        </Select>
      </BarraFiltros>

      <Tabla colSpan={6} cargando={cargando} vacio={filtrados.length === 0} textoVacio="No hay categorías para los filtros seleccionados." cabecera={<>
        <Th>ID</Th><Th>Nombre</Th><Th>Descripción</Th><Th align="right">Servicios</Th><Th>Estado</Th><Th align="center">Acciones</Th>
      </>}>
        {itemsPagina.map((c) => {
          const activa = Number(c.idestatus) === 1;
          return (
            <tr key={c.id} className="hover:bg-slate-50 dark:hover:bg-slate-800/40 transition-colors">
              <Td className="font-mono text-slate-500">#{c.id}</Td>
              <Td className="font-bold text-slate-900 dark:text-white">{c.nombre}</Td>
              <Td className="text-slate-400 max-w-[260px] truncate">{c.descripcion || '—'}</Td>
              <Td align="right" className="text-emerald-400 font-bold">{c.total_servicios ?? 0}</Td>
              <Td><BadgeEstado activo={activa} activoLabel="Activa" inactivoLabel="Inactiva" /></Td>
              <Td align="center"><Acciones>
                <Boton tamano="sm" variante="neutral" icono="editar" onClick={() => abrirEditar(c)} title="Editar" aria-label="Editar"></Boton>
                {activa ? (
                  <Boton tamano="sm" variante="advertencia" icono="poder" onClick={() => desactivar(c)} title="Desactivar" aria-label="Desactivar"></Boton>
                ) : (
                  <Boton tamano="sm" variante="exito" icono="refrescar" onClick={() => reactivar(c)} title="Reactivar" aria-label="Reactivar"></Boton>
                )}
                <Boton tamano="sm" variante="peligro" icono="papelera" onClick={() => eliminar(c)} title="Eliminar" aria-label="Eliminar"></Boton>
              </Acciones></Td>
            </tr>
          );
        })}
      </Tabla>
      <Paginacion pagina={pagina} totalPaginas={totalPaginas} total={total} desde={desde} hasta={hasta} porPagina={porPagina} onChange={setPagina} />

      {modalAbierto && (
        <Modal titulo={editando ? 'Editar categoría' : 'Nueva categoría de servicio'} subtitulo={editando ? `ID #${editando.id}` : 'Registra una categoría para servicios'} icono="categoria" onClose={() => setModalAbierto(false)}
          footer={<><Boton variante="neutral" onClick={() => setModalAbierto(false)}>Cancelar</Boton><Boton type="submit" form="form-cat-servicio" variante="exito" icono="guardar" cargando={guardando}>{editando ? 'Guardar cambios' : 'Crear categoría'}</Boton></>}>
          <form id="form-cat-servicio" onSubmit={guardar} className="space-y-4">
            <Campo label="Nombre" required>
              <Input autoFocus required value={form.nombre} onChange={(e) => setForm({ ...form, nombre: e.target.value })} placeholder="Ej. Fisioterapia, Estética..." />
            </Campo>
            <Campo label="Descripción" hint="Opcional">
              <TextArea rows={3} value={form.descripcion} onChange={(e) => setForm({ ...form, descripcion: e.target.value })} placeholder="Describe brevemente esta categoría..." />
            </Campo>
            <Campo label="Estado">
              <Select value={form.idestatus} onChange={(e) => setForm({ ...form, idestatus: Number(e.target.value) })}>
                <option value={1}>Activa</option>
                <option value={2}>Inactiva</option>
              </Select>
            </Campo>
          </form>
        </Modal>
      )}
    </div>
  );
}
