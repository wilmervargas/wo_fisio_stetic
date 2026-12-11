import { useCallback, useEffect, useState } from 'react';
import { api, imagenUrl } from '../../services/api';
import { useConfirm } from '../ui/ConfirmProvider';
import { useToast } from '../ui/ToastProvider';
import Boton from '../ui/Boton';
import { Campo, Input, Select } from '../ui/Campo';
import { Acciones, BadgeEstado, Tabla, Td, Th } from '../ui/Tabla';

export default function ModuloContenidoWeb() {
  const confirmar = useConfirm();
  const toast = useToast();
  const [items, setItems] = useState([]);
  const [cargando, setCargando] = useState(true);
  const [subiendo, setSubiendo] = useState(false);
  const [archivo, setArchivo] = useState(null);
  const [titulo, setTitulo] = useState('');
  const [orden, setOrden] = useState('0');

  const cargar = useCallback(async () => {
    setCargando(true);
    const res = await api.get('hero-media', 'todos=1');
    if (res.success) setItems(res.datos || []);
    else toast.error(res.error || 'No se pudo cargar el contenido');
    setCargando(false);
  }, [toast]);

  useEffect(() => { cargar(); }, [cargar]);

  const subir = async (e) => {
    e.preventDefault();
    if (!archivo) return toast.error('Selecciona una foto o video');
    setSubiendo(true);
    try {
      const form = new FormData();
      form.append('archivo', archivo);
      form.append('titulo', titulo);
      form.append('orden', orden || '0');
      const host = window.location.hostname.includes(':') ? `[${window.location.hostname}]` : window.location.hostname;
      const base = `http://${host}:8000/index.php?url=`;
      const res = await fetch(`${base}hero-media`, { method: 'POST', credentials: 'include', headers: { 'X-App': 'panel' }, body: form });
      const data = await res.json().catch(() => ({ success: false, error: 'Respuesta inválida del servidor' }));
      if (!data.success) {
        toast.error(data.error || 'No se pudo subir el archivo');
      } else {
        toast.exito('Archivo cargado correctamente');
        setArchivo(null);
        setTitulo('');
        setOrden('0');
        e.target.reset();
        cargar();
      }
    } catch {
      toast.error('No se pudo conectar con el servidor');
    }
    setSubiendo(false);
  };

  const guardarCampo = async (item, cambios) => {
    const res = await api.put('hero-media', item.id, { ...item, ...cambios });
    if (!res.success) return toast.error(res.error || 'No se pudo actualizar');
    toast.exito('Actualizado');
    cargar();
  };

  const eliminar = async (item) => {
    const ok = await confirmar({ titulo: 'Eliminar archivo', mensaje: `¿Eliminar este ${item.tipo === 'video' ? 'video' : 'archivo'} del carrusel?`, variante: 'peligro', textoConfirmar: 'Sí, eliminar', detalle: ['Se eliminará del carrusel y del servidor.'] });
    if (!ok) return;
    const res = await api.delete('hero-media', item.id);
    if (!res.success) return toast.error(res.error || 'No se pudo eliminar');
    toast.exito('Eliminado');
    cargar();
  };

  return (
    <div className="space-y-4">
      <div>
        <h2 className="text-2xl font-bold text-slate-900 dark:text-white">Contenido web</h2>
        <p className="mt-1 text-sm text-slate-500 dark:text-slate-400">Sube fotos o videos cortos para el carrusel principal (hero) de la web. Se muestran automáticamente en Servicios y Tienda.</p>
      </div>

      <form onSubmit={subir} className="rounded-2xl border border-slate-200 bg-white p-4 dark:border-slate-800 dark:bg-slate-900">
        <div className="grid grid-cols-1 gap-4 md:grid-cols-4">
          <Campo label="Foto o video" required hint="JPG, PNG, WEBP, GIF, MP4, WEBM o MOV. Máx. 25 MB." className="md:col-span-2">
            <input type="file" accept="image/png,image/jpeg,image/webp,image/gif,video/mp4,video/webm,video/quicktime" onChange={(e) => setArchivo(e.target.files?.[0] || null)} className="block w-full text-sm text-slate-500 file:mr-3 file:rounded-lg file:border-0 file:bg-indigo-50 file:px-3 file:py-2 file:text-sm file:font-semibold file:text-indigo-700 hover:file:bg-indigo-100 dark:file:bg-slate-800 dark:file:text-slate-200" />
          </Campo>
          <Campo label="Título (opcional)">
            <Input value={titulo} onChange={(e) => setTitulo(e.target.value)} placeholder="Ej. Promoción, Equipo..." />
          </Campo>
          <Campo label="Orden">
            <Input type="number" value={orden} onChange={(e) => setOrden(e.target.value)} />
          </Campo>
        </div>
        <div className="mt-4 flex items-center gap-2">
          <Boton type="submit" variante="primario" icono="subir" cargando={subiendo}>Subir archivo</Boton>
          <Boton type="button" variante="neutral" icono="refrescar" onClick={cargar} cargando={cargando}>Actualizar</Boton>
        </div>
      </form>

      <Tabla colSpan={6} cargando={cargando} vacio={items.length === 0} textoVacio="No hay fotos ni videos cargados todavía." cabecera={<>
        <Th>Vista previa</Th><Th>Tipo</Th><Th>Título</Th><Th>Orden</Th><Th>Estado</Th><Th align="center">Acciones</Th>
      </>}>
        {items.map((item) => {
          const src = imagenUrl(item.archivo);
          const activo = Number(item.idestatus) === 1;
          return (
            <tr key={item.id} className="hover:bg-slate-50 dark:hover:bg-slate-800/40 transition-colors">
              <Td>
                {item.tipo === 'video' ? (
                  <video src={src} className="h-16 w-28 rounded-lg object-cover bg-slate-100" muted playsInline preload="metadata" />
                ) : (
                  <img src={src} alt={item.titulo || 'Media'} className="h-16 w-28 rounded-lg object-cover bg-slate-100" />
                )}
              </Td>
              <Td className="capitalize text-slate-600 dark:text-slate-300">{item.tipo === 'video' ? 'Video' : 'Foto'}</Td>
              <Td className="text-slate-700 dark:text-slate-200">{item.titulo || '—'}</Td>
              <Td>
                <input type="number" defaultValue={item.orden ?? 0} onBlur={(e) => {
                  const v = Number(e.target.value || 0);
                  if (v !== Number(item.orden || 0)) guardarCampo(item, { orden: v });
                }} className="w-20 rounded-lg border border-slate-200 bg-white px-2 py-1 text-sm dark:border-slate-700 dark:bg-slate-800 dark:text-white" />
              </Td>
              <Td><BadgeEstado activo={activo} activoLabel="Activo" inactivoLabel="Inactivo" /></Td>
              <Td align="center"><Acciones>
                {activo ? (
                  <Boton tamano="sm" variante="advertencia" onClick={() => guardarCampo(item, { idestatus: 2 })}>Desactivar</Boton>
                ) : (
                  <Boton tamano="sm" variante="exito" onClick={() => guardarCampo(item, { idestatus: 1 })}>Activar</Boton>
                )}
                <Boton tamano="sm" variante="peligro" icono="papelera" onClick={() => eliminar(item)} title="Eliminar" aria-label="Eliminar"></Boton>
              </Acciones></Td>
            </tr>
          );
        })}
      </Tabla>
    </div>
  );
}
