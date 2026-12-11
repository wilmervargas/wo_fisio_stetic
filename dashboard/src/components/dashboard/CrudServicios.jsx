import { useCallback, useEffect, useState } from 'react';
import { api, imagenUrl } from '../../services/api';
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

const formVacio = {
  nombre: '',
  idcategoria: '',
  descripcion: '',
  duracion_min: '',
  precio: '',
  precio_desde: false,
  orden: '0',
  idestatus: 1,
};

export default function CrudServicios() {
  const confirmar = useConfirm();
  const toast = useToast();

  const [items, setItems] = useState([]);
  const [categorias, setCategorias] = useState([]);
  const [cargando, setCargando] = useState(true);
  const [filtros, setFiltros] = useState({ q: '', estatus: '', idcategoria: '' });
  const [modalAbierto, setModalAbierto] = useState(false);
  const [editando, setEditando] = useState(null);
  const [form, setForm] = useState(formVacio);
  const [guardando, setGuardando] = useState(false);
  const [archivoImagen, setArchivoImagen] = useState(null);
  const [preview, setPreview] = useState('');

  const qDebounced = useDebounce(filtros.q);

  const cargar = useCallback(async () => {
    setCargando(true);
    const params = new URLSearchParams({ todos: '1' });
    if (qDebounced) params.append('q', qDebounced);
    if (filtros.estatus !== '') params.append('estatus', filtros.estatus);
    if (filtros.idcategoria !== '') params.append('idcategoria', filtros.idcategoria);
    const [res, resCat] = await Promise.all([
      api.get('servicios', params.toString()),
      api.get('servicios/categorias', 'todos=1'),
    ]);
    if (res.success) setItems(res.datos || []);
    else toast.error(res.error || 'No se pudieron cargar los servicios');
    if (resCat?.success) setCategorias(resCat.datos || []);
    setCargando(false);
  }, [qDebounced, filtros.estatus, filtros.idcategoria, toast]);

  useEffect(() => { cargar(); }, [cargar]);

  const abrirCrear = () => {
    setEditando(null);
    setForm(formVacio);
    setArchivoImagen(null);
    setPreview('');
    setModalAbierto(true);
  };

  const abrirEditar = (item) => {
    setEditando(item);
    setForm({
      nombre: item.nombre || '',
      idcategoria: item.idcategoria ? String(item.idcategoria) : '',
      descripcion: item.descripcion || '',
      duracion_min: item.duracion_min ?? '',
      precio: item.precio ?? '',
      precio_desde: !!Number(item.precio_desde),
      orden: item.orden ?? '0',
      idestatus: Number(item.idestatus) === 1 ? 1 : 2,
    });
    setArchivoImagen(null);
    setPreview(item.imagen ? imagenUrl(item.imagen) : '');
    setModalAbierto(true);
  };

  const guardar = async (e) => {
    e.preventDefault();
    if (!form.nombre.trim()) {
      toast.error('El nombre del servicio es obligatorio');
      return;
    }
    setGuardando(true);
    const payload = {
      nombre: form.nombre.trim(),
      idcategoria: form.idcategoria ? Number(form.idcategoria) : null,
      descripcion: form.descripcion.trim(),
      duracion_min: form.duracion_min === '' ? null : Number(form.duracion_min),
      precio: form.precio === '' ? 0 : Number(form.precio),
      precio_desde: form.precio_desde ? 1 : 0,
      orden: Number(form.orden || 0),
      idestatus: Number(form.idestatus),
    };
    const res = editando
      ? await api.put('servicios', editando.id, payload)
      : await api.post('servicios', payload);
    if (!res.success) {
      setGuardando(false);
      toast.error(res.error || 'No se pudo guardar el servicio');
      return;
    }

    const id = editando ? editando.id : res?.datos?.id;
    if (archivoImagen && id) {
      const up = await api.subirImagen('servicios', id, archivoImagen);
      if (!up.success) toast.error(up.error || 'Servicio guardado, pero no se pudo subir la imagen');
    }

    setGuardando(false);
    toast.exito(editando ? 'Servicio actualizado correctamente' : 'Servicio creado correctamente');
    setModalAbierto(false);
    setEditando(null);
    setForm(formVacio);
    setArchivoImagen(null);
    setPreview('');
    cargar();
  };

  const desactivar = async (item) => {
    const ok = await confirmar({
      titulo: 'Desactivar servicio',
      mensaje: `¿Deseas desactivar el servicio "${item.nombre}"?`,
      variante: 'advertencia',
      textoConfirmar: 'Sí, desactivar',
      detalle: ['Dejará de mostrarse en la tienda.', 'Podrás reactivarlo más adelante.'],
    });
    if (!ok) return;
    const res = await api.delete('servicios', item.id);
    if (!res.success) return toast.error(res.error || 'No se pudo desactivar');
    toast.exito('Servicio desactivado');
    cargar();
  };

  const reactivar = async (item) => {
    const res = await api.put('servicios', item.id, { idestatus: 1 });
    if (!res.success) return toast.error(res.error || 'No se pudo reactivar');
    toast.exito('Servicio reactivado');
    cargar();
  };

  const eliminar = async (item) => {
    const ok = await confirmar({
      titulo: 'Eliminar servicio definitivamente',
      mensaje: `Esta acción eliminará el servicio "${item.nombre}" de forma permanente.`,
      variante: 'peligro',
      textoConfirmar: 'Sí, eliminar',
      detalle: ['No se puede deshacer.'],
      checkLabel: 'Entiendo que esta acción es permanente y no se puede deshacer.',
    });
    if (!ok) return;
    const res = await api.delete('servicios', item.id, 'fisico=1');
    if (!res.success) return toast.error(res.error || 'No se pudo eliminar');
    toast.exito('Servicio eliminado definitivamente');
    cargar();
  };

  const onImagen = (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setArchivoImagen(file);
    setPreview(URL.createObjectURL(file));
  };

  const limpiar = () => setFiltros({ q: '', estatus: '', idcategoria: '' });
  const hayFiltros = filtros.q !== '' || filtros.estatus !== '' || filtros.idcategoria !== '';
  const resetKey = JSON.stringify({ qDebounced, estatus: filtros.estatus, idcategoria: filtros.idcategoria });
  const { pagina, setPagina, totalPaginas, itemsPagina, total, desde, hasta, porPagina } = usePaginacion(items, 50, resetKey);

  const fmtPrecio = (v) => {
    const n = Number(v || 0);
    return n.toLocaleString('es-VE', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  };

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h2 className="text-2xl font-bold text-slate-900 dark:text-white">Servicios</h2>
          <p className="mt-1 text-sm text-slate-500 dark:text-slate-400">Gestiona el catálogo de servicios ofrecidos</p>
        </div>
        <div className="flex items-center gap-2">
          <Boton variante="info" icono="refrescar" onClick={cargar} cargando={cargando}>Actualizar</Boton>
          <Boton variante="primario" icono="mas" onClick={abrirCrear}>Nuevo servicio</Boton>
        </div>
      </div>

      <BarraFiltros total={items.length} etiqueta="servicios" onLimpiar={limpiar} puedeLimpiar={hayFiltros}>
        <Buscador valor={filtros.q} onChange={(q) => setFiltros({ ...filtros, q })} placeholder="Buscar por nombre o descripción..." className="col-span-2 md:w-72" />
        <Select value={filtros.idcategoria} onChange={(e) => setFiltros({ ...filtros, idcategoria: e.target.value })} className="md:w-48">
          <option value="">Todas las categorías</option>
          {categorias.map((c) => <option key={c.id} value={c.id}>{c.nombre}</option>)}
        </Select>
        <Select value={filtros.estatus} onChange={(e) => setFiltros({ ...filtros, estatus: e.target.value })} className="md:w-40">
          <option value="">Todos los estados</option>
          <option value="1">Activos</option>
          <option value="2">Inactivos</option>
        </Select>
      </BarraFiltros>

      <Tabla
        colSpan={7}
        cargando={cargando}
        vacio={items.length === 0}
        textoVacio="No hay servicios para los filtros seleccionados."
        cabecera={<>
          <Th>Servicio</Th>
          <Th>Categoría</Th>
          <Th align="right">Precio</Th>
          <Th>Duración</Th>
          <Th>Orden</Th>
          <Th>Estado</Th>
          <Th align="center">Acciones</Th>
        </>}
      >
        {itemsPagina.map((item) => {
          const activo = Number(item.idestatus) === 1;
          return (
            <tr key={item.id} className="hover:bg-slate-50 dark:hover:bg-slate-800/40 transition-colors">
              <Td>
                <div className="flex items-center gap-3">
                  {item.imagen ? (
                    <img src={imagenUrl(item.imagen)} alt={item.nombre} className="h-10 w-10 rounded-lg object-cover ring-1 ring-slate-200 dark:ring-slate-700" />
                  ) : (
                    <div className="grid h-10 w-10 place-items-center rounded-lg bg-slate-100 text-xs font-bold text-slate-400 dark:bg-slate-800">WO</div>
                  )}
                  <div className="min-w-0">
                    <p className="font-bold text-slate-900 dark:text-white truncate">{item.nombre}</p>
                    <p className="text-xs text-slate-400 truncate max-w-[260px]">{item.descripcion || '—'}</p>
                  </div>
                </div>
              </Td>
              <Td className="text-slate-500 dark:text-slate-400">{item.categoria_nombre || 'Sin categoría'}</Td>
              <Td align="right" className="font-semibold text-emerald-500">{Number(item.precio_desde) === 1 ? 'Desde ' : ''}{fmtPrecio(item.precio)}</Td>
              <Td className="text-slate-500 dark:text-slate-400">{item.duracion_min ? `${item.duracion_min} min` : '—'}</Td>
              <Td className="text-slate-500 dark:text-slate-400">{item.orden ?? 0}</Td>
              <Td><BadgeEstado activo={activo} activoLabel="Activo" inactivoLabel="Inactivo" /></Td>
              <Td align="center"><Acciones>
                <Boton tamano="sm" variante="neutral" icono="editar" onClick={() => abrirEditar(item)} title="Editar" aria-label="Editar"></Boton>
                {activo ? (
                  <Boton tamano="sm" variante="advertencia" icono="poder" onClick={() => desactivar(item)} title="Desactivar" aria-label="Desactivar"></Boton>
                ) : (
                  <Boton tamano="sm" variante="exito" icono="refrescar" onClick={() => reactivar(item)} title="Reactivar" aria-label="Reactivar"></Boton>
                )}
                <Boton tamano="sm" variante="peligro" icono="papelera" onClick={() => eliminar(item)} title="Eliminar" aria-label="Eliminar"></Boton>
              </Acciones></Td>
            </tr>
          );
        })}
      </Tabla>
      <Paginacion pagina={pagina} totalPaginas={totalPaginas} total={total} desde={desde} hasta={hasta} porPagina={porPagina} onChange={setPagina} />

      {modalAbierto && (
        <Modal
          titulo={editando ? 'Editar servicio' : 'Nuevo servicio'}
          subtitulo={editando ? `ID #${editando.id}` : 'Registra un servicio en el catálogo'}
          icono="catalogo"
          onClose={() => setModalAbierto(false)}
          footer={<>
            <Boton variante="neutral" onClick={() => setModalAbierto(false)}>Cancelar</Boton>
            <Boton type="submit" form="form-servicio" variante="exito" icono="guardar" cargando={guardando}>
              {editando ? 'Guardar cambios' : 'Crear servicio'}
            </Boton>
          </>}
        >
          <form id="form-servicio" onSubmit={guardar} className="space-y-4">
            <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
              <Campo label="Nombre" required className="sm:col-span-2">
                <Input autoFocus required value={form.nombre} onChange={(e) => setForm({ ...form, nombre: e.target.value })} placeholder="Ej. Masaje relajante, Limpieza facial..." />
              </Campo>
              <Campo label="Categoría">
                <Select value={form.idcategoria} onChange={(e) => setForm({ ...form, idcategoria: e.target.value })}>
                  <option value="">Sin categoría</option>
                  {categorias.filter((c) => Number(c.idestatus) === 1 || String(c.id) === String(form.idcategoria)).map((c) => (
                    <option key={c.id} value={c.id}>{c.nombre}</option>
                  ))}
                </Select>
              </Campo>
              <Campo label="Duración (minutos)" hint="Opcional">
                <Input type="number" min="0" value={form.duracion_min} onChange={(e) => setForm({ ...form, duracion_min: e.target.value })} placeholder="Ej. 60" />
              </Campo>
              <Campo label="Precio (USD)" required>
                <Input type="number" min="0" step="0.01" value={form.precio} onChange={(e) => setForm({ ...form, precio: e.target.value })} placeholder="0.00" />
              </Campo>
              <Campo label="Mostrar como">
                <label className="flex items-center gap-2 rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm text-slate-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200">
                  <input type="checkbox" checked={!!form.precio_desde} onChange={(e) => setForm({ ...form, precio_desde: e.target.checked })} />
                  Precio "desde"
                </label>
              </Campo>
              <Campo label="Orden" hint="Menor = aparece primero">
                <Input type="number" value={form.orden} onChange={(e) => setForm({ ...form, orden: e.target.value })} />
              </Campo>
              <Campo label="Estado">
                <Select value={form.idestatus} onChange={(e) => setForm({ ...form, idestatus: Number(e.target.value) })}>
                  <option value={1}>Activo</option>
                  <option value={2}>Inactivo</option>
                </Select>
              </Campo>
              <Campo label="Descripción" className="sm:col-span-2">
                <TextArea rows={3} value={form.descripcion} onChange={(e) => setForm({ ...form, descripcion: e.target.value })} placeholder="Describe el servicio..." />
              </Campo>
              <Campo label="Imagen" hint="JPG, PNG, WEBP o GIF. Máx. 5 MB." className="sm:col-span-2">
                <div className="flex items-center gap-4">
                  {preview ? (
                    <img src={preview} alt="Vista previa" className="h-20 w-20 rounded-xl object-cover ring-1 ring-slate-200 dark:ring-slate-700" />
                  ) : (
                    <div className="grid h-20 w-20 place-items-center rounded-xl bg-slate-100 text-xs text-slate-400 dark:bg-slate-800">Sin imagen</div>
                  )}
                  <input type="file" accept="image/png,image/jpeg,image/webp,image/gif" onChange={onImagen} className="block w-full text-sm text-slate-500 file:mr-3 file:rounded-lg file:border-0 file:bg-indigo-50 file:px-3 file:py-2 file:text-sm file:font-semibold file:text-indigo-700 hover:file:bg-indigo-100 dark:file:bg-slate-800 dark:file:text-slate-200" />
                </div>
              </Campo>
            </div>
          </form>
        </Modal>
      )}
    </div>
  );
}
