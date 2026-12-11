import { useEffect, useMemo, useState } from 'react';

export default function HeroMediaCarousel({
  slides = [],
  interval = 4500,
  className = '',
  overlayClassName = 'bg-gradient-to-r from-cream-50/90 via-cream-50/70 to-cream-50/35 dark:from-plum-900/85 dark:via-plum-900/65 dark:to-plum-900/35',
}) {
  const items = useMemo(
    () => (Array.isArray(slides) ? slides.filter((s) => s && s.src) : []),
    [slides]
  );
  const [index, setIndex] = useState(0);

  useEffect(() => {
    setIndex(0);
  }, [items.length]);

  useEffect(() => {
    if (items.length <= 1) return undefined;
    const t = setInterval(() => {
      setIndex((i) => (i + 1) % items.length);
    }, interval);
    return () => clearInterval(t);
  }, [items.length, interval]);

  if (items.length === 0) return null;

  const actual = items[index] || items[0];

  return (
    <div className={`absolute inset-0 overflow-hidden ${className}`} aria-hidden="true">
      {items.map((slide, i) => {
        const activa = i === index;
        const common = `absolute inset-0 h-full w-full object-cover transition-opacity duration-700 ${activa ? 'opacity-100' : 'opacity-0'}`;
        if (slide.type === 'video') {
          return (
            <video
              key={`${slide.src}-${i}`}
              className={common}
              src={slide.src}
              autoPlay
              muted
              loop
              playsInline
              preload="metadata"
            />
          );
        }
        return <img key={`${slide.src}-${i}`} src={slide.src} alt="" className={common} loading={i === 0 ? 'eager' : 'lazy'} />;
      })}
      <div className={`absolute inset-0 ${overlayClassName}`} />
      {items.length > 1 ? (
        <div className="absolute bottom-4 left-1/2 z-10 flex -translate-x-1/2 gap-2">
          {items.map((_, i) => (
            <button
              key={i}
              type="button"
              aria-label={`Ir a diapositiva ${i + 1}`}
              onClick={() => setIndex(i)}
              className={`h-2.5 rounded-full transition-all ${i === index ? 'w-6 bg-white' : 'w-2.5 bg-white/60 hover:bg-white/80'}`}
            />
          ))}
        </div>
      ) : null}
    </div>
  );
}
