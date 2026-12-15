import { useState, useEffect } from 'react';
import { useTheme } from '../../context/ThemeContext';
import { useCarrito } from '../../context/CarritoContext';
import { useAuth } from '../../context/AuthContext';
import { useEmpresa, nombreEmpresa } from '../../hooks/useEmpresa';
import { formatearUSD } from '../../utils/formato';
import { api } from '../../utils/api';
import CarritoDrawer from '../CarritoDrawer';
import ModalAuth from '../ModalAuth';
import ModalCheckout from '../ModalCheckout';

export default function Header({ vista = 'tienda', onCambiarVista, modoVenta = false, clienteVenta = null, onClienteVenta }) {
  const { isDark, toggleTheme } = useTheme();
  const { totalArticulos, totalPrecio } = useCarrito();
  const { sesion, esCliente, esVendedor, logout } = useAuth();
  const empresa = useEmpresa();
  const nombre = nombreEmpresa(empresa);
  const [logoError, setLogoError] = useState(false);
  const [carritoAbierto, setCarritoAbierto] = useState(false);
  const [authAbierto, setAuthAbierto] = useState(false);
  const [checkoutAbierto, setCheckoutAbierto] = useState(false);
  const [authContexto, setAuthContexto] = useState('');
  const [confirmSalir, setConfirmSalir] = useState(false);
  const logo = !logoError && empresa?.logo_url ? empresa.logo_url : null;
  const eslogan = empresa?.eslogan || 'Boutique online';

  useEffect(() => {
    const openCart = () => setCarritoAbierto(true);
    window.addEventListener('open-cart', openCart);
    return () => window.removeEventListener('open-cart', openCart);
  }, []);

  const irCuenta = () => {
    if (!sesion) { setAuthContexto(''); setAuthAbierto(true); return; }
    onCambiarVista?.('cuenta');
  };

  const pedirSalir = () => setConfirmSalir(true);
  const confirmarSalir = async () => {
    setConfirmSalir(false);
    await logout();
    onCambiarVista?.('tienda');
  };

  const iniciarPago = () => {
    if (modoVenta && esVendedor) {
      if (!clienteVenta?.id) {
        window.alert('Selecciona un cliente antes de enviar el pedido.');
        return;
      }
      setCarritoAbierto(false);
      setCheckoutAbierto(true);
      return;
    }
    if (esVendedor) {
      window.alert('El portal vendedor no realiza compras. Ingresa con una cuenta de cliente.');
      return;
    }
    if (!esCliente) {
      setAuthContexto('pago');
      setCarritoAbierto(false);
      setAuthAbierto(true);
      return;
    }
    setCarritoAbierto(false);
    setCheckoutAbierto(true);
    // Aviso interno por WhatsApp (no bloquea el checkout)
    api.post('mis-pedidos/aviso-carrito', {}).catch(() => {});
  };

  return (
    <>
      <header className="sticky top-0 z-30 border-b border-cream-200/80 bg-cream-50/80 backdrop-blur-xl transition-colors duration-300 dark:border-plum-700/70 dark:bg-plum-900/80">
        <div className="mx-auto flex min-h-20 max-w-7xl items-center justify-between gap-4 px-4 py-3 sm:px-6 lg:px-8">
          <button onClick={() => onCambiarVista?.('tienda')} className="flex min-w-0 items-center gap-3 text-left">
            {logo ? (
              <img src={logo} alt={nombre} onError={() => setLogoError(true)} className="h-[8.25rem] w-[8.25rem] shrink-0 rounded-full bg-white/80 object-contain p-1 ring-1 ring-cream-200/80 dark:bg-plum-900/40 dark:ring-plum-700/70" />
            ) : (
              <span className="grid h-[8.25rem] w-[8.25rem] shrink-0 place-items-center rounded-2xl bg-gradient-to-br from-blush-400 to-blush-600 text-5xl font-bold text-white shadow-lg shadow-blush-500/25">
                {nombre.charAt(0).toUpperCase()}
              </span>
            )}
            <div className="min-w-0">
              <span className="block truncate font-display text-2xl font-semibold tracking-tight text-plum-800 dark:text-cream-50">
                {nombre}
              </span>
              <span className="hidden text-[10px] font-semibold uppercase tracking-[0.22em] text-blush-500 sm:block dark:text-blush-300">
                {eslogan}
              </span>
            </div>
          </button>

          <div className="flex items-center gap-2.5 sm:gap-3">
            <button
              onClick={() => onCambiarVista?.('servicios')}
              className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${vista === 'servicios' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
            >
              Servicios
            </button>
            <button
              onClick={() => onCambiarVista?.('tienda')}
              className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${vista === 'tienda' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
            >
              Tienda
            </button>
            <button
              onClick={() => onCambiarVista?.('citas')}
              className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${vista === 'citas' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
            >
              Citas
            </button>
            <button
              onClick={() => onCambiarVista?.('galeria')}
              className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${vista === 'galeria' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
            >
              Galería
            </button>
            {sesion && (
              <button
                onClick={irCuenta}
                className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${(vista === 'mis-pedidos' || vista === 'vendedor-pedidos') ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
              >
                {esVendedor ? 'Pedidos' : 'Mis pedidos'}
              </button>
            )}
            {sesion && esVendedor && (
              <button
                onClick={() => onCambiarVista?.('clientes')}
                className={`hidden rounded-full px-3 py-2 text-xs font-semibold transition sm:inline-flex ${vista === 'clientes' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 hover:text-blush-600 dark:text-cream-100'}`}
              >
                Clientes
              </button>
            )}

            <button
              onClick={toggleTheme}
              aria-label="Cambiar tema"
              className="inline-flex h-10 items-center gap-2 rounded-full border border-cream-200 bg-white/70 px-3 text-xs font-semibold text-plum-600 shadow-sm transition-all hover:-translate-y-0.5 hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-800/70 dark:text-cream-100 dark:hover:border-blush-400/70 dark:hover:text-blush-300"
              title={isDark ? 'Cambiar a modo claro' : 'Cambiar a modo oscuro'}
            >
              <span className="text-sm">{isDark ? '☀️' : '🌙'}</span>
              <span className="hidden sm:inline">{isDark ? 'Claro' : 'Oscuro'}</span>
            </button>

            <div className="hidden items-center gap-3 rounded-full border border-cream-200 bg-white/70 px-4 py-2 md:flex dark:border-plum-700 dark:bg-plum-800/70">
              <span className="text-[9px] font-semibold uppercase tracking-[0.18em] text-plum-400 dark:text-cream-200/60">Total</span>
              <span className="block text-sm font-bold text-blush-600 dark:text-blush-300">{formatearUSD(totalPrecio)}</span>
            </div>

            {sesion ? (
              <button onClick={pedirSalir} className="hidden rounded-full border border-cream-200 bg-white/70 px-3 py-2 text-xs font-semibold text-plum-600 hover:border-blush-300 hover:text-blush-600 sm:inline-flex dark:border-plum-700 dark:bg-plum-800/70 dark:text-cream-100" title={sesion.nombre}>
                Salir
              </button>
            ) : (
              <button onClick={() => { setAuthContexto(''); setAuthAbierto(true); }} className="hidden rounded-full border border-cream-200 bg-white/70 px-3 py-2 text-xs font-semibold text-plum-600 hover:border-blush-300 hover:text-blush-600 sm:inline-flex dark:border-plum-700 dark:bg-plum-800/70 dark:text-cream-100">
                Ingresar
              </button>
            )}

            <button
              type="button"
              onClick={() => setCarritoAbierto(true)}
              className="relative grid h-10 w-10 place-items-center rounded-full border border-cream-200 bg-white/80 shadow-sm transition hover:-translate-y-0.5 hover:border-amber-300 dark:border-plum-700 dark:bg-plum-800/70"
              title="Abrir carrito"
              aria-label="Abrir carrito"
            >
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.1" className="h-5 w-5 text-amber-500 dark:text-amber-400" aria-hidden="true">
                <path strokeLinecap="round" strokeLinejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 00-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 00-16.536-1.84M7.5 14.25L5.106 5.272M6 20.25a.75.75 0 11-1.5 0 .75.75 0 011.5 0zm12.75 0a.75.75 0 11-1.5 0 .75.75 0 011.5 0z" />
              </svg>
              <span className="absolute -right-1 -top-1 grid h-5 min-w-5 place-items-center rounded-full border-2 border-cream-50 bg-orange-500 px-1 text-[10px] font-bold text-white dark:border-plum-900">
                {totalArticulos}
              </span>
            </button>
          </div>
        </div>

        <div className="flex items-center justify-center gap-2 border-t border-cream-200/60 px-4 py-2 sm:hidden dark:border-plum-700/60">
          <button onClick={() => onCambiarVista?.('servicios')} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${vista === 'servicios' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>Servicios</button>
          <button onClick={() => onCambiarVista?.('tienda')} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${vista === 'tienda' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>Tienda</button>
          <button onClick={() => onCambiarVista?.('citas')} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${vista === 'citas' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>Citas</button>
          <button onClick={() => onCambiarVista?.('galeria')} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${vista === 'galeria' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>Galería</button>
          <button onClick={irCuenta} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${(vista === 'mis-pedidos' || vista === 'vendedor-pedidos') ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>{esVendedor ? 'Pedidos' : (esCliente ? 'Mis pedidos' : 'Ingresar')}</button>
          {sesion && esVendedor && <button onClick={() => onCambiarVista?.('clientes')} className={`rounded-full px-3 py-1.5 text-[11px] font-semibold ${vista === 'clientes' ? 'bg-blush-100 text-blush-700 dark:bg-plum-700 dark:text-blush-300' : 'text-plum-600 dark:text-cream-100'}`}>Clientes</button>}
          {sesion && <button onClick={pedirSalir} className="rounded-full px-3 py-1.5 text-[11px] font-semibold text-plum-600 dark:text-cream-100">Salir</button>}
        </div>
      </header>

      <CarritoDrawer abierto={carritoAbierto} onCerrar={() => setCarritoAbierto(false)} onPagar={iniciarPago} modoVenta={modoVenta && esVendedor} />
      <ModalAuth
        abierto={authAbierto}
        contexto={authContexto}
        onCerrar={() => { setAuthAbierto(false); setAuthContexto(''); }}
        onExito={(tipo) => {
          setAuthAbierto(false);
          if (authContexto === 'pago' && tipo === 'cliente') {
            setCheckoutAbierto(true);
          } else {
            onCambiarVista?.('cuenta');
          }
          setAuthContexto('');
        }}
      />
      <ModalCheckout
        abierto={checkoutAbierto}
        onCerrar={() => setCheckoutAbierto(false)}
        onVerPedidos={() => onCambiarVista?.('cuenta')}
        modoVenta={modoVenta}
        clienteVenta={clienteVenta}
      />

      {confirmSalir && (
        <div className="fixed inset-0 z-[60] flex items-center justify-center p-4">
          <button type="button" aria-label="Cerrar" className="absolute inset-0 bg-plum-900/35" onClick={() => setConfirmSalir(false)} />
          <div className="relative w-full max-w-sm rounded-[1.75rem] border border-cream-200/80 bg-cream-50/95 p-6 shadow-2xl backdrop-blur-xl dark:border-plum-700/70 dark:bg-plum-800/95">
            <h3 className="text-center font-display text-xl font-semibold text-plum-800 dark:text-cream-50">Cerrar sesión</h3>
            <p className="mt-2 text-center text-sm text-plum-500 dark:text-cream-200/70">¿Está seguro que desea salir de su cuenta?</p>
            <div className="mt-5 grid grid-cols-2 gap-2">
              <button type="button" onClick={() => setConfirmSalir(false)} className="rounded-full border border-cream-200 bg-white/80 px-4 py-2.5 text-xs font-bold uppercase tracking-wide text-plum-600 transition hover:border-blush-300 hover:text-blush-600 dark:border-plum-700 dark:bg-plum-900/40 dark:text-cream-100">Cancelar</button>
              <button type="button" onClick={confirmarSalir} className="rounded-full bg-gradient-to-r from-blush-500 to-blush-400 px-4 py-2.5 text-xs font-bold uppercase tracking-wide text-white shadow-md shadow-blush-500/25 transition hover:-translate-y-0.5">Sí, salir</button>
            </div>
          </div>
        </div>
      )}
    </>
  );
}
