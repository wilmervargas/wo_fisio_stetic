import { useEffect, useMemo, useRef, useState } from 'react';
import { api, imagenProductoUrl } from '../utils/api';
import { useEmpresa } from '../hooks/useEmpresa';

export default function Galeria() {
  const empresa = useEmpresa();
  const [items, setItems] = useState([]);
  const [index, setIndex] = useState(0);
  const [pausado, setPausado] = useState(false);
  const touchStartX = useRef(null);
  const videoRefs = useRef({});
  const [cargando, setCargando] = useState(true);
  const [logoError, setLogoError] = useState(false);
  const logo = !logoError && empresa?.logo_url ? empresa.logo_url : null;

  useEffect(() => {
    let activo = true;
    api.get('carrusel').then((res) => {
      if (!activo) return;
      if (res?.success && Array.isArray(res.datos)) {
        setItems(res.datos.filter((it) => it && it.archivo));
      }
    }).catch(() => {}).finally(() => { if (activo) setCargando(false); });
    return () => { activo = false; };
  }, []);

  const total = items.length;
  const seguro = useMemo(() => (total > 0 ? ((index % total) + total) % total : 0), [index, total]);

  useEffect(() => {
    if (total <= 1 || pausado) return undefined;
    const t = setInterval(() => setIndex((i) => i + 1), 5000);
    return () => clearInterval(t);
  }, [total, pausado]);

  useEffect(() => {
    items.forEach((item, i) => {
      if (item?.tipo !== 'video') return;
      const el = videoRefs.current[i];
      if (!el) return;
      if (i === seguro) {
        el.muted = false;
        const p = el.play();
        if (p && typeof p.catch === 'function') p.catch(() => {
          // Si el navegador bloquea audio automático, reproducir en silencio.
          el.muted = true;
          el.play().catch(() => {});
        });
      } else {
        el.pause();
        el.currentTime = 0;
        el.muted = true;
      }
    });
  }, [seguro, items]);

  if (cargando) {
    return (
      <div className="card-soft p-10 text-center">
        <p className="text-[11px] font-semibold uppercase tracking-[0.24em] text-blush-500 dark:text-blush-300">Cargando galería...</p>
      </div>
    );
  }

  if (total === 0) {
    return (
      <div className="card-soft p-12 text-center">
        <div className="mx-auto mb-3 grid h-14 w-14 place-items-center rounded-full bg-blush-100 text-2xl dark:bg-plum-700/60">🖼️</div>
        <p className="font-display text-lg font-semibold text-plum-800 dark:text-cream-50">No hay imágenes en la galería</p>
        <p className="mt-1 text-sm text-plum-500 dark:text-cream-200/60">Cuando se agreguen imágenes desde el dashboard, aparecerán aquí.</p>
      </div>
    );
  }

  const ir = (n) => setIndex(((n % total) + total) % total);
  const prev = () => ir(seguro - 1);
  const next = () => ir(seguro + 1);

  const onTouchStart = (e) => { touchStartX.current = e.touches?.[0]?.clientX ?? null; };
  const onTouchEnd = (e) => {
    const start = touchStartX.current;
    const end = e.changedTouches?.[0]?.clientX ?? null;
    touchStartX.current = null;
    if (start == null || end == null) return;
    const delta = end - start;
    if (Math.abs(delta) > 40) {
      if (delta < 0) next();
      else prev();
    }
  };

  return (
    <div className="space-y-6">
      <section className="card-soft overflow-hidden p-0">
        <div className="flex items-center justify-between gap-3 px-5 py-4 sm:px-6">
          <div>
            <p className="text-[10px] font-bold uppercase tracking-[0.24em] text-blush-500 dark:text-blush-300">Galería</p>
            <h2 className="mt-1 font-display text-2xl font-semibold text-plum-800 dark:text-cream-50">Momentos y novedades</h2>
          </div>
          {total > 1 && (
            <div className="hidden items-center gap-2 sm:flex">
              <button type="button" onClick={prev} aria-label="Anterior" className="grid h-10 w-10 place-items-center rounded-full border border-cream-200 bg-white/80 text-plum-600 transition hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-800/70 dark:text-cream-100">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-5 w-5"><path strokeLinecap="round" strokeLinejoin="round" d="M15 19l-7-7 7-7" /></svg>
              </button>
              <button type="button" onClick={next} aria-label="Siguiente" className="grid h-10 w-10 place-items-center rounded-full border border-cream-200 bg-white/80 text-plum-600 transition hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-800/70 dark:text-cream-100">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-5 w-5"><path strokeLinecap="round" strokeLinejoin="round" d="M9 5l7 7-7 7" /></svg>
              </button>
            </div>
          )}
        </div>

        <div
          className="relative overflow-hidden bg-cream-100/60 dark:bg-plum-900/40"
          onMouseEnter={() => setPausado(true)}
          onMouseLeave={() => setPausado(false)}
          onTouchStart={onTouchStart}
          onTouchEnd={onTouchEnd}
        >
          <div
            className="flex transition-transform duration-700 ease-[cubic-bezier(0.22,1,0.36,1)]"
            style={{ transform: `translateX(-${seguro * 100}%)` }}
          >
            {items.map((item, i) => {
              const src = imagenProductoUrl(item.archivo);
              const esVideo = item.tipo === 'video';

              return (
                <div key={item.id ?? i} className="relative min-w-full">
                  <div className={esVideo ? 'relative flex h-[62vh] min-h-[420px] max-h-[760px] w-full items-center justify-center overflow-hidden bg-cream-100 py-3 dark:bg-plum-900/60 sm:h-[72vh]' : 'h-[62vh] min-h-[420px] max-h-[760px] w-full sm:h-[72vh]'}>
                    {esVideo ? (
                      <>
                        <div aria-hidden="true" className="absolute inset-0 bg-cream-100/95 dark:bg-plum-900/50" />
                        <div className="pointer-events-none absolute inset-y-0 left-0 hidden w-[calc(50%-min(20vh,210px))] items-center justify-end px-8 lg:flex">
                          <div className="max-w-sm text-right">
                            <p className="font-display text-2xl font-semibold leading-tight text-plum-800 xl:text-4xl dark:text-cream-50">
                              Bienvenida a{' '}
                              <span
                                className="ml-1 inline-block whitespace-nowrap text-[1.2em] leading-none tracking-wide text-[#C9A227] drop-shadow-[0_1px_1px_rgba(74,47,59,0.15)] dark:text-[#E6C968]"
                                style={{ fontFamily: '"Brush Script MT", "Segoe Script", "Bradley Hand", cursive', fontWeight: 400 }}
                              >
                                WO Fisio-Stetic
                              </span>
                            </p>
                            <p className="mt-4 text-sm leading-relaxed text-plum-500 xl:text-base dark:text-cream-200/70">
                              Conoce los servicios de WO-Fisioterapia y Estética y consúltanos por WhatsApp para agendar o recibir más información.
                            </p>
                          </div>
                        </div>
                                                <div className="pointer-events-none absolute inset-y-0 right-0 hidden w-[calc(50%-min(20vh,210px))] items-center justify-start px-8 lg:flex">
                          {logo ? (
                            <img
                              src={logo}
                              alt="Logo"
                              className="h-56 w-56 rounded-full bg-white/80 object-contain p-2 shadow-xl ring-2 ring-cream-200/80 xl:h-64 xl:w-64 dark:bg-plum-900/40 dark:ring-plum-700/70"
                            />
                          ) : null}
                        </div>
                        <div className="pointer-events-none absolute inset-x-0 top-3 z-20 px-4 text-center lg:hidden">
                          <p className="font-display text-lg font-semibold text-plum-800 dark:text-cream-50">
                            Bienvenida a{' '}
                            <span
                              className="ml-1 inline-block whitespace-nowrap text-[1.15em] leading-none tracking-wide text-[#C9A227] dark:text-[#E6C968]"
                              style={{ fontFamily: '"Brush Script MT", "Segoe Script", "Bradley Hand", cursive', fontWeight: 400 }}
                            >
                              WO Fisio-Stetic
                            </span>
                          </p>
                        </div>
                        <video
                          ref={(el) => { if (el) videoRefs.current[i] = el; else delete videoRefs.current[i]; }}
                          src={src}
                          className="relative z-10 aspect-[9/16] h-full w-auto max-w-full rounded-2xl object-cover shadow-2xl"
                          autoPlay={i === seguro}
                          muted={i !== seguro}
                          loop
                          playsInline
                          controls
                          preload="metadata"
                        />
                      </>
                    ) : (
                      <img src={src} alt={item.titulo || `Imagen ${i + 1}`} className="h-full w-full object-cover" loading={i === 0 ? 'eager' : 'lazy'} draggable="false" />
                    )}
                  </div>
                  {item.titulo ? (
                    <div className="pointer-events-none absolute inset-x-0 bottom-0 z-20 bg-gradient-to-t from-black/55 via-black/15 to-transparent px-5 py-5 sm:px-8 sm:py-6">
                      <p className="text-sm font-semibold text-white drop-shadow sm:text-lg">{item.titulo}</p>
                    </div>
                  ) : null}
                </div>
              );
            })}
          </div>

          {total > 1 && (
            <>
              <button type="button" onClick={prev} aria-label="Anterior" className="absolute left-3 top-1/2 z-10 grid h-10 w-10 -translate-y-1/2 place-items-center rounded-full bg-white/85 text-plum-700 shadow-md backdrop-blur transition hover:bg-white sm:hidden">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-5 w-5"><path strokeLinecap="round" strokeLinejoin="round" d="M15 19l-7-7 7-7" /></svg>
              </button>
              <button type="button" onClick={next} aria-label="Siguiente" className="absolute right-3 top-1/2 z-10 grid h-10 w-10 -translate-y-1/2 place-items-center rounded-full bg-white/85 text-plum-700 shadow-md backdrop-blur transition hover:bg-white sm:hidden">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-5 w-5"><path strokeLinecap="round" strokeLinejoin="round" d="M9 5l7 7-7 7" /></svg>
              </button>
            </>
          )}
        </div>

        {total > 1 && (
          <div className="flex items-center justify-center gap-2 px-4 py-4">
            {items.map((_, i) => (
              <button
                key={i}
                type="button"
                aria-label={`Ir a imagen ${i + 1}`}
                onClick={() => ir(i)}
                className={`h-2.5 rounded-full transition-all ${i === seguro ? 'w-7 bg-blush-500' : 'w-2.5 bg-plum-300/50 hover:bg-blush-300 dark:bg-cream-200/30'}`}
              />
            ))}
          </div>
        )}
      </section>
    </div>
  );
}
