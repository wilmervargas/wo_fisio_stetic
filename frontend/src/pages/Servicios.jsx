import React, { useEffect, useMemo, useRef, useState } from 'react';
import { useEmpresa, nombreEmpresa } from '../hooks/useEmpresa';
import { api, imagenProductoUrl } from '../utils/api';
import { formatearUSD } from '../utils/formato';
import TestimoniosClientes from '../components/TestimoniosClientes';
import HeroMediaCarousel from '../components/HeroMediaCarousel';
import { useCarrito } from '../context/CarritoContext';

function normalizarTelefono(valor) {
  const digitos = String(valor || '').replace(/\D/g, '');
  if (!digitos) return '';
  if (digitos.startsWith('58')) return digitos;
  if (digitos.startsWith('0')) return '58' + digitos.slice(1);
  if (digitos.length === 10) return '58' + digitos;
  return digitos;
}

export default function Servicios() {
  const empresa = useEmpresa();
  const { agregarAlCarrito } = useCarrito();
  const [servicios, setServicios] = useState([]);
  const [cargando, setCargando] = useState(true);
  const [error, setError] = useState(null);
  const [busqueda, setBusqueda] = useState('');
  const [categoriaActiva, setCategoriaActiva] = useState('Todas');
  const [heroMedia, setHeroMedia] = useState([]);
  const [aviso, setAviso] = useState('');
  const avisoTimerRef = useRef(null);

  useEffect(() => {
    let vivo = true;
    (async () => {
      setCargando(true);
      try {
        const [res, resMedia] = await Promise.all([api.get('servicios'), api.get('hero-media')]);
        if (!vivo) return;
        if (res?.success) setServicios(Array.isArray(res.datos) ? res.datos : []);
        else setError(res?.error || 'No se pudieron cargar los servicios.');
        if (resMedia?.success && Array.isArray(resMedia.datos)) {
          setHeroMedia(resMedia.datos.map((m) => ({ type: m.tipo === 'video' ? 'video' : 'image', src: imagenProductoUrl(m.archivo) })));
        }
      } catch (e) {
        if (vivo) setError(e.message || 'Error al cargar servicios.');
      } finally {
        if (vivo) setCargando(false);
      }
    })();
    return () => { vivo = false; };
  }, []);

  const categorias = useMemo(() => {
    const set = new Set(servicios.map((s) => s.categoria_nombre).filter(Boolean));
    return ['Todas', ...Array.from(set).sort((a, b) => a.localeCompare(b, 'es'))];
  }, [servicios]);

  const filtrados = useMemo(() => {
    const q = busqueda.trim().toLowerCase();
    return servicios.filter((s) => {
      const coincideCat = categoriaActiva === 'Todas' || s.categoria_nombre === categoriaActiva;
      const coincideQ = !q || [s.nombre, s.descripcion, s.categoria_nombre].some((v) => String(v || '').toLowerCase().includes(q));
      return coincideCat && coincideQ;
    });
  }, [servicios, busqueda, categoriaActiva]);

  const telefono = normalizarTelefono(empresa?.telefono || (Array.isArray(empresa?.telefonos) ? empresa.telefonos[0] : ''));
  const nombreNegocio = nombreEmpresa(empresa);

  const consultar = (servicio) => {
    const msg = `Hola, me gustaría recibir información sobre el servicio "${servicio.nombre}" en ${nombreNegocio}.`;
    const url = telefono
      ? `https://wa.me/${telefono}?text=${encodeURIComponent(msg)}`
      : `https://wa.me/?text=${encodeURIComponent(msg)}`;
    window.open(url, '_blank', 'noopener,noreferrer');
  };

  const itemCarritoDeServicio = (s) => ({
    id: `s_${s.id}`,
    tipo: 'servicio',
    servicio_id: s.id,
    nombre: s.nombre,
    precio: Number(s.precio || 0),
    imagen: s.imagen || null,
    duracion_min: s.duracion_min || null,
    descripcion: s.descripcion || '',
  });


  return (
    <div className="mx-auto max-w-7xl space-y-6 pb-10">
      <section className="animate-rise relative overflow-hidden rounded-[2rem] border border-cream-200/80 bg-gradient-to-br from-cream-50 via-peach-100/70 to-lavender-100/80 p-5 shadow-[0_30px_70px_-45px_rgba(74,47,59,0.6)] sm:p-8 dark:border-plum-700/70 dark:from-plum-800 dark:via-plum-800/90 dark:to-plum-700/80">
        <HeroMediaCarousel slides={heroMedia} />
        <div aria-hidden="true" className="pointer-events-none absolute -right-10 -top-16 h-56 w-56 rounded-full bg-blush-300/30 blur-2xl dark:bg-blush-500/10" />
        <div className="relative grid gap-7 lg:grid-cols-[1fr_1fr] lg:items-center">
          <div className="lg:pl-2">
            <span className="inline-flex items-center gap-2 rounded-full border border-blush-300/60 bg-white/70 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.24em] text-blush-600 dark:border-blush-400/30 dark:bg-plum-900/40 dark:text-blush-300">
              Nuestros servicios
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
              Conoce los servicios de {nombreNegocio} y consúltanos por WhatsApp para agendar o recibir más información.
            </p>
          </div>
          <div className="w-full space-y-2 lg:ml-auto lg:-mt-6 lg:max-w-sm">
            <label htmlFor="buscador-servicios" className="block text-[9px] font-bold uppercase tracking-[0.24em] text-plum-400 dark:text-cream-200/60">Buscar servicio</label>
            <div className="relative">
              <span className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-xs">🔍</span>
              <input
                id="buscador-servicios"
                type="text"
                placeholder="Servicio o categoría..."
                value={busqueda}
                onChange={(e) => setBusqueda(e.target.value)}
                className="w-full rounded-full border border-cream-200 bg-white/90 py-2 pl-9 pr-3 text-xs text-plum-800 shadow-sm outline-none transition placeholder:text-plum-400/70 focus:border-blush-400 focus:ring-4 focus:ring-blush-300/25 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-50 dark:placeholder:text-cream-200/40 dark:focus:border-blush-400"
              />
            </div>
            <div className="flex flex-wrap items-center gap-2 text-[9px] font-semibold uppercase tracking-[0.14em] text-plum-400 dark:text-cream-200/60">
              <span className="rounded-full bg-white/70 px-2 py-0.5 dark:bg-plum-900/40">{filtrados.length} servicios</span>
            </div>
          </div>
        </div>
      </section>

            <section className="card-soft p-5">
        <p className="mb-2.5 text-[10px] font-bold uppercase tracking-[0.24em] text-plum-400 dark:text-cream-200/60">Categorías</p>
        <div className="flex flex-wrap gap-2">
          {categorias.map((cat) => {
            const activa = categoriaActiva === cat;
            return (
              <button
                key={cat}
                onClick={() => setCategoriaActiva(cat)}
                className={`rounded-full border px-4 py-2 text-xs font-semibold transition-all ${
                  activa
                    ? 'border-transparent bg-gradient-to-r from-blush-500 to-blush-400 text-white shadow-lg shadow-blush-500/30'
                    : 'border-cream-200 bg-white/80 text-plum-600 hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-800/60 dark:text-cream-200/80 dark:hover:border-blush-400/60 dark:hover:text-blush-300'
                }`}
              >
                {cat}
              </button>
            );
          })}
        </div>
      </section>

      {cargando && (
        <div className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {Array.from({ length: 3 }).map((_, i) => (
            <div key={i} className="card-soft overflow-hidden p-3">
              <div className="aspect-[4/3] animate-pulse rounded-[1.35rem] bg-cream-100 dark:bg-plum-700/50" />
              <div className="space-y-2 p-3">
                <div className="h-4 w-4/5 animate-pulse rounded-full bg-cream-100 dark:bg-plum-700/50" />
                <div className="h-3 w-2/5 animate-pulse rounded-full bg-cream-100/80 dark:bg-plum-700/40" />
              </div>
            </div>
          ))}
        </div>
      )}

      {error && !cargando && (
        <div className="card-soft border-blush-200 p-6 dark:border-blush-500/30">
          <h3 className="mb-2 font-display text-lg font-semibold text-blush-600 dark:text-blush-300">No pudimos cargar los servicios</h3>
          <p className="text-xs text-plum-500 dark:text-cream-200/70">{error}</p>
        </div>
      )}

      {!cargando && !error && filtrados.length === 0 && (
        <div className="card-soft p-10 text-center">
          <p className="font-display text-xl font-semibold text-plum-700 dark:text-cream-100">No hay servicios para mostrar</p>
          <p className="mt-2 text-sm text-plum-500 dark:text-cream-200/70">Prueba con otra categoría o búsqueda.</p>
        </div>
      )}

      {!cargando && !error && filtrados.length > 0 && (
        <section className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {filtrados.map((s) => {
            const img = s.imagen ? imagenProductoUrl(s.imagen) : '';
            return (
              <article key={s.id} className="card-soft group flex h-full flex-col overflow-hidden transition hover:-translate-y-1">
                <div className="relative aspect-[4/3] overflow-hidden bg-cream-100 dark:bg-plum-800/60">
                  {img ? (
                    <img src={img} alt={s.nombre} className="h-full w-full object-cover transition duration-500 group-hover:scale-[1.03]" loading="lazy" />
                  ) : (
                    <div className="flex h-full w-full items-center justify-center bg-gradient-to-br from-peach-100 to-lavender-100 dark:from-plum-800 dark:to-plum-700">
                      <span className="font-display text-3xl font-semibold text-blush-300 dark:text-blush-400/60">WO</span>
                    </div>
                  )}
                  {s.categoria_nombre ? (
                    <span className="absolute left-3 top-3 rounded-full bg-white/90 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.14em] text-plum-600 shadow-sm dark:bg-plum-900/80 dark:text-cream-100">
                      {s.categoria_nombre}
                    </span>
                  ) : null}
                </div>
                <div className="flex flex-1 flex-col p-5">
                  <h3 className="font-display text-xl font-semibold text-plum-800 dark:text-cream-50">{s.nombre}</h3>
                  {s.descripcion ? (
                    <p className="mt-2 line-clamp-3 text-sm leading-relaxed text-plum-500 dark:text-cream-200/70">{s.descripcion}</p>
                  ) : null}
                  <div className="mt-4 flex flex-wrap items-center gap-2 text-xs text-plum-500 dark:text-cream-200/70">
                    {s.duracion_min ? <span className="rounded-full bg-cream-100 px-2.5 py-1 dark:bg-plum-800">{s.duracion_min} min</span> : null}
                    <span className="rounded-full bg-sage-500/10 px-2.5 py-1 text-[10px] font-bold uppercase tracking-wide text-sage-500 dark:bg-sage-500/15 dark:text-emerald-300">Disponible</span>
                  </div>

                  <div className="mt-auto flex items-end justify-between gap-2 border-t border-cream-200/80 pt-4 dark:border-plum-700/70">
                    <div>
                      <span className="font-display text-xl font-semibold text-plum-800 dark:text-cream-50">
                        {Number(s.precio_desde) === 1 ? 'Desde ' : ''}{formatearUSD(s.precio || 0)}
                      </span>
                    </div>
                    <div className="flex gap-1.5">
                      <button
                        type="button"
                        onClick={() => consultar(s)}
                        className="rounded-full border border-cream-200 bg-white/80 px-3 py-2 text-[10px] font-bold uppercase tracking-wide text-plum-600 transition hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-900/50 dark:text-cream-100 dark:hover:border-blush-400/60 dark:hover:text-blush-300"
                        title="Consultar por WhatsApp"
                      >
                        Consultar
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          agregarAlCarrito(itemCarritoDeServicio(s), 1);
                          setAviso(`"${s.nombre}" añadido al carrito.`);
                          window.clearTimeout(avisoTimerRef.current);
                          avisoTimerRef.current = window.setTimeout(() => setAviso(''), 1800);
                        }}
                        className="inline-flex items-center gap-2 rounded-full bg-gradient-to-r from-blush-500 to-blush-400 px-3 py-2 text-[10px] font-bold uppercase tracking-wide text-white shadow-md shadow-blush-500/25 transition-all hover:-translate-y-0.5 hover:shadow-lg hover:shadow-blush-500/35"
                        title="Añadir al carrito"
                        aria-label={`Añadir ${s.nombre} al carrito`}
                      >
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" className="h-4 w-4" aria-hidden="true">
                          <path strokeLinecap="round" strokeLinejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 00-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 00-16.536-1.84M7.5 14.25L5.106 5.272M6 20.25a.75.75 0 11-1.5 0 .75.75 0 011.5 0zm12.75 0a.75.75 0 11-1.5 0 .75.75 0 011.5 0z" />
                        </svg>
                        Añadir
                      </button>
                    </div>
                  </div>
                </div>
              </article>
            );
          })}
        </section>
      )}

      {aviso ? (
        <div className="pointer-events-none fixed bottom-5 left-1/2 z-30 -translate-x-1/2 rounded-full bg-plum-800 px-5 py-3 text-sm font-medium text-cream-50 shadow-lg dark:bg-cream-100 dark:text-plum-900">
          {aviso}
        </div>
      ) : null}
      <TestimoniosClientes />
    </div>
  );
}
